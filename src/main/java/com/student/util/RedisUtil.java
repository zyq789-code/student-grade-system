package com.student.util;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import redis.clients.jedis.Jedis;
import redis.clients.jedis.JedisPool;
import redis.clients.jedis.JedisPoolConfig;

/**
 * Redis 工具类
 *
 * 什么是 Redis？
 * Redis 是一个基于内存的键值对数据库
 * 它把数据存在内存里（不是磁盘），所以读写速度极快
 * 常用来做缓存、Session共享、排行榜等
 *
 * 什么是 Jedis？
 * Jedis 是 Java 操作 Redis 的客户端库
 * 就像 JDBC 是 Java 操作 MySQL 的库一样
 *
 * 本类做了三件事：
 * 1. 管理 Redis 连接池
 * 2. 提供通用的缓存读取方法（有缓存就取缓存，没缓存就查数据库并缓存）
 * 3. 提供缓存删除方法（数据改了要删缓存，保证一致性）
 */
public class RedisUtil {

    private static JedisPool jedisPool;
    // JSON序列化工具，把Java对象转成JSON字符串存入Redis
    private static ObjectMapper objectMapper = new ObjectMapper();

    // 静态代码块：类加载时就初始化连接池
    static {
        JedisPoolConfig config = new JedisPoolConfig();
        config.setMaxTotal(50);   // 最多50个连接
        config.setMaxIdle(10);    // 空闲时保留10个连接
        jedisPool = new JedisPool(config, "localhost", 6379);
    }

    /**
     * 从连接池获取一个Redis连接
     */
    public static Jedis getResource() {
        return jedisPool.getResource();
    }

    /**
     * 通用缓存查询方法
     *
     * 使用方式：
     * Student student = RedisUtil.getFromCache("student:1", Student.class,
     *     () -> studentMapper.selectById(1));
     *
     * 执行流程：
     * 1. 先查Redis：key="student:1"
     * 2. 如果有值 → 反序列化成Student对象返回（快！）
     * 3. 如果没有 → 调用 supplier.get() 查数据库 → 把结果存入Redis → 返回
     *
     * setex：设置带过期时间的key
     * 300秒 = 5分钟，5分钟后缓存自动失效，下次查询会重新从数据库加载
     * 这样保证数据不会太旧
     *
     * @param key      Redis中的key
     * @param clazz    返回值的类型
     * @param supplier 查数据库的回调函数（缓存没有时才调用）
     * @param <T>      泛型
     * @return 查询结果
     */
    public static <T> T getFromCache(String key, Class<T> clazz, RedisSupplier<T> supplier) {
        try (Jedis jedis = getResource()) {
            // 第一步：查缓存
            String cached = jedis.get(key);
            if (cached != null) {
                // 缓存命中，反序列化后返回
                return objectMapper.readValue(cached, clazz);
            }

            // 第二步：缓存没有，查数据库
            T result = supplier.get();
            if (result != null) {
                // 第三步：把结果存入缓存，5分钟过期
                jedis.setex(key, 300, objectMapper.writeValueAsString(result));
            }
            return result;
        } catch (Exception e) {
            // 如果Redis出问题，降级直接查数据库
            return supplier.get();
        }
    }

    /**
     * 删除缓存
     *
     * 当数据被修改或删除时，必须同时删掉对应的缓存
     * 否则用户看到的是旧数据（缓存和数据库不一致）
     */
    public static void deleteCache(String key) {
        try (Jedis jedis = getResource()) {
            jedis.del(key);
        } catch (Exception e) {
            // Redis删除失败不影响业务，忽略
        }
    }

    /**
     * 函数式接口，用于传入"查数据库"的逻辑
     */
    @FunctionalInterface
    public interface RedisSupplier<T> {
        T get();
    }
}

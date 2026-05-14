package com.student.service.impl;

import com.student.entity.User;
import com.student.mapper.UserMapper;
import com.student.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    /**
     * 登录验证
     *
     * 流程：
     * 1. 根据用户名查数据库
     * 2. 如果用户不存在，返回null
     * 3. 如果密码不匹配，返回null
     * 4. 都对上了，返回用户对象
     *
     * 注意：这里密码用的是明文比较
     * 生产环境应该用 MD5/BCrypt 加密后比较
     * 后面我们再升级
     */
    @Override
    public User login(String username, String password) {
        User user = userMapper.selectByUsername(username);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }

    @Override
    public User getUserById(Integer id) {
        return userMapper.selectById(id);
    }
}

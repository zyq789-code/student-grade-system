# 学生成绩管理系统

基于 SSM（Spring + SpringMVC + MyBatis）框架开发的学生成绩管理系统，支持学生管理、课程管理、成绩管理、统计报表等功能。

## 技术栈

| 类别 | 技术 |
|------|------|
| 后端框架 | Spring 5.3 + SpringMVC + MyBatis 3.5 |
| 数据库 | MySQL 8.0 |
| 连接池 | Druid 1.2 |
| 缓存 | Redis (Jedis 4.2) |
| 分页 | PageHelper 5.3 |
| 前端 | JSP + JSTL |
| 构建工具 | Maven |
| 服务器 | Tomcat 9 |
| 压力测试 | Apache JMeter |

## 功能特性

- **RBAC 权限控制** — 三种角色（管理员/教师/学生），通过拦截器实现权限校验
- **学生管理** — 增删改查、按姓名/学号模糊搜索、分页
- **课程管理** — 增删改查、分页
- **成绩管理** — 增删改查、按学期/课程筛选、批量导入（Excel）、分页
- **统计报表** — 学生/课程/成绩总数统计、课程平均成绩、成绩等级分布
- **Redis 缓存** — 热点查询缓存，缓存失效自动回源数据库
- **事务管理** — 批量导入使用 `@Transactional` 保证数据一致性

## 项目结构

```
student-grade-system/
├── src/main/java/com/student/
│   ├── controller/          # 控制器层（接收请求、返回视图）
│   │   ├── LoginController.java
│   │   ├── StudentController.java
│   │   ├── CourseController.java
│   │   ├── GradeController.java
│   │   └── StatisticsController.java
│   ├── service/             # 业务逻辑层
│   │   ├── impl/            # 实现类
│   │   └── *.java           # 接口
│   ├── mapper/              # 数据访问层（MyBatis 接口）
│   ├── entity/              # 实体类（对应数据库表）
│   ├── interceptor/         # 拦截器（登录校验、权限校验）
│   └── util/                # 工具类（Redis）
├── src/main/resources/
│   ├── mapper/              # MyBatis XML 映射文件
│   ├── spring/              # Spring 配置文件
│   │   ├── spring-dao.xml   # 数据源、SqlSessionFactory
│   │   ├── spring-service.xml # Service扫描、事务管理
│   │   └── spring-web.xml   # Controller扫描、拦截器
│   ├── db.properties        # 数据库连接配置（不提交）
│   └── log4j.properties     # 日志配置
├── src/main/webapp/
│   └── WEB-INF/
│       ├── jsp/             # JSP 页面
│       └── web.xml          # Servlet 配置
├── sql/
│   ├── init.sql             # 建库建表 + 初始数据
│   └── test_data.sql        # 测试数据
├── jmeter/
│   └── stress-test.jmx      # 压力测试计划
└── pom.xml                  # Maven 依赖
```

## 快速开始

### 环境要求

- JDK 8+
- Maven 3.6+
- MySQL 8.0+
- Redis
- Tomcat 9

### 安装步骤

**1. 克隆项目**

```bash
git clone https://github.com/你的用户名/student-grade-system.git
cd student-grade-system
```

**2. 导入数据库**

用 Navicat 或 MySQL 命令行执行：

```bash
mysql -u root -p < sql/init.sql
mysql -u root -p < sql/test_data.sql
```

**3. 配置数据库连接**

复制配置模板并修改：

```bash
cp src/main/resources/db.properties.example src/main/resources/db.properties
```

编辑 `db.properties`，填入你的 MySQL 用户名和密码：

```properties
jdbc.url=jdbc:mysql://localhost:3306/student_grade_system?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf8
jdbc.username=root
jdbc.password=your_password_here
```

**4. 配置 Redis**

确保 Redis 在 `localhost:6379` 运行。如需修改，编辑 `RedisUtil.java` 中的连接配置。

**5. 部署到 Tomcat**

```bash
mvn clean package
```

将 `target/student-grade-system.war` 复制到 Tomcat 的 `webapps/` 目录，启动 Tomcat。

**6. 访问系统**

打开浏览器访问 `http://localhost:8080/student-grade-system/`

默认管理员账号：`admin` / `admin123`

## 系统架构

```
浏览器请求 → DispatcherServlet → 拦截器链 → Controller → Service → Mapper(MyBatis) → MySQL
                                       ↕                    ↕
                                   登录/权限校验          Redis 缓存
```

- **Controller** 接收 HTTP 请求，调用 Service 处理业务，返回 JSP 视图
- **Service** 编写业务逻辑，管理事务，操作缓存
- **Mapper** 定义 SQL 操作，MyBatis 通过 XML 自动生成实现
- **拦截器** 在请求到达 Controller 前进行登录和权限校验

## 压力测试

使用 JMeter 打开 `jmeter/stress-test.jmx`，配置如下：

- 100 并发线程，每个循环 10 次
- 测试流程：登录 → 成绩列表 → 学生列表
- 参考结果：3000 次请求，0% 错误率，平均响应 41ms，吞吐量 303 req/s

## 截图

> 可在此添加系统界面截图

## License

MIT

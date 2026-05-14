-- ============================================
-- 学生成绩管理系统 - 数据库初始化脚本
-- ============================================

-- 1. 创建数据库
CREATE DATABASE IF NOT EXISTS student_grade_system DEFAULT CHARSET utf8mb4 COLLATE utf8mb4_general_ci;

-- 2. 切换到这个数据库
USE student_grade_system;

-- ============================================
-- 为什么这样设计表？
-- RBAC模型（Role-Based Access Control）：
--   用户(user) → 角色(role) → 权限(permission)
--   一个用户有一个角色，一个角色有多个权限
--   这样加一个新用户，只需要指定角色就行，不用给每个人单独配权限
-- ============================================

-- 3. 角色表（3个角色：管理员、教师、学生）
CREATE TABLE role (
    id INT PRIMARY KEY AUTO_INCREMENT,
    role_name VARCHAR(50) NOT NULL COMMENT '角色名称',
    role_code VARCHAR(50) NOT NULL UNIQUE COMMENT '角色编码，用于程序判断',
    description VARCHAR(200) COMMENT '描述'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- 4. 权限表（每个功能点是一个权限）
CREATE TABLE permission (
    id INT PRIMARY KEY AUTO_INCREMENT,
    permission_name VARCHAR(100) NOT NULL COMMENT '权限名称',
    permission_code VARCHAR(100) NOT NULL UNIQUE COMMENT '权限编码',
    url VARCHAR(200) COMMENT '对应的URL',
    description VARCHAR(200) COMMENT '描述'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='权限表';

-- 5. 角色-权限关联表（多对多关系）
-- 为什么需要这张表？
-- 因为一个角色可以有多个权限，一个权限也可以属于多个角色
-- 如果直接在role表里加permission_id字段，一个角色只能有一个权限，不够灵活
CREATE TABLE role_permission (
    id INT PRIMARY KEY AUTO_INCREMENT,
    role_id INT NOT NULL,
    permission_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id),
    FOREIGN KEY (permission_id) REFERENCES permission(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色权限关联表';

-- 6. 用户表（登录用）
CREATE TABLE user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    real_name VARCHAR(50) COMMENT '真实姓名',
    role_id INT NOT NULL COMMENT '角色ID',
    status TINYINT DEFAULT 1 COMMENT '状态：1正常 0禁用',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (role_id) REFERENCES role(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 7. 学生表
CREATE TABLE student (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_no VARCHAR(20) NOT NULL UNIQUE COMMENT '学号',
    name VARCHAR(50) NOT NULL COMMENT '姓名',
    gender CHAR(1) COMMENT '性别：M男 F女',
    class_name VARCHAR(50) COMMENT '班级',
    enrollment_year INT COMMENT '入学年份',
    phone VARCHAR(20) COMMENT '手机号',
    user_id INT COMMENT '关联的用户ID',
    FOREIGN KEY (user_id) REFERENCES user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学生表';

-- 8. 课程表
CREATE TABLE course (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_no VARCHAR(20) NOT NULL UNIQUE COMMENT '课程编号',
    course_name VARCHAR(100) NOT NULL COMMENT '课程名称',
    credit DECIMAL(3,1) COMMENT '学分',
    teacher_id INT COMMENT '授课教师ID',
    FOREIGN KEY (teacher_id) REFERENCES user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程表';

-- 9. 成绩表（核心表）
-- 这张表记录：哪个学生(sutdent_id) 在哪门课(course_id) 考了多少分(score)
CREATE TABLE grade (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL COMMENT '学生ID',
    course_id INT NOT NULL COMMENT '课程ID',
    score DECIMAL(5,2) COMMENT '成绩',
    semester VARCHAR(20) COMMENT '学期，如2024-2025-1',
    exam_type VARCHAR(20) DEFAULT '期末' COMMENT '考试类型：期末/期中/补考',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '录入时间',
    FOREIGN KEY (student_id) REFERENCES student(id),
    FOREIGN KEY (course_id) REFERENCES course(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='成绩表';

-- ============================================
-- 插入初始数据
-- ============================================

-- 角色数据
INSERT INTO role (role_name, role_code, description) VALUES
('管理员', 'ADMIN', '系统管理员，拥有所有权限'),
('教师', 'TEACHER', '授课教师，管理成绩'),
('学生', 'STUDENT', '在校学生，查看成绩');

-- 权限数据
INSERT INTO permission (permission_name, permission_code, url, description) VALUES
('学生管理', 'student:manage', '/student/**', '学生增删改查'),
('课程管理', 'course:manage', '/course/**', '课程增删改查'),
('成绩管理', 'grade:manage', '/grade/**', '成绩录入和修改'),
('成绩查询', 'grade:view', '/grade/view', '学生查看成绩'),
('统计报表', 'statistics:view', '/statistics/**', '查看统计数据');

-- 角色-权限关联
-- 管理员：所有权限
INSERT INTO role_permission (role_id, permission_id) VALUES
(1,1),(1,2),(1,3),(1,4),(1,5);

-- 教师：学生管理、成绩管理、统计报表
INSERT INTO role_permission (role_id, permission_id) VALUES
(2,1),(2,3),(2,5);

-- 学生：只能查看成绩
INSERT INTO role_permission (role_id, permission_id) VALUES
(3,4);

-- 默认管理员账号（密码先用明文123456，后面再改成加密的）
INSERT INTO user (username, password, real_name, role_id) VALUES
('admin', '123456', '系统管理员', 1);

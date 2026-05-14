package com.student.service;

import com.student.entity.User;

public interface UserService {
    /** 登录验证：用户名密码匹配返回User对象，否则返回null */
    User login(String username, String password);

    /** 根据ID查询用户 */
    User getUserById(Integer id);
}

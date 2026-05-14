package com.student.mapper;

import com.student.entity.User;
import org.apache.ibatis.annotations.Param;

/**
 * 用户Mapper接口
 */
public interface UserMapper {

    /** 根据用户名查询用户（登录用） */
    User selectByUsername(String username);

    /** 根据ID查询用户 */
    User selectById(Integer id);
}

package com.student.entity;

import java.util.Date;

/**
 * 用户实体类，对应 user 表
 * 用于登录验证
 */
public class User {
    private Integer id;
    private String username;
    private String password;
    private String realName;
    private Integer roleId;
    private Integer status;     // 1正常 0禁用
    private Date createTime;

    // 额外字段：关联的角色对象（不是数据库字段，是从role表联查出来的）
    private Role role;

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRealName() { return realName; }
    public void setRealName(String realName) { this.realName = realName; }

    public Integer getRoleId() { return roleId; }
    public void setRoleId(Integer roleId) { this.roleId = roleId; }

    public Integer getStatus() { return status; }
    public void setStatus(Integer status) { this.status = status; }

    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }

    public Role getRole() { return role; }
    public void setRole(Role role) { this.role = role; }
}

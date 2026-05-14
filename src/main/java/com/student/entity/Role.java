package com.student.entity;

/**
 * 角色实体类，对应 role 表
 */
public class Role {
    private Integer id;
    private String roleName;    // 角色名称：管理员、教师、学生
    private String roleCode;    // 角色编码：ADMIN、TEACHER、STUDENT
    private String description;

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getRoleName() { return roleName; }
    public void setRoleName(String roleName) { this.roleName = roleName; }

    public String getRoleCode() { return roleCode; }
    public void setRoleCode(String roleCode) { this.roleCode = roleCode; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}

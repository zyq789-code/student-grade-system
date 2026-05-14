package com.student.interceptor;

import com.student.entity.User;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * 权限拦截器
 *
 * RBAC = Role-Based Access Control（基于角色的访问控制）
 *
 * 核心思想：
 * 用户 → 角色 → 权限 → 资源（URL）
 *
 * 本系统的权限规则：
 * - ADMIN：能访问所有URL
 * - TEACHER：能访问 /student/**, /grade/**, /course/**
 * - STUDENT：只能访问 /grade/view（查看自己的成绩）
 *
 * 面试时怎么说：
 * "我用拦截器实现了RBAC权限模型，通过用户的角色编码判断是否有权访问某个URL。
 * 管理员拥有所有权限，教师可以管理学生和成绩，学生只能查看自己的成绩。"
 */
public class PermissionInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request,
                            HttpServletResponse response,
                            Object handler) throws Exception {
        // 获取当前登录用户
        User user = (User) request.getSession().getAttribute("currentUser");
        if (user == null) {
            response.sendRedirect("/login");
            return false;
        }

        // 获取角色编码
        String roleCode = user.getRole().getRoleCode();
        String uri = request.getRequestURI();

        // 管理员：全部放行
        if ("ADMIN".equals(roleCode)) {
            return true;
        }

        // 学生：只能访问成绩查看页面
        if ("STUDENT".equals(roleCode)) {
            if (uri.startsWith("/grade/view") || uri.equals("/logout")) {
                return true;
            }
            // 其他页面都拒绝，跳到成绩查看页
            response.sendRedirect("/grade/view");
            return false;
        }

        // 教师：可以访问学生、课程、成绩管理
        if ("TEACHER".equals(roleCode)) {
            if (uri.startsWith("/student") || uri.startsWith("/course")
                    || uri.startsWith("/grade") || uri.equals("/logout")) {
                return true;
            }
            response.sendRedirect("/student/list");
            return false;
        }

        // 未知角色，拒绝
        response.sendRedirect("/login");
        return false;
    }
}

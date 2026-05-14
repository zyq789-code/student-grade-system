package com.student.interceptor;

import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * 登录拦截器
 *
 * 什么是拦截器？
 * 就像门卫一样，每次请求进来时先检查一下
 * 如果没登录，直接挡回去不让进
 *
 * HandlerInterceptor 有三个方法：
 * - preHandle：请求到达Controller之前执行（用得最多）
 * - postHandle：Controller执行完之后执行
 * - afterCompletion：视图渲染完之后执行
 *
 * SpringMVC执行流程：
 * 用户请求 → DispatcherServlet → 拦截器preHandle → Controller → 拦截器postHandle → JSP → 拦截器afterCompletion
 */
public class LoginInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request,
                            HttpServletResponse response,
                            Object handler) throws Exception {
        // 从Session中取用户
        Object user = request.getSession().getAttribute("currentUser");

        if (user == null) {
            // 没登录，重定向到登录页
            response.sendRedirect("/login");
            // 返回false表示拦截，不继续执行后面的Controller
            return false;
        }
        // 返回true表示放行，继续执行Controller
        return true;
    }
}

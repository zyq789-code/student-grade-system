package com.student.controller;

import com.student.entity.User;
import com.student.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

/**
 * 登录控制器
 *
 * @Controller：告诉SpringMVC这是一个控制器
 * 和 @RestController 的区别：
 * - @Controller：方法返回的是视图名称（JSP页面名）
 * - @RestController：方法返回的是JSON数据
 *
 * 这个项目用 @Controller，因为我们需要返回JSP页面
 */
@Controller
public class LoginController {

    @Autowired
    private UserService userService;

    /**
     * 显示登录页面
     *
     * @GetMapping("/login")：GET请求访问 /login 时执行这个方法
     * 返回 "login" → 视图解析器会找 /WEB-INF/jsp/login.jsp
     */
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    /**
     * 处理登录请求
     *
     * @PostMapping("/login")：POST请求提交到 /login 时执行
     * @RequestParam：从表单中获取参数，参数名和方法参数名要对应
     * HttpSession：用来存储登录状态
     *
     * 登录流程：
     * 1. 用户提交用户名密码
     * 2. 调用 UserService 验证
     * 3. 验证通过：把用户存入Session，跳转到学生列表
     * 4. 验证失败：跳回登录页
     */
    @PostMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        HttpSession session) {
        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("currentUser", user);

            // 根据角色跳转到不同页面
            String roleCode = user.getRole().getRoleCode();
            if ("STUDENT".equals(roleCode)) {
                return "redirect:/grade/view";
            }
            return "redirect:/student/list";
        }
        return "redirect:/login?error=1";
    }

    /**
     * 登出
     * session.invalidate() 销毁整个Session，清除登录状态
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}

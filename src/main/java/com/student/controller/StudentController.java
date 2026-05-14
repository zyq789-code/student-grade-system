package com.student.controller;

import com.student.entity.Student;
import com.student.service.StudentService;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

/**
 * 学生控制器
 *
 * @RequestMapping("/student")：这个类里所有方法的URL都以 /student 开头
 * 比如 /student/list, /student/add, /student/edit 等
 *
 * Model对象：Controller往JSP页面传递数据用的
 * model.addAttribute("key", value) → JSP里用 ${key} 取值
 */
@Controller
@RequestMapping("/student")
public class StudentController {

    @Autowired
    private StudentService studentService;

    /**
     * 学生列表（带分页）
     *
     * @RequestParam(defaultValue = "1")：如果没传参数，默认值为1
     * PageInfo：PageHelper提供的分页信息封装类
     * 包含：当前页、总页数、总记录数、数据列表等
     *
     * 流程：
     * 1. 浏览器访问 /student/list?pageNum=2&pageSize=10
     * 2. Controller调用Service的分页查询
     * 3. Service内部用PageHelper自动加LIMIT
     * 4. 返回的List包在PageInfo里传给JSP
     * 5. JSP渲染成分页表格
     */
    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1") int pageNum,
                       @RequestParam(defaultValue = "10") int pageSize,
                       Model model) {
        PageInfo<Student> pageInfo = new PageInfo<>(studentService.getStudentsByPage(pageNum, pageSize));
        model.addAttribute("pageInfo", pageInfo);
        return "student/list";
    }

    /** 显示添加学生页面 */
    @GetMapping("/add")
    public String addPage() {
        return "student/add";
    }

    /**
     * 处理添加学生
     *
     * Student student：SpringMVC自动把表单参数绑定到Student对象
     * 比如表单有 name="studentNo"，Spring就调用 setStudentNo()
     * 这叫"参数自动绑定"，非常方便
     *
     * redirect:/student/list：添加成功后重定向到列表页
     * 为什么用redirect不用forward？
     * redirect是让浏览器重新发起一个GET请求
     * 防止用户刷新页面时重复提交表单（POST请求刷新会弹提示）
     */
    @PostMapping("/add")
    public String add(Student student) {
        studentService.addStudent(student);
        return "redirect:/student/list";
    }

    /** 显示编辑学生页面 */
    @GetMapping("/edit/{id}")
    public String editPage(@PathVariable Integer id, Model model) {
        // @PathVariable：从URL路径中取值，比如 /student/edit/1 → id=1
        model.addAttribute("student", studentService.getStudentById(id));
        return "student/edit";
    }

    /** 处理编辑学生 */
    @PostMapping("/edit")
    public String edit(Student student) {
        studentService.updateStudent(student);
        return "redirect:/student/list";
    }

    /** 删除学生 */
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        studentService.deleteStudent(id);
        return "redirect:/student/list";
    }

    /** 搜索学生 */
    @GetMapping("/search")
    public String search(@RequestParam String keyword,
                         @RequestParam(defaultValue = "1") int pageNum,
                         Model model) {
        PageInfo<Student> pageInfo = new PageInfo<>(studentService.searchStudents(keyword));
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("keyword", keyword);
        return "student/list";
    }
}

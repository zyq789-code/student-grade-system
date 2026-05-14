package com.student.controller;

import com.student.entity.Course;
import com.student.entity.Grade;
import com.student.entity.Student;
import com.student.entity.User;
import com.student.service.CourseService;
import com.student.service.GradeService;
import com.student.service.StudentService;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/grade")
public class GradeController {

    @Autowired
    private GradeService gradeService;

    @Autowired
    private StudentService studentService;

    @Autowired
    private CourseService courseService;

    /**
     * 成绩列表（支持按学期和课程筛选）
     *
     * 如果传了semester或courseId参数，就筛选
     * 如果没传，就查所有成绩
     */
    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1") int pageNum,
                       @RequestParam(required = false) String semester,
                       @RequestParam(required = false) Integer courseId,
                       Model model) {
        PageInfo<Grade> pageInfo = new PageInfo<>(
                gradeService.getGradesByCondition(semester, courseId, pageNum, 10));
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("semester", semester);
        model.addAttribute("courseId", courseId);
        // 把课程列表传给页面，用于筛选下拉框
        model.addAttribute("courses", courseService.getAllCourses());
        return "grade/list";
    }

    /** 学生查看自己的成绩 */
    @GetMapping("/view")
    public String viewMyGrades(HttpSession session, Model model) {
        User user = (User) session.getAttribute("currentUser");
        // 根据userId查出学生信息，再查该学生的成绩
        Student student = studentService.getStudentByUserId(user.getId());
        if (student != null) {
            List<Grade> grades = gradeService.getGradesByStudentId(student.getId());
            model.addAttribute("grades", grades);
        }
        return "grade/view";
    }

    @GetMapping("/add")
    public String addPage(Model model) {
        // 页面需要学生列表和课程列表的下拉框
        model.addAttribute("students", studentService.getAllStudents());
        model.addAttribute("courses", courseService.getAllCourses());
        return "grade/add";
    }

    @PostMapping("/add")
    public String add(Grade grade) {
        gradeService.addGrade(grade);
        return "redirect:/grade/list";
    }

    @GetMapping("/edit/{id}")
    public String editPage(@PathVariable Integer id, Model model) {
        model.addAttribute("grade", gradeService.getGradeById(id));
        model.addAttribute("students", studentService.getAllStudents());
        model.addAttribute("courses", courseService.getAllCourses());
        return "grade/edit";
    }

    @PostMapping("/edit")
    public String edit(Grade grade) {
        gradeService.updateGrade(grade);
        return "redirect:/grade/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        gradeService.deleteGrade(id);
        return "redirect:/grade/list";
    }

    /**
     * 批量导入成绩
     *
     * @RequestParam("file") MultipartFile file：接收上传的文件
     * MultipartFile 是SpringMVC处理文件上传的类
     *
     * 流程：
     * 1. 用户在页面选择Excel文件，点击上传
     * 2. 浏览器把文件以 multipart/form-data 格式发送
     * 3. SpringMVC的MultipartResolver解析文件
     * 4. Controller拿到MultipartFile对象
     * 5. 调用Service的batchImport方法（带事务）
     */
    @PostMapping("/import")
    public String importGrades(@RequestParam("file") MultipartFile file) {
        if (!file.isEmpty()) {
            try {
                gradeService.batchImport(file.getInputStream());
            } catch (Exception e) {
                return "redirect:/grade/list?error=1";
            }
        }
        return "redirect:/grade/list";
    }
}

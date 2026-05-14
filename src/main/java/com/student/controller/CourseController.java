package com.student.controller;

import com.student.entity.Course;
import com.student.service.CourseService;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/course")
public class CourseController {

    @Autowired
    private CourseService courseService;

    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1") int pageNum,
                       @RequestParam(defaultValue = "10") int pageSize,
                       Model model) {
        PageInfo<Course> pageInfo = new PageInfo<>(courseService.getCoursesByPage(pageNum, pageSize));
        model.addAttribute("pageInfo", pageInfo);
        return "course/list";
    }

    @GetMapping("/add")
    public String addPage() {
        return "course/add";
    }

    @PostMapping("/add")
    public String add(Course course) {
        courseService.addCourse(course);
        return "redirect:/course/list";
    }

    @GetMapping("/edit/{id}")
    public String editPage(@PathVariable Integer id, Model model) {
        model.addAttribute("course", courseService.getCourseById(id));
        return "course/edit";
    }

    @PostMapping("/edit")
    public String edit(Course course) {
        courseService.updateCourse(course);
        return "redirect:/course/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        courseService.deleteCourse(id);
        return "redirect:/course/list";
    }
}

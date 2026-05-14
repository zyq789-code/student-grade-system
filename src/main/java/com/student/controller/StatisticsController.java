package com.student.controller;

import com.student.service.GradeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.Map;

@Controller
@RequestMapping("/statistics")
public class StatisticsController {

    @Autowired
    private GradeService gradeService;

    /**
     * 统计报表页面
     *
     * 调用 Service 获取所有统计数据，传给 JSP 页面展示
     * 页面通过 ${stats.studentCount} 这类表达式读取数据
     */
    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        Map<String, Object> stats = gradeService.getStatistics();
        model.addAttribute("stats", stats);
        return "statistics/dashboard";
    }
}

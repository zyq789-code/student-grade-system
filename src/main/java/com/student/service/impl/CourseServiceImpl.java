package com.student.service.impl;

import com.student.entity.Course;
import com.student.mapper.CourseMapper;
import com.student.service.CourseService;
import com.github.pagehelper.PageHelper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class CourseServiceImpl implements CourseService {

    @Autowired
    private CourseMapper courseMapper;

    @Override
    public List<Course> getAllCourses() {
        return courseMapper.selectAll();
    }

    @Override
    public List<Course> getCoursesByPage(int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        return courseMapper.selectAll();
    }

    @Override
    public Course getCourseById(Integer id) {
        return courseMapper.selectById(id);
    }

    @Override
    public boolean addCourse(Course course) {
        return courseMapper.insert(course) > 0;
    }

    @Override
    public boolean updateCourse(Course course) {
        return courseMapper.update(course) > 0;
    }

    @Override
    public boolean deleteCourse(Integer id) {
        return courseMapper.deleteById(id) > 0;
    }
}

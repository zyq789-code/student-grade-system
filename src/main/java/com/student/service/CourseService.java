package com.student.service;

import com.student.entity.Course;
import java.util.List;

public interface CourseService {
    List<Course> getAllCourses();
    List<Course> getCoursesByPage(int pageNum, int pageSize);
    Course getCourseById(Integer id);
    boolean addCourse(Course course);
    boolean updateCourse(Course course);
    boolean deleteCourse(Integer id);
}

package com.student.mapper;

import com.student.entity.Course;
import java.util.List;

public interface CourseMapper {
    List<Course> selectAll();
    Course selectById(Integer id);
    int insert(Course course);
    int update(Course course);
    int deleteById(Integer id);

    /** 统计课程总数 */
    int countAll();
}

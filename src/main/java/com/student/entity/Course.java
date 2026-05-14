package com.student.entity;

import java.math.BigDecimal;

/**
 * 课程实体类，对应 course 表
 */
public class Course {
    private Integer id;
    private String courseNo;
    private String courseName;
    private BigDecimal credit;      // 学分，用BigDecimal精确计算
    private Integer teacherId;

    // 额外字段：授课教师姓名（联查出来的，不是数据库字段）
    private String teacherName;

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getCourseNo() { return courseNo; }
    public void setCourseNo(String courseNo) { this.courseNo = courseNo; }

    public String getCourseName() { return courseName; }
    public void setCourseName(String courseName) { this.courseName = courseName; }

    public BigDecimal getCredit() { return credit; }
    public void setCredit(BigDecimal credit) { this.credit = credit; }

    public Integer getTeacherId() { return teacherId; }
    public void setTeacherId(Integer teacherId) { this.teacherId = teacherId; }

    public String getTeacherName() { return teacherName; }
    public void setTeacherName(String teacherName) { this.teacherName = teacherName; }
}

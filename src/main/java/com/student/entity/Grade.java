package com.student.entity;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 成绩实体类，对应 grade 表（核心表）
 *
 * 这张表是整个系统的重点：
 * - student_id + course_id 唯一确定一条成绩记录
 * - score 是成绩分数
 * - semester 是学期（如"2024-2025-1"表示2024-2025学年第一学期）
 */
public class Grade {
    private Integer id;
    private Integer studentId;
    private Integer courseId;
    private BigDecimal score;       // 成绩，用BigDecimal存小数
    private String semester;
    private String examType;        // 考试类型：期末、期中、补考
    private Date createTime;

    // 额外字段：联查出来的学生和课程信息（不是数据库字段）
    private String studentName;
    private String studentNo;
    private String courseName;

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public Integer getStudentId() { return studentId; }
    public void setStudentId(Integer studentId) { this.studentId = studentId; }

    public Integer getCourseId() { return courseId; }
    public void setCourseId(Integer courseId) { this.courseId = courseId; }

    public BigDecimal getScore() { return score; }
    public void setScore(BigDecimal score) { this.score = score; }

    public String getSemester() { return semester; }
    public void setSemester(String semester) { this.semester = semester; }

    public String getExamType() { return examType; }
    public void setExamType(String examType) { this.examType = examType; }

    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getStudentNo() { return studentNo; }
    public void setStudentNo(String studentNo) { this.studentNo = studentNo; }

    public String getCourseName() { return courseName; }
    public void setCourseName(String courseName) { this.courseName = courseName; }
}

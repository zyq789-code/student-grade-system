package com.student.entity;

/**
 * 学生实体类，对应数据库 student 表
 *
 * 规则：
 * 1. 属性名和数据库列名对应（student_no → studentNo，MyBatis会自动转换）
 * 2. 每个属性要有 getter 和 setter
 * 3. 基本类型用包装类（Integer而不是int，因为数据库可能存NULL）
 */
public class Student {
    private Integer id;
    private String studentNo;    // 对应数据库 student_no
    private String name;
    private String gender;
    private String className;    // 对应数据库 class_name
    private Integer enrollmentYear;
    private String phone;
    private Integer userId;      // 关联 user 表

    // getter和setter：让外部能读写这些属性
    // 在IDEA里按 Alt+Insert 自动生成（选Getter and Setter）

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getStudentNo() { return studentNo; }
    public void setStudentNo(String studentNo) { this.studentNo = studentNo; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getClassName() { return className; }
    public void setClassName(String className) { this.className = className; }

    public Integer getEnrollmentYear() { return enrollmentYear; }
    public void setEnrollmentYear(Integer enrollmentYear) { this.enrollmentYear = enrollmentYear; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public Integer getUserId() { return userId; }
    public void setUserId(Integer userId) { this.userId = userId; }

    @Override
    public String toString() {
        return "Student{" +
                "id=" + id +
                ", studentNo='" + studentNo + '\'' +
                ", name='" + name + '\'' +
                ", gender='" + gender + '\'' +
                ", className='" + className + '\'' +
                ", enrollmentYear=" + enrollmentYear +
                ", phone='" + phone + '\'' +
                '}';
    }
}

package com.student.service;

import com.student.entity.Student;
import java.util.List;

/**
 * 学生Service接口
 * 只定义方法签名，不写实现
 */
public interface StudentService {

    /** 查询所有学生 */
    List<Student> getAllStudents();

    /** 分页查询学生 */
    List<Student> getStudentsByPage(int pageNum, int pageSize);

    /** 根据ID查询 */
    Student getStudentById(Integer id);

    /** 新增学生 */
    boolean addStudent(Student student);

    /** 修改学生 */
    boolean updateStudent(Student student);

    /** 删除学生 */
    boolean deleteStudent(Integer id);

    /** 搜索学生 */
    List<Student> searchStudents(String keyword);

    /** 根据用户ID查询学生 */
    Student getStudentByUserId(Integer userId);
}

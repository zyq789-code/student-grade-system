package com.student.service.impl;

import com.student.entity.Student;
import com.student.mapper.StudentMapper;
import com.student.service.StudentService;
import com.student.util.RedisUtil;
import com.github.pagehelper.PageHelper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class StudentServiceImpl implements StudentService {

    @Autowired
    private StudentMapper studentMapper;

    @Override
    public List<Student> getAllStudents() {
        return studentMapper.selectAll();
    }

    @Override
    public List<Student> getStudentsByPage(int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        return studentMapper.selectAll();
    }

    /**
     * 根据ID查询学生（加了Redis缓存）
     *
     * 这个方法是"热门查询"——查看成绩、编辑学生时都会调用
     * 每次都查数据库太浪费，用Redis缓存5分钟
     *
     * 缓存key的命名规则："表名:ID"
     * 比如查ID为3的学生 → key = "student:3"
     */
    @Override
    public Student getStudentById(Integer id) {
        String key = "student:" + id;
        return RedisUtil.getFromCache(key, Student.class,
                () -> studentMapper.selectById(id));
    }

    @Override
    public boolean addStudent(Student student) {
        boolean result = studentMapper.insert(student) > 0;
        // 新增数据后，清空列表缓存（因为列表变了）
        if (result) {
            RedisUtil.deleteCache("student:list");
        }
        return result;
    }

    /**
     * 修改学生（要删缓存！）
     *
     * 为什么修改后要删缓存？
     * 如果不删，缓存里存的还是旧数据
     * 用户看到的就是修改前的信息
     * 这叫"缓存一致性"问题
     */
    @Override
    public boolean updateStudent(Student student) {
        boolean result = studentMapper.update(student) > 0;
        if (result) {
            RedisUtil.deleteCache("student:" + student.getId());
            RedisUtil.deleteCache("student:list");
        }
        return result;
    }

    @Override
    public boolean deleteStudent(Integer id) {
        boolean result = studentMapper.deleteById(id) > 0;
        if (result) {
            RedisUtil.deleteCache("student:" + id);
            RedisUtil.deleteCache("student:list");
        }
        return result;
    }

    @Override
    public List<Student> searchStudents(String keyword) {
        return studentMapper.selectByCondition(keyword);
    }

    @Override
    public Student getStudentByUserId(Integer userId) {
        return studentMapper.selectByUserId(userId);
    }
}

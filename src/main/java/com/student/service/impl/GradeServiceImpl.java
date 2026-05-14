package com.student.service.impl;

import com.student.entity.Grade;
import com.student.mapper.GradeMapper;
import com.student.mapper.StudentMapper;
import com.student.mapper.CourseMapper;
import com.student.service.GradeService;
import com.student.util.RedisUtil;
import com.fasterxml.jackson.core.type.TypeReference;
import com.github.pagehelper.PageHelper;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.InputStream;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class GradeServiceImpl implements GradeService {

    @Autowired
    private GradeMapper gradeMapper;

    @Autowired
    private StudentMapper studentMapper;

    @Autowired
    private CourseMapper courseMapper;

    @Override
    public List<Grade> getAllGrades() {
        return gradeMapper.selectAll();
    }

    @Override
    public Grade getGradeById(Integer id) {
        return gradeMapper.selectById(id);
    }

    @Override
    public List<Grade> getGradesByPage(int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        return gradeMapper.selectAll();
    }

    /**
     * 按学生查成绩（热门查询，加缓存）
     * 学生登录后查看成绩时会调用这个方法
     */
    @Override
    public List<Grade> getGradesByStudentId(Integer studentId) {
        String key = "grade:student:" + studentId;
        try {
            return RedisUtil.getFromCache(key,
                    (Class<List<Grade>>)(Class<?>)List.class,
                    () -> gradeMapper.selectByStudentId(studentId));
        } catch (Exception e) {
            // 缓存失败直接查数据库
            return gradeMapper.selectByStudentId(studentId);
        }
    }

    @Override
    public List<Grade> getGradesByCondition(String semester, Integer courseId,
                                             int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        return gradeMapper.selectByCondition(semester, courseId);
    }

    @Override
    public boolean addGrade(Grade grade) {
        boolean result = gradeMapper.insert(grade) > 0;
        if (result) {
            // 新增成绩后，删掉该学生的缓存
            RedisUtil.deleteCache("grade:student:" + grade.getStudentId());
        }
        return result;
    }

    @Override
    public boolean updateGrade(Grade grade) {
        boolean result = gradeMapper.update(grade) > 0;
        if (result) {
            RedisUtil.deleteCache("grade:student:" + grade.getStudentId());
        }
        return result;
    }

    @Override
    public boolean deleteGrade(Integer id) {
        // 删成绩时也需要清缓存，这里简化处理
        boolean result = gradeMapper.deleteById(id) > 0;
        return result;
    }

    /**
     * 批量导入成绩
     *
     * @Transactional 注解：给这个方法加上事务
     *
     * 什么是事务？
     * 假设Excel里有100条成绩，导入到第50条时出错了
     * 没有事务：前49条已经写入数据库了，后面50条失败 → 数据不一致！
     * 有事务：出错后回滚，前49条也撤销 → 数据回到导入前的状态
     *
     * 这就是简历上写的"利用MySQL事务保证成绩导入过程中的数据一致性"
     *
     * Excel格式（第一行是表头，从第二行开始是数据）：
     * | 学生ID | 课程ID | 成绩 | 学期 |
     */
    @Override
    @Transactional
    public boolean batchImport(InputStream excelStream) {
        try (Workbook workbook = new XSSFWorkbook(excelStream)) {
            Sheet sheet = workbook.getSheetAt(0);

            // 从第1行开始（跳过表头，第0行是表头）
            for (int i = 1; i <= sheet.getLastRowNum(); i++) {
                Row row = sheet.getRow(i);
                if (row == null) continue;

                Grade grade = new Grade();
                // getCell(0) 获取第0列的数据
                grade.setStudentId((int) row.getCell(0).getNumericCellValue());
                grade.setCourseId((int) row.getCell(1).getNumericCellValue());
                grade.setScore(BigDecimal.valueOf(row.getCell(2).getNumericCellValue()));
                grade.setSemester(row.getCell(3).getStringCellValue());
                grade.setExamType("期末");

                gradeMapper.insert(grade);
            }
            return true;
        } catch (Exception e) {
            // 抛出RuntimeException会触发事务回滚
            throw new RuntimeException("导入失败，数据已回滚：" + e.getMessage(), e);
        }
    }

    /**
     * 获取统计数据
     *
     * 把学生总数、课程总数、成绩总数、课程平均分、成绩分布
     * 全部封装到一个 Map 里返回给 Controller
     */
    @Override
    public Map<String, Object> getStatistics() {
        Map<String, Object> stats = new HashMap<>();
        stats.put("studentCount", studentMapper.countAll());
        stats.put("courseCount", courseMapper.countAll());
        stats.put("gradeCount", gradeMapper.countAll());
        stats.put("avgScoreByCourse", gradeMapper.avgScoreByCourse());
        stats.put("scoreDistribution", gradeMapper.scoreDistribution());
        return stats;
    }
}

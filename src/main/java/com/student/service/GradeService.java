package com.student.service;

import com.student.entity.Grade;
import java.io.InputStream;
import java.util.List;
import java.util.Map;

public interface GradeService {

    /** 查询所有成绩 */
    List<Grade> getAllGrades();

    /** 根据ID查询单条成绩 */
    Grade getGradeById(Integer id);

    /** 分页查询成绩 */
    List<Grade> getGradesByPage(int pageNum, int pageSize);

    /** 按学生查成绩 */
    List<Grade> getGradesByStudentId(Integer studentId);

    /** 按条件筛选 */
    List<Grade> getGradesByCondition(String semester, Integer courseId, int pageNum, int pageSize);

    /** 录入成绩 */
    boolean addGrade(Grade grade);

    /** 修改成绩 */
    boolean updateGrade(Grade grade);

    /** 删除成绩 */
    boolean deleteGrade(Integer id);

    /** 批量导入成绩（用事务保证数据一致性） */
    boolean batchImport(InputStream excelStream);

    /** 获取统计数据 */
    Map<String, Object> getStatistics();
}

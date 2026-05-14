package com.student.mapper;

import com.student.entity.Grade;
import org.apache.ibatis.annotations.Param;
import java.util.List;
import java.util.Map;

public interface GradeMapper {

    /** 查询所有成绩（带学生和课程名称） */
    List<Grade> selectAll();

    /** 根据ID查询单条成绩 */
    Grade selectById(Integer id);

    /** 根据学生ID查成绩 */
    List<Grade> selectByStudentId(Integer studentId);

    /** 按学期和课程筛选 */
    List<Grade> selectByCondition(@Param("semester") String semester,
                                  @Param("courseId") Integer courseId);

    /** 新增成绩 */
    int insert(Grade grade);

    /** 修改成绩 */
    int update(Grade grade);

    /** 删除成绩 */
    int deleteById(Integer id);

    /** 统计成绩总数 */
    int countAll();

    /** 按课程统计平均成绩 */
    List<Map<String, Object>> avgScoreByCourse();

    /** 成绩分布统计（优秀/良好/及格/不及格） */
    List<Map<String, Object>> scoreDistribution();
}

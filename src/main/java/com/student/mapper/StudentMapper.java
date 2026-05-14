package com.student.mapper;

import com.student.entity.Student;
import org.apache.ibatis.annotations.Param;
import java.util.List;

/**
 * 学生Mapper接口
 *
 * 注意：这个接口不需要写实现类！
 * MyBatis 会在运行时自动根据 StudentMapper.xml 里的SQL生成实现类
 *
 * Spring容器启动时：
 * 1. 扫描到这个接口
 * 2. 读取同名的 XML 文件中的SQL
 * 3. 动态生成实现类
 * 4. 注册到Spring容器中
 *
 * 所以你在Service里 @Autowired StudentMapper 就能直接用了
 */
public interface StudentMapper {

    /** 查询所有学生 */
    List<Student> selectAll();

    /** 根据ID查询单个学生 */
    Student selectById(Integer id);

    /** 新增学生，返回影响的行数 */
    int insert(Student student);

    /** 修改学生，返回影响的行数 */
    int update(Student student);

    /** 根据ID删除学生，返回影响的行数 */
    int deleteById(Integer id);

    /** 按姓名或学号模糊搜索 */
    List<Student> selectByCondition(@Param("keyword") String keyword);

    /** 根据用户ID查询学生（学生登录后查自己的信息用） */
    Student selectByUserId(Integer userId);

    /** 统计学生总数 */
    int countAll();
}

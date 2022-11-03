package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Student;
import org.apache.ibatis.annotations.Mapper;

/**
 * @author Alaskaboo
 * @description 针对表【t_student(学生表)】的数据库操作Mapper
 * @createDate 2022-10-24 12:22:31
 * @Entity com.campus.entity.Student
 */
@Mapper
public interface StudentMapper extends BaseMapper<Student> {

}

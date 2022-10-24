package com.campus.mapper;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.campus.entity.Student;
import com.campus.entity.Teacher;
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

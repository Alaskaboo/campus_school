package com.campus.mapper;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.campus.entity.Teacher;
import org.apache.ibatis.annotations.Mapper;

/**
 * @author Alaskaboo
 * @description 针对表【t_teacher(教师表)】的数据库操作Mapper
 * @createDate 2022-10-24 11:09:59
 * @Entity com.campus.entity.Teacher
 */
@Mapper
public interface TeacherMapper extends BaseMapper<Teacher> {

}

package com.campus.mapper.connection;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.connection.ClazzTeacher;
import org.apache.ibatis.annotations.Mapper;

/**
* @author Alaskaboo
* @description 针对表【t_clazz_teacher(教师班级中间表)】的数据库操作Mapper
* @createDate 2022-10-22 11:19:42
* @Entity com.campus.entity.connection.ClazzTeacher
*/
@Mapper
public interface ClazzTeacherMapper extends BaseMapper<ClazzTeacher> {

}





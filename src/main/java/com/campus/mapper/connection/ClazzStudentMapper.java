package com.campus.mapper.connection;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.connection.ClazzStudent;
import org.apache.ibatis.annotations.Mapper;

/**
* @author Alaskaboo
* @description 针对表【t_clazz_student(学生班级中间表)】的数据库操作Mapper
* @createDate 2022-10-22 09:47:42
* @Entity com.campus.entity.connection.ClazzStudent
*/
@Mapper
public interface ClazzStudentMapper extends BaseMapper<ClazzStudent> {

}





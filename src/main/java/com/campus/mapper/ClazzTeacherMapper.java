package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Clazz.ClazzTeacher;
import org.apache.ibatis.annotations.Mapper;

/**
 * @author Alaskaboo
 * @description 针对表【t_clazz_teacher(教师班级中间表)】的数据库操作Mapper
 * @createDate 2022-10-24 11:10:25
 * @Entity com.campus.entity.Clazz.ClazzTeacher
 */
@Mapper
public interface ClazzTeacherMapper extends BaseMapper<ClazzTeacher> {

}





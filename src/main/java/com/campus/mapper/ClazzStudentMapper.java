package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Clazz.ClazzStudent;
import org.apache.ibatis.annotations.Mapper;

/**
 * @author Alaskaboo
 * @description 针对表【t_clazz_student】的数据库操作Mapper
 * @createDate 2022-10-24 12:22:46
 * @Entity com.campus.entity.Clazz.ClazzStudent
 */
@Mapper
public interface ClazzStudentMapper extends BaseMapper<ClazzStudent> {

}





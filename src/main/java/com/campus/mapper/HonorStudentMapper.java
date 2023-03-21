package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Honor.HonorStudent;
import org.apache.ibatis.annotations.Mapper;

/**
* @author Alaskaboo
* @description 针对表【t_honor_student】的数据库操作Mapper
* @createDate 2022-10-27 20:27:24
* @Entity com.campus.entity.Honor.HonorStudent
*/
@Mapper
public interface HonorStudentMapper extends BaseMapper<HonorStudent> {

}





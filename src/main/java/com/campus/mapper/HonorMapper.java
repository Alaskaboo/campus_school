package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Honor.Honor;
import org.apache.ibatis.annotations.Mapper;

/**
* @author Alaskaboo
* @description 针对表【t_honor】的数据库操作Mapper
* @createDate 2022-10-27 19:59:17
* @Entity com.campus.entity.Honor.Honor
*/
@Mapper
public interface HonorMapper extends BaseMapper<Honor> {

}





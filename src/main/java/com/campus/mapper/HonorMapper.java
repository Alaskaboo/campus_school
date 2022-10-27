package com.campus.mapper;

import com.campus.entity.Honor;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
* @author Alaskaboo
* @description 针对表【t_honor】的数据库操作Mapper
* @createDate 2022-10-27 19:59:17
* @Entity com.campus.entity.Honor
*/
@Mapper
public interface HonorMapper extends BaseMapper<Honor> {

}





package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Info;
import org.apache.ibatis.annotations.Mapper;

/**
* @author Alaskaboo
* @description 针对表【t_info】的数据库操作Mapper
* @createDate 2022-11-02 19:33:37
* @Entity com.campus.entity.Info
*/
@Mapper
public interface InfoMapper extends BaseMapper<Info> {

}





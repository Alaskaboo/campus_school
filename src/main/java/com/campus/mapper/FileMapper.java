package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.File.File;
import org.apache.ibatis.annotations.Mapper;

/**
* @author Alaskaboo
* @description 针对表【t_file】的数据库操作Mapper
* @createDate 2022-10-29 20:42:03
* @Entity com.campus.entity.File.File
*/
@Mapper
public interface FileMapper extends BaseMapper<File> {

}





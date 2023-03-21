package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.File.FileUpload;
import org.apache.ibatis.annotations.Mapper;

/**
* @author Alaskaboo
* @description 针对表【t_file_upload】的数据库操作Mapper
* @createDate 2022-11-09 23:21:58
* @Entity com.campus.entity.File.FileUpload
*/
@Mapper
public interface FileUploadMapper extends BaseMapper<FileUpload> {

}





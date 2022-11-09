package com.campus.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.FileUpload;
import com.campus.service.FileUploadService;
import com.campus.mapper.FileUploadMapper;
import org.springframework.stereotype.Service;

/**
* @author Alaskaboo
* @description 针对表【t_file_upload】的数据库操作Service实现
* @createDate 2022-11-09 23:21:58
*/
@Service
public class FileUploadServiceImpl extends ServiceImpl<FileUploadMapper, FileUpload>
    implements FileUploadService{

}





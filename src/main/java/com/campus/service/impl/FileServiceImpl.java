package com.campus.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.File.File;
import com.campus.mapper.FileMapper;
import com.campus.service.FileService;
import org.springframework.stereotype.Service;

/**
* @author Alaskaboo
* @description 针对表【t_file】的数据库操作Service实现
* @createDate 2022-10-29 20:42:03
*/
@Service
public class FileServiceImpl extends ServiceImpl<FileMapper, File>
    implements FileService{

}





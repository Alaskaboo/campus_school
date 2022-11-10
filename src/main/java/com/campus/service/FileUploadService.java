package com.campus.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.entity.Clazz;
import com.campus.entity.FileUpload;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.vo.FileUploadVO;

/**
* @author Alaskaboo
* @description 针对表【t_file_upload】的数据库操作Service
* @createDate 2022-11-09 23:21:58
*/
public interface FileUploadService extends IService<FileUpload> {
    /**
     * 模糊查询
     * @param page
     * @param fileUpload
     * @return
     */
    IPage<FileUploadVO> getFileUploadPage(Page<FileUpload> page, FileUpload fileUpload);

}

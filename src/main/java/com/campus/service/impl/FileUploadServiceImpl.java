package com.campus.service.impl;

import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.FileUpload;
import com.campus.entity.Student;
import com.campus.entity.vo.FileUploadVO;
import com.campus.entity.vo.StudentVO;
import com.campus.service.FileUploadService;
import com.campus.mapper.FileUploadMapper;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

/**
* @author Alaskaboo
* @description 针对表【t_file_upload】的数据库操作Service实现
* @createDate 2022-11-09 23:21:58
*/
@Service
public class FileUploadServiceImpl extends ServiceImpl<FileUploadMapper, FileUpload>
    implements FileUploadService{

    @Override
    public IPage<FileUploadVO> getFileUploadPage(Page<FileUpload> page, FileUpload fileUpload) {
        QueryWrapper<FileUpload> queryWrapper = new QueryWrapper<>();
        if (!StringUtils.isEmpty(fileUpload.getRemark())) {
            queryWrapper.like("remark", fileUpload.getRemark());
        }
        if (!StringUtils.isEmpty(fileUpload.getFileType())) {
            queryWrapper.like("file_type", fileUpload.getFileType());
        }
        if (!StringUtils.isEmpty(fileUpload.getNewFilename())) {
            queryWrapper.like("new_filename", fileUpload.getNewFilename());
        }
        queryWrapper.orderByAsc("id");
        List<FileUpload> fileUploadList = baseMapper.selectList(queryWrapper);
        List<FileUploadVO> list = new ArrayList<>();
        fileUploadList.forEach(fileUpload1 -> {
            FileUploadVO fileUploadVO = new FileUploadVO();
            BeanUtil.copyProperties(fileUpload1, fileUploadVO);
            list.add(fileUploadVO);
        });
        Page<FileUpload> page1 = baseMapper.selectPage(page, queryWrapper);
        Page<FileUploadVO> resPage = new Page<>();
        BeanUtil.copyProperties(page1,resPage);
        return resPage.setRecords(list);
    }
}





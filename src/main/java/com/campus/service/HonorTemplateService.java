package com.campus.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.entity.HonorTemplate;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.Student;

/**
 * @author Alaskaboo
 * @description 针对表【t_honor_template】的数据库操作Service
 * @createDate 2022-10-26 23:23:24
 */
public interface HonorTemplateService extends IService<HonorTemplate> {
    /**
     * 查询所有学生
     *
     * @param page
     * @param honorTemplate
     * @return
     */
    IPage<HonorTemplate> honorTemplateList(Page<HonorTemplate> page, HonorTemplate honorTemplate);
}

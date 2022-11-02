package com.campus.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.entity.Info;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.Student;

/**
* @author Alaskaboo
* @description 针对表【t_info】的数据库操作Service
* @createDate 2022-11-02 19:33:37
*/
public interface InfoService extends IService<Info> {
    /**
     * 信息
     * @param page
     * @param info
     * @return
     */
    IPage<Info> InfoList(Page<Info> page, Info info);
}

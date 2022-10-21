package com.campus.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.common.utils.ResultBody;
import com.campus.entity.Clazz;
import com.campus.entity.User;

/**
 * @author Alaskaboo
 * @description 针对表【t_class(班级表)】的数据库操作Service
 * @createDate 2022-10-21 10:39:08
 */
public interface ClazzService extends IService<Clazz> {
    /**
     * 保存班级
     *
     * @param clazz
     * @return
     */
    ResultBody saveClazz(Clazz clazz);

    /**
     * 班级查询
     *
     * @param page
     * @param clazz
     * @return
     */
    IPage<Clazz> getClazzPage(Page<Clazz> page, Clazz clazz);
}

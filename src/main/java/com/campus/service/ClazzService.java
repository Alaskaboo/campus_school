package com.campus.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.Clazz;
import com.campus.entity.ResultBody;

/**
 * @author Alaskaboo
 * @description 针对表【t_clazz(班级表)】的数据库操作Service
 * @createDate 2022-10-24 11:10:14
 */
public interface ClazzService extends IService<Clazz> {
    /**
     * 保存班级
     *
     * @param clazz
     * @return
     */
    ResultBody saveClazz(Clazz clazz);

}

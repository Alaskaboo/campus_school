package com.campus.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.Info;
import com.campus.mapper.InfoMapper;
import com.campus.service.InfoService;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

/**
 * @author Alaskaboo
 * @description 针对表【t_info】的数据库操作Service实现
 * @createDate 2022-11-02 19:33:37
 */
@Service
public class InfoServiceImpl extends ServiceImpl<InfoMapper, Info> implements InfoService {

    @Override
    public IPage<Info> InfoList(Page<Info> page, Info info) {
        QueryWrapper<Info> queryWrapper = new QueryWrapper<>();
        if (!StringUtils.isEmpty(info.getPublishTitle())) {
            queryWrapper.like("publishTitle", info.getPublishTitle());
        }
        if (!StringUtils.isEmpty(info.getDeadline())) {
            queryWrapper.like("deadline", info.getDeadline());
        }
        if (!StringUtils.isEmpty(info.getPublishTag())) {
            queryWrapper.like("publishTag", info.getPublishTag());
        }
        List<String> creator = new ArrayList<>();
        creator.add(info.getCreateBy());

        queryWrapper.in("createBy",creator);
        queryWrapper.orderByAsc("id");
        return baseMapper.selectPage(page, queryWrapper);
    }
}





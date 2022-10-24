package com.campus.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.Teacher;
import com.campus.mapper.TeacherMapper;
import com.campus.service.TeacherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 * @author Alaskaboo
 * @description 针对表【t_teacher(教师表)】的数据库操作Service实现
 * @createDate 2022-10-24 11:09:59
 */
@Service
public class TeacherServiceImpl extends ServiceImpl<TeacherMapper, Teacher> implements TeacherService {

    @Override
    public IPage<Teacher> selectTeacherList(Page<Teacher> page, Teacher teacher) {
        QueryWrapper<Teacher> queryWrapper = new QueryWrapper<>();
        if (!StringUtils.isEmpty(teacher.getName())) {
            queryWrapper.like("name", teacher.getName());
        }
        if (!StringUtils.isEmpty(teacher.getAccount())) {
            queryWrapper.like("account", teacher.getAccount());
        }
        if (!StringUtils.isEmpty(teacher.getIdentity())) {
            queryWrapper.like("identity", teacher.getIdentity());
        }
        if (!StringUtils.isEmpty(teacher.getTel())) {
            queryWrapper.like("tel", teacher.getTel());
        }
        queryWrapper.orderByDesc("id");
        return baseMapper.selectPage(page, queryWrapper);
    }
}





package com.campus.service.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.Student;
import com.campus.entity.Teacher;
import com.campus.mapper.TeacherMapper;
import com.campus.service.service.TeacherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * <p>
 * 教师表 服务实现类
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
@Service
public class TeacherServiceImpl extends ServiceImpl<TeacherMapper, Teacher> implements TeacherService {
    @Autowired
    private TeacherMapper teacherMapper;

    @Override
    public Teacher selectTeacherById(Long id) {
        return teacherMapper.selectTeacherById(id);
    }

    @Override
    public IPage<Teacher> selectTeacherList(int currentPage, int pageSize, Teacher teacher) {
        LambdaQueryWrapper<Teacher> lqw = new LambdaQueryWrapper<>();
        Page<Teacher> teacherPage = new Page<>(currentPage, pageSize);
        IPage<Teacher> teacherList = teacherMapper.selectTeacherList(teacherPage, lqw);
        return teacherList;
    }

    @Override
    public void deleteTeacherById(int id) {
teacherMapper.deleteTeacherById(id);
    }

    @Override
    public void deleteTeacherByIds(List ids) {
teacherMapper.deleteTeacherByIds(ids);
    }
}

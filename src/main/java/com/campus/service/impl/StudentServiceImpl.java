package com.campus.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.Student;
import com.campus.mapper.StudentMapper;
import com.campus.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 * <p>
 * 学生表 服务实现类
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
@Service
public class StudentServiceImpl extends ServiceImpl<StudentMapper, Student> implements StudentService {
    @Autowired
    private StudentMapper studentMapper;

    /**
     * 根据用户ID查询权限
     *
     * @param id
     * @return
     */
    @Override
    public Student selectPermsById(Long id) {
        return studentMapper.selectStudentById(id);
    }


    /**
     * 查询所有学生
     * @param currentPage
     * @param pageSize
     * @param student
     * @return
     */
    @Override
    public IPage<Student> selectStudentList(Page<Student> page , Student student) {
        QueryWrapper<Student> queryWrapper = new QueryWrapper<>();
        if(!StringUtils.isEmpty(student.getName())){
            queryWrapper.like("name",student.getName());
        }
        if(!StringUtils.isEmpty(student.getAccount())){
            queryWrapper.like("account",student.getAccount());
        }if (!StringUtils.isEmpty(student.getIdentity())){
            queryWrapper.like("identity",student.getIdentity());
        }if (!StringUtils.isEmpty(student.getTel())){
            queryWrapper.like("tel",student.getTel());
        }
        queryWrapper.orderByDesc("id");
        return baseMapper.selectPage(page, queryWrapper);
    }
}

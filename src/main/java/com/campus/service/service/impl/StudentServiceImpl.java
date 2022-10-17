package com.campus.service.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.Student;
import com.campus.mapper.StudentMapper;
import com.campus.service.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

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

    @Override
    public void deleteStudentByIds(List ids) {
        studentMapper.deleteStudentByIds(ids);
    }

    /**
     * 查询所有学生
     * @param currentPage
     * @param pageSize
     * @param student
     * @return
     */
    @Override
    public IPage<Student> selectStudentList(int currentPage, int pageSize, Student student) {
        LambdaQueryWrapper<Student> lqw = new LambdaQueryWrapper<>();
        IPage<Student> studentPage = new Page<>(currentPage, pageSize);
        IPage<Student> students = studentMapper.selectStudentList(studentPage, lqw);
        return students;
    }
    /**
     * 通过id删除
     *
     * @param id
     */
    @Override
    public void deleteStudentById(int id) {
        studentMapper.deleteStudentById(id);
    }


}

package com.campus.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.Student;
import com.campus.entity.vo.Student.StudentVO;

/**
 * @author Alaskaboo
 * @description 针对表【t_student(学生表)】的数据库操作Service
 * @createDate 2022-10-24 12:22:31
 */
public interface StudentService extends IService<Student> {
    /**
     * 查询所有学生
     *
     * @param page
     * @param student
     * @return
     */
    IPage<StudentVO> selectStudentList(Page<Student> page, Student student);
}

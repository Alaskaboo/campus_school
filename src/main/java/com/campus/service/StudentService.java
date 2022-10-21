package com.campus.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.Student;

/**
 * <p>
 * 学生表 服务类
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
public interface StudentService extends IService<Student> {
    /**
     * 根据用户ID查询权限
     *
     * @param id
     * @return
     */
    Student selectPermsById(Long id);


    /**
     * 查询所有学生
     *
     * @param currentPage
     * @param pageSize
     * @param student
     * @return
     */
    IPage<Student> selectStudentList(Page<Student> page ,Student student);

}

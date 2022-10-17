package com.campus.service.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.Student;

import java.util.List;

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
     * 通过id删除
     *
     * @param ids
     */
    void deleteStudentByIds(List ids);

    /**
     * 查询所有学生
     *
     * @param currentPage
     * @param pageSize
     * @param student
     * @return
     */
    IPage<Student> selectStudentList(int currentPage, int pageSize, Student student);

    /**
     * 通过id删除
     *
     * @param id
     */
    void deleteStudentById(int id);
}

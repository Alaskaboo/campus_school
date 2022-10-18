package com.campus.service.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.Student;
import com.campus.entity.Teacher;

import java.util.List;

/**
 * <p>
 * 教师表 服务类
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
public interface TeacherService extends IService<Teacher> {
    /**
     * 根据用户ID查询权限
     *
     * @param id
     * @return
     */
    Teacher selectTeacherById(Long id);

    /**
     * 查询所有学生
     *
     * @param currentPage
     * @param pageSize
     * @param teacher
     * @return
     */

    IPage<Teacher> selectTeacherList(int currentPage, int pageSize, Teacher teacher);

}

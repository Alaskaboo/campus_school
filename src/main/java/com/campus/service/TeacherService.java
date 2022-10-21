package com.campus.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.Teacher;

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

    IPage<Teacher> selectTeacherList(Page<Teacher> page, Teacher teacher);

}

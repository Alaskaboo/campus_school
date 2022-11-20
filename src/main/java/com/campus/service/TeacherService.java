package com.campus.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.Teacher;
import com.campus.entity.vo.Teacher.TeacherVO;

/**
 * @author Alaskaboo
 * @description 针对表【t_teacher(教师表)】的数据库操作Service
 * @createDate 2022-10-24 11:09:59
 */
public interface TeacherService extends IService<Teacher> {

    /**
     * 查询所有学生
     * @param page
     * @param teacher
     * @return
     */
    IPage<TeacherVO> selectTeacherList(Page<Teacher> page, Teacher teacher);
}

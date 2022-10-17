package com.campus.controller;


import com.baomidou.mybatisplus.core.metadata.IPage;
import com.campus.common.config.CodeConfig;
import com.campus.common.utils.ResultBody;
import com.campus.entity.Student;
import com.campus.entity.Teacher;
import com.campus.service.service.TeacherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;

/**
 * <p>
 * 教师表 前端控制器
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
@RestController
@RequestMapping("/campus/teacher")
public class TeacherController {
    @Autowired
    private TeacherService teacherService;

    /**
     * 根据用户ID查询权限
     *
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    public ResultBody selectTeacherById(@PathVariable Long id) {
        Teacher teacherInfo = teacherService.selectTeacherById(id);
        if (teacherInfo != null) {
            return ResultBody.ok().data("teacherInfo", teacherInfo);
        }
        return ResultBody.error(CodeConfig.ERROR_Information).describe(CodeConfig.ERROR_Information.message);
    }
    /**
     * 查询所有学生
     *
     * @param currentPage
     * @param pageSize
     * @param student
     * @return
     */
    @GetMapping("/{currentPage}/{pageSize}")
    private ResultBody selectStudentList(@PathVariable int currentPage, @PathVariable int pageSize, Teacher teacher) {
        //分页
        IPage<Teacher> teacherInfo = teacherService.selectTeacherList(currentPage, pageSize, teacher);
        //如果当前页码值大于了总页码值，那么重新执行查询操作，使用最大页码值作为当前页码值
        if (currentPage > teacherInfo.getPages()) {
            teacherInfo = teacherService.selectTeacherList((int) teacherInfo.getPages(), pageSize, teacher);
        }
        return ResultBody.ok().data("teacherInfo", teacherInfo);
    }

    /**
     * 通过id删除
     *
     * @param id
     */
    @DeleteMapping("/{id}")
    public ResultBody deleteStudentById(@PathVariable int id) {
        try {
            teacherService.deleteTeacherById(id);
        } catch (Exception e) {
            return ResultBody.error();
        }
        return ResultBody.ok().message(CodeConfig.DELETE_USER.message);
    }

    /**
     * 通过ids删除
     * @param ids
     * @return
     */
    @DeleteMapping
    public ResultBody deleteStudentByIds(@RequestBody Long[] ids) {
        try {
            teacherService.deleteTeacherByIds(Arrays.asList(ids));
        } catch (Exception e) {
            e.printStackTrace();
            return ResultBody.error();
        }
        return ResultBody.ok().message(CodeConfig.DELETE_USER.message);
    }
}

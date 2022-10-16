package com.campus.controller;


import com.baomidou.mybatisplus.core.metadata.IPage;
import com.campus.common.config.CodeConfig;
import com.campus.entity.Student;
import com.campus.service.service.StudentService;
import com.campus.common.utils.ResultBody;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * <p>
 * 学生表 前端控制器
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
@RestController
@RequestMapping("/campus/student")
@Transactional(rollbackFor = Exception.class)
public class StudentController {
    @Autowired
    private StudentService studentService;

    /**
     * 根据用户ID查询权限
     *
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    private ResultBody selectPermsById(@PathVariable Long id) {
        Student studentInfo = studentService.selectPermsById(id);
        if (studentInfo != null) {
            return ResultBody.ok().data("studentInfo", studentInfo);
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
    private ResultBody selectStudentList(@PathVariable int currentPage, @PathVariable int pageSize, Student student) {
        //分页
        IPage<Student> studentInfo = studentService.selectStudentList(currentPage, pageSize, student);
        //如果当前页码值大于了总页码值，那么重新执行查询操作，使用最大页码值作为当前页码值
        if (currentPage > studentInfo.getPages()) {
            studentInfo = studentService.selectStudentList((int) studentInfo.getPages(), pageSize, student);
        }
        return ResultBody.ok().data("studentInfo", studentInfo);
    }

    /**
     * 通过id删除
     *
     * @param id
     */
    @DeleteMapping("/{id}")
    public ResultBody deleteStudentById(@PathVariable int id) {
        try {
            studentService.deleteStudentById(id);
        } catch (Exception e) {
            return ResultBody.error();
        }
        return ResultBody.ok().message(CodeConfig.DELETE_USER.message);
    }

    /**
     * 通过ids删除
     */
    @DeleteMapping("/delete")
    public ResultBody deleteStudentByIds(@RequestBody Long[] ids) {
        try {
            studentService.deleteStudentByIds(Arrays.asList(ids));
        } catch (Exception e) {
            e.printStackTrace();
            return ResultBody.error();
        }
        return ResultBody.ok().message(CodeConfig.DELETE_USER.message);
    }
}

package com.campus.controller;


import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.common.config.CodeConfig;
import com.campus.common.utils.ResultBody;
import com.campus.entity.Student;
import com.campus.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;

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
        Page<Student> studentPage = new Page<>(currentPage, pageSize);
        //分页
        IPage<Student> studentInfo = studentService.selectStudentList(studentPage, student);
        //如果当前页码值大于了总页码值，那么重新执行查询操作，使用最大页码值作为当前页码值
        if (studentInfo.getTotal()>0) {
            return ResultBody.ok().data("studentInfo", studentInfo).message(CodeConfig.QUERY_SUCCESS.message);
        }
        return ResultBody.error().message(CodeConfig.QUERY_FAIL.message);
    }

    /**
     * 通过ids删除
     *
     * @param ids
     * @return
     */
    @DeleteMapping
    public ResultBody deleteStudentByIds(@RequestBody Long[] ids) {
        try {
            studentService.removeByIds(Arrays.asList(ids));
        } catch (Exception e) {
            e.printStackTrace();
            return ResultBody.error();
        }
        return ResultBody.ok().message(CodeConfig.DELETE_USER.message);
    }

}

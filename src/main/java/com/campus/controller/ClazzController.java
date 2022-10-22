package com.campus.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.common.config.CodeConfig;
import com.campus.common.utils.ResultBody;
import com.campus.entity.Clazz;
import com.campus.entity.Teacher;
import com.campus.entity.connection.ClazzStudent;
import com.campus.entity.Student;
import com.campus.entity.connection.ClazzTeacher;
import com.campus.service.ClazzService;
import com.campus.service.TeacherService;
import com.campus.service.connection.ClazzStudentService;
import com.campus.service.StudentService;
import com.campus.service.UserService;
import com.campus.service.connection.ClazzTeacherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;
import java.util.List;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-10-21 12:56
 **/
@RestController
@RequestMapping("/campus/clazz")
public class ClazzController {
    @Autowired
    private ClazzService clazzService;
    @Autowired
    private ClazzTeacherService clazzTeacherService;
    @Autowired
    private ClazzStudentService clazzStudentService;
    @Autowired
    private StudentService studentService;
    @Autowired
    private TeacherService teacherService;

    /**
     * 新增班级
     *
     * @param clazz
     * @return
     */
    @PostMapping
    public ResultBody saveClazz(@RequestBody Clazz clazz) {
        return clazzService.saveClazz(clazz);
    }

    /**
     * 批量删除
     *
     * @param ids
     * @return
     */
    @DeleteMapping
    public ResultBody deleteClazzByIds(@RequestBody Long[] ids) {
        try {
            clazzService.removeByIds(Arrays.asList(ids));
            clazzStudentService.remove(new QueryWrapper<ClazzStudent>().in("class_id",ids));
            clazzTeacherService.remove(new QueryWrapper<ClazzTeacher>().in("class_id",ids));
        } catch (Exception e) {
            e.printStackTrace();
            return ResultBody.error().message(CodeConfig.DELETE_FAIL.message);
        }
        return ResultBody.ok().message(CodeConfig.DELETE_SUCCESS.message);
    }

    /**
     * 更新班级
     *
     * @param clazz
     * @return
     */
    @PutMapping
    public ResultBody updateClazz(@RequestBody Clazz clazz) {
        try {
            clazzService.updateById(clazz);
        } catch (Exception e) {
            e.printStackTrace();
            return ResultBody.error().message(CodeConfig.UPDATE_FAIL.message);
        }
        return ResultBody.ok().message(CodeConfig.UPDATE_SUCCESS.message);
    }

    /**
     * 模糊查询
     *
     * @param currentPage
     * @param pageSize
     * @param clazz
     * @return
     */
    @GetMapping("/{currentPage}/{pageSize}")
    public ResultBody getClazz(@PathVariable("currentPage") Integer currentPage, @PathVariable("pageSize") Integer pageSize, Clazz clazz) {
        //分页信息封装Page对象
        Page<Clazz> page = new Page<>(currentPage, pageSize);
        //进行查询
        IPage<Clazz> clazzInfo = clazzService.getClazzPage(page, clazz);
        List<Clazz> clazzList = clazzInfo.getRecords();
        for (Clazz clazz1 : clazzList) {
            List<Student> studentList = studentService.list(new QueryWrapper<Student>()
                    .inSql("id", "select student_id from t_clazz_student where class_id=" + clazz1.getId()));
            List<Teacher> teacherList = teacherService.list(new QueryWrapper<Teacher>()
                    .inSql("id", "select teacher_id from t_clazz_teacher where class_id=" + clazz1.getId()));
            clazz1.setStudentList(studentList);
            clazz1.setTeacherList(teacherList);
        }
        if (clazzInfo.getTotal() > 0) {
            //封装Result返回
            return ResultBody.ok().data("clazzInfo", clazzInfo).message(CodeConfig.QUERY_SUCCESS.message);
        }
        return ResultBody.error().message(CodeConfig.QUERY_FAIL.message);
    }

    /**
     * 根据id查询
     *
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    public ResultBody getClazzById(@PathVariable("id") Integer id) {

        Clazz clazzInfo = clazzService.getById(id);
        List<Student> studentList = studentService.list(new QueryWrapper<Student>()
                .inSql("id", "select student_id from t_clazz_student where class_id=" + clazzInfo.getId()));
        clazzInfo.setStudentList(studentList);
        List<Teacher> teacherList = teacherService.list(new QueryWrapper<Teacher>()
                .inSql("id", "select teacher_id from t_clazz_teacher where class_id=" + clazzInfo.getId()));
        clazzInfo.setStudentList(studentList);
        clazzInfo.setTeacherList(teacherList);
        if (clazzInfo != null){
            return ResultBody.ok().data("clazzInfo",clazzInfo).message(CodeConfig.QUERY_SUCCESS.message);
        }
        return ResultBody.error().message(CodeConfig.QUERY_FAIL.message);
    }
}

package com.campus.controller;


import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.common.constant.Constant;
import com.campus.config.CodeConfig;
import com.campus.entity.Clazz;
import com.campus.entity.ClazzStudent;
import com.campus.entity.ResultBody;
import com.campus.entity.Student;
import com.campus.service.ClazzService;
import com.campus.service.ClazzStudentService;
import com.campus.service.StudentService;
import com.campus.util.RedisUtil;
import org.apache.ibatis.annotations.Update;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.*;
import java.util.function.Consumer;
import java.util.function.Predicate;
import java.util.stream.Collectors;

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

    @Autowired
    private RedisUtil redisUtil;
    @Autowired
    private ClazzStudentService clazzStudentService;
    @Autowired
    private ClazzService clazzService;

    /**
     * 添加或者修改
     *
     * @param student
     * @return
     */
    @PostMapping
    public ResultBody save(@RequestBody Student student) {
        if (student.getId() == null || student.getId() == -1) {
            studentService.save(student);
        } else {
            studentService.updateById(student);
        }
        return ResultBody.ok().message(CodeConfig.SUCCESS.message);
    }

    /**
     * 根据用户ID查询
     *
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    private ResultBody selectPermsById(@PathVariable Long id) {
        Student studentInfo = studentService.getById(id);
        List<Clazz> clazzInfo = clazzService.list(new QueryWrapper<Clazz>().inSql("id", "select class_id from t_clazz_student where student_id=" + studentInfo.getId()));
        studentInfo.setClazzList(clazzInfo);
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
        List<Student> studentList = studentInfo.getRecords();
        for (Student student1 : studentList) {
            List<Clazz> clazzList = clazzService.list(new QueryWrapper<Clazz>().inSql("id", "select class_id from t_clazz_student where student_id=" + student1.getId()));
            student1.setClazzList(clazzList);
        }
        //如果当前页码值大于了总页码值，那么重新执行查询操作，使用最大页码值作为当前页码值
        if (studentInfo.getTotal() > 0) {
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
            clazzStudentService.remove(new QueryWrapper<ClazzStudent>().in("student_id", ids));
        } catch (Exception e) {
            e.printStackTrace();
            return ResultBody.error();
        }
        return ResultBody.ok().message(CodeConfig.DELETE_USER.message);
    }

    /**
     * 更新学生班级信息
     *
     * @param id
     * @param clazzIds
     * @return
     */

    @PostMapping("/updateStudentClazzIds/{id}")
    //    @PreAuthorize("hasAuthority('system:student:edit')")
    public ResultBody updateStudents(@PathVariable(value = "id") Long id, @RequestBody Long[] clazzIds) {
        List<ClazzStudent> clazzStudentList = new ArrayList<>();
        Arrays.stream(clazzIds).forEach(clazzId -> {
            ClazzStudent clazzStudent = new ClazzStudent();
            clazzStudent.setClassId(clazzId);
            clazzStudent.setStudentId(id);
            clazzStudentList.add(clazzStudent);
        });
        clazzStudentService.remove(new QueryWrapper<ClazzStudent>().eq("student_id", id));
        clazzStudentService.saveBatch(clazzStudentList);
        redisUtil.removeByPrex(Constant.AUTHORITY_KEY);
        return ResultBody.ok().data("clazzStudentList", clazzStudentList);
    }

    @PostMapping("/join/{id}")
    public ResultBody joinClazzStudent(@PathVariable(value = "id") Long id, @RequestBody String school, @RequestBody String classNum) {
        System.out.println("--------------------------------------------------");
        Student student = studentService.getById(id);
        List<Clazz> clazzList = clazzService.list();
        List<Integer> collect = clazzList.stream().map(Clazz::getId).collect(Collectors.toList());
        System.out.println(collect);
        List<Clazz> schoolList = clazzService.list(new QueryWrapper<Clazz>().inSql("school", "select school from t_clazz"));
        List<Clazz> classNumList = clazzService.list(new QueryWrapper<Clazz>().inSql("class_num", "select class_num from t_clazz"));
        List<ClazzStudent> clazzStudentList = new ArrayList<>();
        for (Clazz school1 : schoolList) {
            for (Clazz clazzNum : classNumList) {
                if (school1.getSchool().equals(school) && clazzNum.getClassNum().equals(classNum)) {
                    ClazzStudent clazzStudent = new ClazzStudent();
                    clazzStudent.setStudentId(id);
                    clazzStudent.setClassId(Long.valueOf(clazzNum.getId()));
                    clazzStudentList.add(clazzStudent);
                    break;
                }
            }
        }
        if (clazzStudentList.size() >0){
            clazzStudentService.saveBatch(clazzStudentList);
            return ResultBody.ok().data("clazzStudentList", clazzStudentList);
        }
        return ResultBody.error(CodeConfig.ERROR_Information).describe(CodeConfig.ERROR_Information.message);
    }
}

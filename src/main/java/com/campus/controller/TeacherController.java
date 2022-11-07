package com.campus.controller;


import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.config.CodeConfig;
import com.campus.entity.Clazz;
import com.campus.entity.ClazzTeacher;
import com.campus.entity.ResultBody;
import com.campus.entity.Teacher;
import com.campus.entity.vo.ClazzVO;
import com.campus.entity.vo.TeacherVO;
import com.campus.service.ClazzService;
import com.campus.service.ClazzTeacherService;
import com.campus.service.TeacherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * <p>
 * 教师表 前端控制器
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-23 14:42:37
 */
@RestController
@RequestMapping("/api/teacher")
public class TeacherController {
    @Autowired
    private TeacherService teacherService;
    @Autowired
    private ClazzService clazzService;
    @Autowired
    private ClazzTeacherService clazzTeacherService;

    /**
     * 添加或者修改
     *
     * @param teacher
     * @return
     */
    @PostMapping
    public ResultBody save(@RequestBody Teacher teacher) {
        if (teacher.getId() == null || teacher.getId() == -1) {
            teacherService.save(teacher);
        } else {
            teacherService.updateById(teacher);
        }
        return ResultBody.ok().message(CodeConfig.SUCCESS.message);
    }

    /**
     * 根据用户ID查询权限
     *
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    public ResultBody selectTeacherById(@PathVariable Long id) {
        Teacher teacherInfo = teacherService.getById(id);
        TeacherVO teacherVO = new TeacherVO();
        BeanUtil.copyProperties(teacherInfo, teacherVO);
        List<Clazz> clazzList = clazzService.list(new QueryWrapper<Clazz>().inSql("id", "select class_id from t_clazz_teacher where teacher_id=" + teacherInfo.getId()));
        List<ClazzVO> list = new ArrayList<>();
        clazzList.forEach(clazz -> {
            ClazzVO clazzVO = new ClazzVO();
            BeanUtil.copyProperties(clazz, clazzVO);
            list.add(clazzVO);
        });
        teacherVO.setClazzList(list);
        return ResultBody.ok().data("teacherInfo", teacherVO);
    }

    /**
     * 查询所有学生
     *
     * @param currentPage
     * @param pageSize
     * @param teacher
     * @return
     */
    @GetMapping("/{currentPage}/{pageSize}")
    private ResultBody selectStudentList(@PathVariable int currentPage, @PathVariable int pageSize, Teacher teacher) {
        Page<Teacher> teacherPage = new Page<>(currentPage, pageSize);
        //分页
        IPage<TeacherVO> teacherInfo = teacherService.selectTeacherList(teacherPage, teacher);
        List<TeacherVO> teacherList = teacherInfo.getRecords();
        for (TeacherVO teacher1 : teacherList) {
            List<Clazz> clazzList = clazzService.list(new QueryWrapper<Clazz>().inSql("id", "select class_id from t_clazz_teacher where teacher_id=" + teacher1.getId()));
            List<ClazzVO> list = new ArrayList<>();
            clazzList.forEach(clazz -> {
                ClazzVO clazzVO = new ClazzVO();
                BeanUtil.copyProperties(clazz, clazzVO);
                list.add(clazzVO);
            });
            teacher1.setClazzList(list);
        }
        //如果当前页码值大于了总页码值，那么重新执行查询操作，使用最大页码值作为当前页码值
        if (teacherInfo.getTotal() > 0) {
            return ResultBody.ok().data("teacherInfo", teacherInfo).message(CodeConfig.QUERY_SUCCESS.message);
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
    public ResultBody deleteStudentByIds(Long[] ids) {
        try {
            teacherService.removeByIds(Arrays.asList(ids));
            clazzTeacherService.remove(new QueryWrapper<ClazzTeacher>().in("teacher_id", ids));
        } catch (Exception e) {
            e.printStackTrace();
            return ResultBody.error();
        }
        return ResultBody.ok().message(CodeConfig.DELETE_USER.message);
    }
}

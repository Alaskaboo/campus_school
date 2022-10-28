package com.campus.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.campus.config.CodeConfig;
import com.campus.config.FileUtil;
import com.campus.entity.*;
import com.campus.service.HonorService;
import com.campus.service.HonorStudentService;
import com.campus.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.Date;
import java.util.List;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-10-27 19:58
 **/
@RestController
@RequestMapping("/api/honor")
public class HonorController {

    @Autowired
    private StudentService studentService;
    @Autowired
    private HonorStudentService honorStudentService;
    @Autowired
    private HonorService honorService;

    /**
     * 添加荣誉
     *
     * @param id
     * @param honor
     * @return
     */
    @PostMapping("/{id}")
    public ResultBody saveHonor(@PathVariable("id") Long id, @RequestBody Honor honor,@RequestParam("imgFile") MultipartFile imgFile) {
        //1.保存荣誉
        honor.setUploadTime(new Date());
        honorService.save(honor);
        //2.获取用户的id
        HonorStudent honorStudent = new HonorStudent();
        honorStudent.setHonorId(Long.valueOf(honor.getId()));
        honorStudent.setStudentId(id);
        //3.写入数据库
        honorStudentService.save(honorStudent);
        return ResultBody.ok().data("honorStudent", honorStudent).data("honor", honor);
    }

    /**
     * 根据学生查询荣誉
     *
     * @param id
     * @return
     */
    @GetMapping("/user/{id}")
    public ResultBody selectTeacherById(@PathVariable Long id) {
        Student studentInfo = studentService.getById(id);
        List<Honor> honorList = honorService.list(new QueryWrapper<Honor>().inSql("id", "select honor_id from t_honor_student where student_id=" + studentInfo.getId()));
        studentInfo.setHonorList(honorList);
        if (studentInfo != null) {
            return ResultBody.ok().data("studentInfo", studentInfo);
        }
        return ResultBody.error(CodeConfig.ERROR_Information).describe(CodeConfig.ERROR_Information.message);
    }

    @PutMapping
    public ResultBody updateHonor(@RequestBody Honor honor) {
        if (honor.getId() != null) {
            honorService.updateById(honor);
        } else {
            return ResultBody.error(CodeConfig.ERROR_Information);
        }
        return ResultBody.ok().data("honor", honor);
    }
}

package com.campus.controller;

import com.campus.entity.Honor;
import com.campus.entity.HonorStudent;
import com.campus.entity.ResultBody;
import com.campus.entity.Student;
import com.campus.service.HonorService;
import com.campus.service.HonorStudentService;
import com.campus.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Date;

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

    @PostMapping("/{id}")
    public ResultBody saveHonor(@PathVariable("id") Long id, @RequestBody Honor honor) {
        //1.保存荣誉
        honor.setUploadTime(new Date());
        honorService.save(honor);
        //2.获取用户的id
        HonorStudent honorStudent = new HonorStudent();
        honorStudent.setHonorId(Long.valueOf(honor.getId()));
        honorStudent.setStudentId(id);
        //3.写入数据库
        honorStudentService.save(honorStudent);
        return ResultBody.ok().data("honorStudent",honorStudent).data("honor",honor);
    }

}

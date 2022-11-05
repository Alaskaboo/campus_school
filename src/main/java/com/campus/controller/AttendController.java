package com.campus.controller;


import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.campus.entity.vo.AttendanceVO;
import com.campus.entity.ClazzStudent;
import com.campus.entity.NoteForLeave;
import com.campus.entity.ResultBody;
import com.campus.entity.Student;
import com.campus.mapper.ClazzStudentMapper;
import com.campus.mapper.LeaveMapper;
import com.campus.mapper.StudentMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
public class AttendController {

    @Autowired
    private ClazzStudentMapper clazzStudentMapper;
    @Autowired
    private StudentMapper studentMapper;
    @Autowired
    private LeaveMapper leaveMapper;

    //出勤表
    @RequestMapping("/attendance/{classid}")
    public ResultBody attendance(@PathVariable("classid") Integer classid,Integer week,Integer day,Integer attend){
        List<Long> students = clazzStudentMapper.selectList(new QueryWrapper<ClazzStudent>().eq("class_id", classid)).stream().map(ClazzStudent::getStudentId).collect(Collectors.toList());
        Map<String, AttendanceVO> data = new HashMap<>();
        for(Long s:students){
            Student student = studentMapper.selectById(s);
            NoteForLeave leave = leaveMapper.selectOne(new QueryWrapper<NoteForLeave>().eq("account", student.getAccount()).eq("week", week).eq("day", day).eq("attend", attend));
            data.put(student.getAccount(),new AttendanceVO(leave!=null,student));
        }
        return ResultBody.ok().data("data",data);
    }


    //请假，需要传入班级id，学生account，第几周，第几天，第几节课
    @RequestMapping("/askforleave")
    public ResultBody forLeave(@RequestBody NoteForLeave leave){
        System.out.println(leave);
        leaveMapper.insert(leave);
        return ResultBody.ok();
    }
}

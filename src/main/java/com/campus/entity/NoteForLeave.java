package com.campus.entity;


import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;

/**
* 
* @TableName note_for_leave
*/
@Data
@AllArgsConstructor
@NoArgsConstructor
public class NoteForLeave implements Serializable {

    /**
    * 
    */
    @TableId(type = IdType.AUTO)
    private Integer id;
    /**
    * 班级id
    */
    private Integer classId;
    /**
    * 请假学生account
    */
    private String account;
    /**
    * 请假周次
    */
    private Integer week;
    /**
    * 请假天次
    */
    private Integer day;
    /**
    * 第几节课
    */
    private Integer attend;

    private String type;
}

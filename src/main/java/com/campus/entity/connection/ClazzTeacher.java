package com.campus.entity.connection;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 教师班级中间表
 * @TableName t_clazz_teacher
 */
@TableName(value ="t_clazz_teacher")
@Data
public class ClazzTeacher implements Serializable {
    /**
     * 
     */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    /**
     * 教师id
     */
    @TableField(value = "teacher_id")
    private String teacherId;

    /**
     * 班级id
     */
    @TableField(value = "class_id")
    private String classId;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}
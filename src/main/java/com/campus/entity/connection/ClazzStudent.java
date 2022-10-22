package com.campus.entity.connection;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 学生班级中间表
 * @TableName t_clazz_student
 */
@TableName(value ="t_clazz_student")
@Data
public class ClazzStudent implements Serializable {
    /**
     * id
     */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    /**
     * 班级id
     */
    @TableField(value = "class_id")
    private String classId;

    /**
     * 学生id
     */
    @TableField(value = "student_id")
    private String studentId;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}
package com.campus.entity.Clazz;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.experimental.Accessors;

import java.io.Serializable;

/**
 * @author Alaskaboo
 * @TableName t_clazz_student
 * @since 2022-10-23 14:42:37
 */
@TableName(value = "t_clazz_student")
@Data
@Accessors(chain = true)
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
    private Long classId;

    /**
     * 学生id
     */
    @TableField(value = "student_id")
    private Long studentId;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}
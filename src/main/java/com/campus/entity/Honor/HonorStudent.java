package com.campus.entity.Honor;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 
 * @author Alaskaboo
 * @TableName t_honor_student
 */
@TableName(value ="t_honor_student")
@Data
public class HonorStudent implements Serializable {
    /**
     * 
     */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    /**
     * 文件夹id
     */
    @TableField(value = "honor_id")
    private Long honorId;

    /**
     * 文件id
     */
    @TableField(value = "student_id")
    private Long studentId;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}
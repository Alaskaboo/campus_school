package com.campus.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

/**
 * 
 * @TableName view_dorm_student
 */
@TableName(value ="view_dorm_student")
@Data
public class DormStudentView implements Serializable {
    /**
     * 宿舍名字
     */
    @TableField(value = "building_name")
    private String building_name;

    /**
     * 宿管职工号
     */
    @TableField(value = "building_admin")
    private String building_admin;

    /**
     * 
     */
    @TableField(value = "id")
    private Integer id;

    /**
     * 
     */
    @TableField(value = "account")
    private String account;

    /**
     * 
     */
    @TableField(value = "building_no")
    private Integer building_no;

    /**
     * 
     */
    @TableField(value = "floor")
    private Integer floor;

    /**
     * 
     */
    @TableField(value = "doorplate")
    private Integer doorplate;

    /**
     * 
     */
    @TableField(value = "bed_no")
    private Integer bed_no;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}
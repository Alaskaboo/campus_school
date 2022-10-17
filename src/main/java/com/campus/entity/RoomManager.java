package com.campus.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 宿管表
 * @author Alaskaboo
 * @TableName t_room_manager
 */
@TableName(value ="t_room_manager")
@Data
public class RoomManager implements Serializable {
    /**
     * 
     */
    @TableId(value = "id", type = IdType.AUTO)
    private Long id;

    /**
     * 工号
     */
    @TableField(value = "account")
    private String account;

    /**
     * 姓名
     */
    @TableField(value = "name")
    private String name;

    /**
     * 性别
     */
    @TableField(value = "sex")
    private String sex;

    /**
     * 教师身份证号
     */
    @TableField(value = "identity")
    private String identity;

    /**
     * 教师电话
     */
    @TableField(value = "tel")
    private String tel;

    /**
     * 寝室
     */
    @TableField(value = "bedroom")
    private String bedroom;

    /**
     * 教师学历
     */
    @TableField(value = "degree")
    private String degree;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}
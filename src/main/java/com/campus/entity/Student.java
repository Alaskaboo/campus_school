package com.campus.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 学生表
 * @TableName t_student
 */
@TableName(value ="t_student")
@Data
public class Student implements Serializable {
    /**
     * 主键
     */
    @TableId(value = "id", type = IdType.AUTO)
    private Long id;

    /**
     * 学号
     */
    @TableField(value = "account")
    private String account;

    /**
     * 姓名
     */
    @TableField(value = "name")
    private String name;

    /**
     * 身份证号码
     */
    @TableField(value = "identity")
    private String identity;

    /**
     * 用户性别（0男，1女，2未知）
     */
    @TableField(value = "sex")
    private String sex;

    /**
     * 所属学院
     */
    @TableField(value = "college")
    private String college;
    /**
     * 所属年级
     */
    @TableField(value = "grade")
    private String grade;
    /**
     * 专业
     */
    @TableField(value = "major")
    private String major;
    /**
     * 班级
     */
    @TableField(value = "classes")
    private String classes;
    /**
     * 寝室
     */
    @TableField(value = "bedroom")
    private String bedroom;

    /**
     * 邮箱
     */
    @TableField(value = "email")
    private String email;

    /**
     * 手机号
     */
    @TableField(value = "tel")
    private String tel;

    /**
     * 父母名
     */
    @TableField(value = "parents_name")
    private String parentsName;

    /**
     * 父母电话
     */
    @TableField(value = "parents_tel")
    private String parentsTel;

    /**
     * 头像
     */
    @TableField(value = "avatar")
    private String avatar;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}
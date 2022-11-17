package com.campus.entity.vo.Clazz;

import lombok.Data;

/**
 * 学生下面班级封装
 * @Author: AlaskaBoo
 * @Date: 2022-11-07 10:29
 **/
@Data
public class ClazzVO {

    private Integer id;

    private String school;

    private String college;

    private String grade;

    private String major;

    private String classes;

    private Integer classNum;

    private String createBy;
}

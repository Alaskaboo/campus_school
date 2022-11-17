package com.campus.entity.vo.Clazz;

import com.campus.entity.vo.ClazzUserVO;
import lombok.Data;

import java.util.List;

/**
 * 学生下面班级封装
 * @Author: AlaskaBoo
 * @Date: 2022-11-07 10:29
 **/
@Data
public class ClazzStudentVO {

    private Integer id;

    private String school;

    private String college;

    private String grade;

    private String major;

    private String classes;

    private Integer classNum;

    private List<ClazzUserVO> studentList;
}

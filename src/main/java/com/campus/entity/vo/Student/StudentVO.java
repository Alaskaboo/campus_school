package com.campus.entity.vo.Student;

import com.campus.entity.vo.Clazz.ClazzVO;
import lombok.Data;

import java.util.List;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-11-05 19:21
 **/
@Data
public class StudentVO {

    private Long id;

    private String name;

    private String account;

    private String sex;

    private String bedroom;

    private String email;

    private String tel;

    private String avatar;

    private String teacher;

    private List<ClazzVO> clazzList;

}

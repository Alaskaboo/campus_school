package com.campus.entity.vo;

import com.campus.entity.SysUser;
import lombok.Data;

import java.util.List;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-11-07 11:25
 **/
@Data
public class TeacherVO2 {

    private Long id;

    private String account;

    private String name;

    private String degree;

    private List<ClazzVO2> clazzList;

}

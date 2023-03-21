package com.campus.entity.vo.Teacher;

import com.campus.entity.System.SysUser;
import com.campus.entity.vo.Clazz.ClazzVO;
import lombok.Data;

import java.util.List;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-11-07 11:25
 **/
@Data
public class TeacherVO {

    private Long id;

    private String account;

    private String name;

    private String sex;

    private String identity;

    private String tel;

    private String college;

    private String degree;

    private List<ClazzVO> clazzList;

    private List<SysUser> userList;
}

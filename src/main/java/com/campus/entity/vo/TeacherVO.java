package com.campus.entity.vo;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableLogic;
import com.campus.entity.Clazz;
import com.campus.entity.SysUser;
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

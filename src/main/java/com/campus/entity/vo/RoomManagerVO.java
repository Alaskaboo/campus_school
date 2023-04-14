package com.campus.entity.vo;

import com.campus.entity.System.SysUser;
import com.campus.entity.vo.Clazz.ClazzVO;
import lombok.Data;

import java.util.List;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-11-07 11:25
 **/
@Data
public class RoomManagerVO {

    private Long id;

    private String account;

    private String name;

    private String sex;

    private String identity;

    private String tel;

    private String bedroom;

    private String degree;

    private String avatar;
}

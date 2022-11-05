package com.campus.entity.vo;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableLogic;
import com.campus.entity.Clazz;
import com.campus.entity.Honor;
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

    private String sex;

    private String bedroom;

    private String email;

    private String tel;

    private String avatar;

    private List<Clazz> clazzList;

}

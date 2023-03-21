package com.campus.entity.System;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.campus.entity.BaseEntity;
import lombok.Data;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

/**
 * 菜单表
 *
 * @TableName sys_menu
 */
@TableName(value = "sys_menu")
@Data
public class SysMenu extends BaseEntity implements Serializable {

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
    /**
     * 菜单名
     */
    @TableField(value = "name")
    private String name;
    /**
     * 菜单图标
     */
    @TableField(value = "icon")
    private String icon;
    /**
     * 父菜单ID
     */
    @TableField(value = "parent_id")
    private Long parentId;
    /**
     * 显示顺序
     */
    @TableField(value = "order_num")
    private Integer orderNum;
    /**
     * 路由地址
     */
    @TableField(value = "path")
    private String path;
    /**
     * 组件路径
     */
    @TableField(value = "component")
    private String component;
    /**
     * 菜单类型（M目录 C菜单 F按钮）
     */
    @TableField(value = "menu_type")
    private String menuType;
    /**
     * 菜单状态（1显示 0隐藏）
     */
    @TableField(value = "visible")
    private String visible;
    /**
     * 菜单状态（1正常 0停用）
     */
    @TableField(value = "status")
    private String status;
    /**
     * 权限标识
     */
    @TableField(value = "perms")
    private String perms;
    /**
     *
     */
    @TableField(value = "create_by")
    private String createBy;
    /**
     *
     */
    @TableField(value = "update_by")
    private String updateBy;
    /**
     * 是否删除（0代表未删除，1代表已删除）
     */
    @TableField(value = "del_flag")
    private Integer delFlag;
    /**
     * 备注
     */
    @TableField(value = "remark")
    private String remark;
    @TableField(exist = false)
    private List<SysMenu> children = new ArrayList<>();
}
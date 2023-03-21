package com.campus.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.System.SysMenu;

import java.util.List;

/**
 * @author java1234
 * @description 针对表【sys_menu】的数据库操作Service
 * @createDate 2022-09-15 07:52:51
 */
public interface SysMenuService extends IService<SysMenu> {

    /**
     * 菜单树
     *
     * @param sysMenuList
     * @return
     */
    List<SysMenu> buildTreeMenu(List<SysMenu> sysMenuList);
}

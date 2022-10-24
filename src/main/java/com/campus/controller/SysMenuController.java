package com.campus.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.campus.common.constant.Constant;
import com.campus.entity.ResultBody;
import com.campus.entity.SysMenu;
import com.campus.service.SysMenuService;
import com.campus.service.SysRoleService;
import com.campus.service.SysUserService;
import com.campus.util.RedisUtil;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 系统菜单Controller控制器
 *
 * @author Alaskaboo
 * @since 2022-10-23 14:42:37
 */
@RestController
@RequestMapping("/sys/menu")
public class SysMenuController {

    @Autowired
    private SysMenuService sysMenuService;

    @Autowired
    private SysUserService sysUserService;

    @Autowired
    private SysRoleService sysRoleService;

    @Autowired
    private RedisUtil redisUtil;


    @RequestMapping("/list")
    @PreAuthorize("hasAuthority('system:menu:query')")
    public ResultBody list() {
        // 查询所有菜单信息
        List<SysMenu> menuList = sysMenuService.list(new QueryWrapper<SysMenu>().orderByAsc("order_num"));
        return ResultBody.ok().data("treeMenu", sysMenuService.buildTreeMenu(menuList));
    }

    /**
     * 根据id查询
     *
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    @PreAuthorize("hasAuthority('system:menu:query')")
    public ResultBody findById(@PathVariable(value = "id") Long id) {
        SysMenu sysMenu = sysMenuService.getById(id);
        Map<String, Object> map = new HashMap<>();
        map.put("sysMenu", sysMenu);
        return ResultBody.ok().data(map);
    }

    /**
     * 添加或者修改
     *
     * @param sysMenu
     * @return
     */
    @PostMapping("/save")
    @PreAuthorize("hasAuthority('system:menu:add')" + "||" + "hasAuthority('system:menu:edit')")
    public ResultBody save(@RequestBody @Valid SysMenu sysMenu) {
        if (sysMenu.getId() == null || sysMenu.getId() == -1) {
            sysMenu.setCreateTime(new Date());
            sysMenuService.save(sysMenu);
        } else {
            sysMenu.setUpdateTime(new Date());
            sysMenuService.updateById(sysMenu);
        }
        redisUtil.removeByPrex(Constant.AUTHORITY_KEY);
        return ResultBody.ok();
    }


    /**
     * 删除
     *
     * @param id
     * @return
     */
    @GetMapping("/delete/{id}")
    @PreAuthorize("hasAuthority('system:menu:delete')")
    public ResultBody delete(@PathVariable(value = "id") Long id) {
        int count = (int) sysMenuService.count(new QueryWrapper<SysMenu>().eq("parent_id", id));
        if (count > 0) {
            return ResultBody.error().data("请先删除子菜单！");
        }
        sysMenuService.removeById(id);
        redisUtil.removeByPrex(Constant.AUTHORITY_KEY);
        return ResultBody.ok();
    }
}

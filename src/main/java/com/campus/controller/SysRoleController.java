package com.campus.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.common.constant.Constant;
import com.campus.entity.ResultBody;
import com.campus.entity.SysRole;
import com.campus.entity.SysRoleMenu;
import com.campus.entity.SysUserRole;
import com.campus.service.SysRoleMenuService;
import com.campus.service.SysRoleService;
import com.campus.service.SysUserRoleService;
import com.campus.util.PageBean;
import com.campus.util.RedisUtil;
import com.campus.util.StringUtil;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.util.*;
import java.util.stream.Collectors;

/**
 * 系统角色Controller控制器
 *
 * @author Alaskaboo
 * @since 2022-10-23 14:42:37
 */
@RestController
@RequestMapping("/campus/role")
public class SysRoleController {

    @Autowired
    private SysRoleService sysRoleService;

    @Autowired
    private SysUserRoleService sysUserRoleService;

    @Autowired
    private SysRoleMenuService sysRoleMenuService;

    @Autowired
    private RedisUtil redisUtil;

    @GetMapping("/listAll")
    @PreAuthorize("hasAuthority('system:role:query')")
    public ResultBody listAll() {
        Map<String, Object> resultMap = new HashMap<>();
        List<SysRole> roleList = sysRoleService.list();
        resultMap.put("roleList", roleList);
        return ResultBody.ok().data(resultMap);
    }

    /**
     * 根据条件分页查询角色列表
     *
     * @param pageBean
     * @return
     */
    @PostMapping("/list")
    @PreAuthorize("hasAuthority('system:role:query')")
    public ResultBody list(@RequestBody PageBean pageBean) {
        System.out.println("pageBean:" + pageBean);
        String query = pageBean.getQuery().trim();
        Page<SysRole> pageResult = sysRoleService.page(new Page<>(pageBean.getPageNum(), pageBean.getPageSize()), new QueryWrapper<SysRole>().like(StringUtil.isNotEmpty(query), "name", query));
        List<SysRole> roleList = pageResult.getRecords();
        Map<String, Object> resultMap = new HashMap<>();
        resultMap.put("roleList", roleList);
        resultMap.put("total", pageResult.getTotal());
        return ResultBody.ok().data(resultMap);
    }

    /**
     * 添加或者修改
     *
     * @param sysRole
     * @return
     */
    @PostMapping("/save")
    @PreAuthorize("hasAuthority('system:role:add')" + "||" + "hasAuthority('system:role:edit')")
    public ResultBody save(@RequestBody @Valid SysRole sysRole) {
        if (sysRole.getId() == null || sysRole.getId() == -1) {
            sysRole.setCreateTime(new Date());
            sysRoleService.save(sysRole);
        } else {
            sysRole.setUpdateTime(new Date());
            sysRoleService.updateById(sysRole);
        }
        redisUtil.removeByPrex(Constant.AUTHORITY_KEY);
        return ResultBody.ok();
    }

    /**
     * 根据id查询
     *
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    @PreAuthorize("hasAuthority('system:role:query')")
    public ResultBody findById(@PathVariable(value = "id") Integer id) {
        SysRole sysRole = sysRoleService.getById(id);
        Map<String, Object> map = new HashMap<>();
        map.put("sysRole", sysRole);
        return ResultBody.ok().data(map);
    }

    /**
     * 删除
     *
     * @param ids
     * @return
     */
    @Transactional
    @PostMapping("/delete")
    @PreAuthorize("hasAuthority('system:role:delete')")
    public ResultBody delete(@RequestBody Long[] ids) {
        sysRoleService.removeByIds(Arrays.asList(ids));
        sysUserRoleService.remove(new QueryWrapper<SysUserRole>().in("role_id", ids));
        redisUtil.removeByPrex(Constant.AUTHORITY_KEY);
        return ResultBody.ok();
    }

    /**
     * 获取当前角色的权限菜单
     *
     * @param id
     * @return
     */
    @GetMapping("/menus/{id}")
    @PreAuthorize("hasAuthority('system:role:query')")
    public ResultBody menus(@PathVariable(value = "id") Integer id) {
        List<SysRoleMenu> roleMenuList = sysRoleMenuService.list(new QueryWrapper<SysRoleMenu>().eq("role_id", id));
        List<Long> menuIdList = roleMenuList.stream().map(SysRoleMenu::getMenuId).collect(Collectors.toList());
        return ResultBody.ok().data("menuIdList", menuIdList);
    }

    /**
     * 更新角色权限信息
     *
     * @param id
     * @param menuIds
     * @return
     */
    @Transactional
    @PostMapping("/updateMenus/{id}")
    @PreAuthorize("hasAuthority('system:role:edit')")
    public ResultBody updateMenus(@PathVariable(value = "id") Long id, @RequestBody Long[] menuIds) {
        List<SysRoleMenu> sysRoleMenuList = new ArrayList<>();
        Arrays.stream(menuIds).forEach(menuId -> {
            SysRoleMenu roleMenu = new SysRoleMenu();
            roleMenu.setMenuId(menuId);
            roleMenu.setRoleId(id);
            sysRoleMenuList.add(roleMenu);
        });
        sysRoleMenuService.remove(new QueryWrapper<SysRoleMenu>().eq("role_id", id));
        sysRoleMenuService.saveBatch(sysRoleMenuList);
        redisUtil.removeByPrex(Constant.AUTHORITY_KEY);
        return ResultBody.ok();
    }

}

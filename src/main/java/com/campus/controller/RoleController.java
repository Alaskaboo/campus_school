package com.campus.controller;


import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.common.config.CodeConfig;
import com.campus.common.utils.ResultBody;
import com.campus.entity.Clazz;
import com.campus.entity.Menu;
import com.campus.entity.Role;
import com.campus.entity.Student;
import com.campus.service.MenuService;
import com.campus.service.RoleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * <p>
 * 角色表 前端控制器
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
@RestController
@RequestMapping("/campus/role")
public class RoleController {

@Autowired
private RoleService roleService;
@Autowired
private MenuService menuService;
    /**
     * 添加或者修改
     *
     * @param Role
     * @return
     */
    @PostMapping
    public ResultBody save(@RequestBody Role Role) {
        if (Role.getId() == null || Role.getId() == -1) {
            roleService.save(Role);
        } else {
            roleService.updateById(Role);
        }
        return ResultBody.ok().message(CodeConfig.SUCCESS.message);
    }

    /**
     * 根据ID查询
     *
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    private ResultBody selectById(@PathVariable Long id) {
        Role roleInfo = roleService.getById(id);
        List<Menu> menuInfo = menuService.list(new QueryWrapper<Menu>().inSql("id", "select menu_id from sys_role_menu where role_id=" + roleInfo.getId()));
        roleInfo.setMenuList(menuInfo);
        if (roleInfo != null) {
            return ResultBody.ok().data("roleInfo", roleInfo);
        }
        return ResultBody.error(CodeConfig.ERROR_Information).describe(CodeConfig.ERROR_Information.message);
    }

    /**
     * 查询所有权限
     *
     * @param currentPage
     * @param pageSize
     * @param role
     * @return
     */
    @GetMapping("/{currentPage}/{pageSize}")
    private ResultBody selectStudentList(@PathVariable int currentPage, @PathVariable int pageSize, Role role ) {
        Page<Role> rolePage = new Page<>(currentPage, pageSize);
        //分页
        IPage<Role> roleInfo = roleService.selectRoleList(rolePage, role);
        List<Role> roleList = roleInfo.getRecords();
        for (Role role1 : roleList) {
            List<Menu> menuList = menuService.list(new QueryWrapper<Menu>().inSql("id", "select menu_id from sys_role_menu where role_id=" + role1.getId()));
            role1.setMenuList(menuList);
        }
        //如果当前页码值大于了总页码值，那么重新执行查询操作，使用最大页码值作为当前页码值
        if (roleInfo.getTotal() > 0) {
            return ResultBody.ok().data("roleInfo", roleInfo).message(CodeConfig.QUERY_SUCCESS.message);
        }
        return ResultBody.error().message(CodeConfig.QUERY_FAIL.message);
    }
}

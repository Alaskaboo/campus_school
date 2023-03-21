package com.campus.common.security;

import cn.hutool.json.JSONUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.campus.entity.ResultBody;
import com.campus.entity.System.SysMenu;
import com.campus.entity.System.SysRole;
import com.campus.entity.System.SysUser;
import com.campus.service.SysMenuService;
import com.campus.service.SysRoleService;
import com.campus.service.SysUserService;
import com.campus.util.JwtUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;

import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.*;
import java.util.stream.Collectors;

/**
 * 登录成功处理器
 *
 * @author Alaskaboo
 * @since 2022-10-23 14:42:37
 */
@Component
public class LoginSuccessHandler implements AuthenticationSuccessHandler {
    @Autowired
    private SysUserService sysUserService;
    @Autowired
    private SysRoleService sysRoleService;
    @Autowired
    private SysMenuService sysMenuService;

    @Override
    public void onAuthenticationSuccess(HttpServletRequest httpServletRequest, HttpServletResponse httpServletResponse, Authentication authentication) throws IOException, ServletException {
        httpServletResponse.setContentType("application/json;charset=UTF-8");
        ServletOutputStream outputStream = httpServletResponse.getOutputStream();

        // 获取用户名
        String username = authentication.getName();

        SysUser sysUser = new SysUser();
        // 更新最后登录日期
        sysUserService.update(new UpdateWrapper<SysUser>().set("login_time", new Date()).eq("account", sysUser.getAccount()));
        // 生成jwt token
        String token = JwtUtils.genJwtToken(username);

        SysUser currentUser = sysUserService.getByAccount(username);

        // 根据用户id获取所有的角色信息
        List<SysRole> roleList = sysRoleService.list(new QueryWrapper<SysRole>().inSql("id", "SELECT role_id FROM sys_user_role WHERE user_id=" + currentUser.getId()));

        // 设置角色
        currentUser.setRoles(roleList.stream().map(SysRole::getName).collect(Collectors.joining(",")));

        StringBuffer permsStr = new StringBuffer();

        // 遍历所有的角色，获取所有菜单权限 而且不重复
        Set<SysMenu> menuSet = new HashSet<>();
        for (SysRole sysRole : roleList) {
            List<SysMenu> sysMenuList = sysMenuService.list(new QueryWrapper<SysMenu>().inSql("id", "SELECT menu_id FROM sys_role_menu WHERE role_id=" + sysRole.getId()));
            for (SysMenu sysMenu : sysMenuList) {
                menuSet.add(sysMenu);
                permsStr.append(sysMenu.getPerms() + ",");
            }
        }
        String[] perms = StringUtils.tokenizeToStringArray(permsStr.toString(), ",");

        ArrayList<SysMenu> sysMenuList = new ArrayList<>(menuSet);

        //排序
        sysMenuList.sort(Comparator.comparingInt(SysMenu::getOrderNum));

        //菜单树
        List<SysMenu> menuList = sysMenuService.buildTreeMenu(sysMenuList);


        outputStream.write(JSONUtil.toJsonStr(ResultBody.ok().message("登录成功").data("authorization", token).data("currentUser", currentUser).data("menuList", menuList)).getBytes());
        outputStream.flush();
        outputStream.close();
    }
}

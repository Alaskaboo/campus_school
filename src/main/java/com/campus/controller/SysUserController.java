package com.campus.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.campus.common.constant.Constant;
import com.campus.config.CodeConfig;
import com.campus.entity.ResultBody;
import com.campus.entity.SysUser;
import com.campus.entity.SysUserRole;
import com.campus.service.SysRoleService;
import com.campus.service.SysUserRoleService;
import com.campus.service.SysUserService;
import com.campus.util.RedisUtil;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.security.Principal;
import java.util.*;

/**
 * @author Alaskaboo
 * @since 2022-10-23 14:42:37
 **/
@RestController
@RequestMapping("/campus/user")
public class SysUserController {
    @Autowired
    BCryptPasswordEncoder bCryptPasswordEncoder;
    @Autowired
    private SysUserService sysUserService;
    @Autowired
    private SysRoleService sysRoleService;
    @Autowired
    private SysUserRoleService sysUserRoleService;
    @Autowired
    private RedisUtil redisUtil;

    @Value("${avatarImagesFilePath}")
    private String avatarImagesFilePath;

    @GetMapping("/info")
    @PreAuthorize("hasAuthority('system:user:query')")
    public ResultBody userInfo(Principal principal) {
        Map<String, Object> resultMap = new HashMap<>();
        SysUser currentUser = sysUserService.getByAccount(principal.getName());
        resultMap.put("currentUser", currentUser);
        return ResultBody.ok().data(resultMap);
    }

    /**
     * 验证用户名
     *
     * @param sysUser
     * @return
     */
    @PostMapping("/checkUserName")
    @PreAuthorize("hasAuthority('system:user:query')")
    public ResultBody checkUserName(@RequestBody SysUser sysUser) {
        if (sysUserService.getByAccount(sysUser.getAccount()) == null) {
            return ResultBody.ok();
        } else {
            return ResultBody.error();
        }
    }


    /**
     * 添加或者修改
     *
     * @param user
     * @return
     */
    @PutMapping
    public ResultBody updateById(@RequestBody @Valid SysUser user) {
        if (user.getId() != null) {
            user.setUpdateBy(user.getAccount());
            user.setUpdateTime(new Date());
            user.setPassword(bCryptPasswordEncoder.encode(user.getPassword()));
            sysUserService.updateById(user);
            return ResultBody.ok().data("user", user).message(CodeConfig.UPDATE_SUCCESS.message);
        }
        return ResultBody.error();
    }

    /**
     * 修改密码
     *
     * @param sysUser
     * @return
     */
    @PostMapping("/updateUserPwd")
    @PreAuthorize("hasAuthority('system:user:edit')")
    public ResultBody updateUserPwd(@RequestBody SysUser sysUser) {
        SysUser currentUser = sysUserService.getById(sysUser.getId());
        currentUser.setPassword(bCryptPasswordEncoder.encode(sysUser.getNewPassword()));
        sysUserService.updateById(currentUser);
        return ResultBody.ok();
    }

    /**
     * 更新status状态
     *
     * @param id
     * @param status
     * @return
     */
    @PutMapping("/updateStatus/{id}/status/{status}")
    public ResultBody updateStatus(@PathVariable(value = "id") Integer id, @PathVariable(value = "status") String status) {
        SysUser user = sysUserService.getById(id);
        user.setStatus(status);
        sysUserService.saveOrUpdate(user);
        return ResultBody.ok().message(CodeConfig.SUCCESS.message);
    }

    /**
     * 根据id查询
     *
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    @PreAuthorize("hasAuthority('system:user:query')")
    public ResultBody findById(@PathVariable(value = "id") Integer id) {
        SysUser sysUser = sysUserService.getById(id);
        Map<String, Object> map = new HashMap<>();
        map.put("sysUser", sysUser);
        return ResultBody.ok().data(map);
    }

    /**
     * 重置密码
     *
     * @param id
     * @return
     */
    @PutMapping("/resetPassword/{id}")
    public ResultBody resetPassword(@PathVariable(value = "id") Integer id) {
        SysUser user = sysUserService.getById(id);
        user.setPassword(bCryptPasswordEncoder.encode(Constant.DEFAULT_PASSWORD));
        user.setUpdateTime(new Date());
        sysUserService.updateById(user);
        return ResultBody.ok().message(CodeConfig.UPDATE_SUCCESS.message);
    }


    /**
     * 用户角色授权
     *
     * @param userId
     * @param roleIds
     * @return
     */
    @Transactional
    @PostMapping("/grantRole/{userId}")
    @PreAuthorize("hasAuthority('system:user:role')")
    public ResultBody grantRole(@PathVariable("userId") Long userId, @RequestBody Long[] roleIds) {
        List<SysUserRole> userRoleList = new ArrayList<>();
        Arrays.stream(roleIds).forEach(r -> {
            SysUserRole sysUserRole = new SysUserRole();
            sysUserRole.setRoleId(r);
            sysUserRole.setUserId(userId);
            userRoleList.add(sysUserRole);
        });
        sysUserRoleService.remove(new QueryWrapper<SysUserRole>().eq("user_id", userId));
        sysUserRoleService.saveBatch(userRoleList);
        redisUtil.removeByPrex(Constant.AUTHORITY_KEY);
        return ResultBody.ok();
    }
}

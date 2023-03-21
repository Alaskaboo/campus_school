package com.campus.controller;

import com.campus.entity.ResultBody;
import com.campus.entity.System.SysUser;
import com.campus.service.SysUserService;
import com.campus.util.StringUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 测试
 *
 * @author Alaskaboo
 * @since 2022-10-23 14:42:37
 */
@RestController
@RequestMapping("/test")
public class TestController {

    @Autowired
    private SysUserService sysUserService;

    @RequestMapping("/user/list")
    // @PreAuthorize("hasRole('ROLE_admin2')")
    @PreAuthorize("hasAuthority('system:user2:list')")
    public ResultBody userList(@RequestHeader(required = false) String token) {
        if (StringUtil.isNotEmpty(token)) {
            Map<String, Object> resutlMap = new HashMap<>();
            List<SysUser> userList = sysUserService.list();
            resutlMap.put("userList", userList);
            return ResultBody.ok().data(resutlMap);
        } else {
            return ResultBody.error().code(401).message("没有权限访问");
        }

    }
    //
    //    @RequestMapping("/login")
    //    public ResultBody login(){
    //        String token = JwtUtils.genJwtToken("java1234");
    //        return ResultBody.ok().data("token",token);
    //    }
}

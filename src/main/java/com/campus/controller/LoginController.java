package com.campus.controller;

import com.campus.entity.User;
import com.campus.service.service.LoginService;
import com.campus.service.service.UserService;
import com.campus.common.utils.ResultBody;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-10-03 16:45
 **/
@RestController
@Slf4j
@RequestMapping("/campus")
public class LoginController {

    @Autowired
    private LoginService loginService;
    @Autowired
    private UserService userService;

    @PostMapping("/login")
    public ResultBody login(@RequestBody User user) {
        //登录
        return loginService.login(user);
    }

    @PostMapping("/logout")
    public ResultBody logout() {
        return loginService.logout();
    }

    /**
     * 注册接口
     *
     * @param user
     * @return
     */
    @PostMapping("/register")
    public ResultBody register(@RequestBody User user) {
        return loginService.register(user);
    }
}

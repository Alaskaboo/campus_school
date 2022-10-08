package com.campus.controller;

import com.campus.config.CodeConfig;
import com.campus.entity.User;
import com.campus.service.LoginService;
import com.campus.utils.ResultBody;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-10-03 16:45
 **/
@RestController
@Slf4j
public class LoginController {

    @Autowired
    private LoginService loginService;

    @PostMapping("/user/login")
    public ResultBody login(@RequestBody User user) {
        //登录
        return loginService.login(user);
    }

    @PostMapping("/user/logout")
    public ResultBody logout() {
        return loginService.logout();
    }

}

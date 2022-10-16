package com.campus.controller;


import com.campus.entity.User;
import com.campus.service.service.UserService;
import com.campus.common.utils.ResultBody;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

/**
 * <p>
 * 用户表 前端控制器
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
@RestController
@RequestMapping("/campus/user")
public class UserController {
    @Autowired
    private UserService userService;

    @Autowired
    private PasswordEncoder bCryptPasswordEncoder;

    /**
     * 删除用户
     *
     * @param user
     * @return
     */
    @DeleteMapping
    private ResultBody deleteUser(@RequestBody User user) {

        return ResultBody.ok().data("新增用户成功");
    }

}

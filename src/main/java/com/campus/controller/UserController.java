package com.campus.controller;


import com.campus.common.config.CodeConfig;
import com.campus.common.config.Constant;
import com.campus.entity.User;
import com.campus.service.service.UserService;
import com.campus.common.utils.ResultBody;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import javax.validation.Configuration;
import javax.validation.Valid;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.stream.Collectors;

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
     * 添加或者修改
     * @param user
     * @return
     */
    @PutMapping
    public ResultBody updateById(@RequestBody @Valid User user){
        if (user.getId() != null){
            user.setUpdateBy(user.getId());
            user.setPassword(bCryptPasswordEncoder.encode(user.getPassword()));
            userService.updateById(user);
            return ResultBody.ok().data("user",user).message(CodeConfig.UPDATE_SUCCESS.message);
        }
        return ResultBody.error();
    }

    /**
     * 重置密码
     * @param id
     * @return
     */
    @PutMapping("/resetPassword/{id}")
    public ResultBody resetPassword(@PathVariable(value = "id")Integer id){
        User user = userService.getById(id);
        user.setPassword(bCryptPasswordEncoder.encode(Constant.DEFAULT_PASSWORD));
        user.setUpdateTime(new Date());
        userService.updateById(user);
        return ResultBody.ok().message(CodeConfig.UPDATE_SUCCESS.message);
    }
}

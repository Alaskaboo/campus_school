package com.campus.controller;


import com.campus.common.config.CodeConfig;
import com.campus.common.config.Constant;
import com.campus.common.utils.ResultBody;
import com.campus.entity.User;
import com.campus.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import javax.validation.Valid;
import java.util.Date;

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
            user.setUpdateBy(user.getAccount());
            user.setUpdateTime(new Date());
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

    /**
     * 更新status状态
     * @param id
     * @param status
     * @return
     */
    @PutMapping("/updateStatus/{id}/status/{status}")
    public ResultBody updateStatus(@PathVariable(value = "id")Integer id,@PathVariable(value = "status")String status){
        User user = userService.getById(id);
        user.setStatus(status);
        userService.saveOrUpdate(user);
        return ResultBody.ok().message(CodeConfig.SUCCESS.message);
    }
}

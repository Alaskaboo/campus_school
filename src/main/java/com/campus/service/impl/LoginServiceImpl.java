package com.campus.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.campus.common.utils.JwtUtil;
import com.campus.common.utils.RedisCache;
import com.campus.common.utils.ResultBody;
import com.campus.entity.LoginUser;
import com.campus.entity.User;
import com.campus.mapper.UserMapper;
import com.campus.service.LoginService;
import com.campus.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.HashMap;
import java.util.Objects;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-10-03 16:59
 **/
@Service
public class LoginServiceImpl implements LoginService {


    @Autowired
    private AuthenticationManager authenticationManager;

    @Autowired
    private RedisCache redisCache;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private UserService userService;
    @Autowired
    private UserMapper userMapper;

    @Override
    public ResultBody login(User user) {
        //Authentication authentication 进行用户认证
        UsernamePasswordAuthenticationToken authenticationToken = new UsernamePasswordAuthenticationToken(user.getAccount(), user.getPassword());
        Authentication authenticate = authenticationManager.authenticate(authenticationToken);

        //如果认证没通过，给出对应的提示
        if (Objects.isNull(authenticate)) {
            return ResultBody.error().message("用户名或密码错误");
        }
        //如果认证通过，使用userid生成一个jwt，jwt存入ResultBody进行返回
        LoginUser loginUser = (LoginUser) authenticate.getPrincipal();
        String userid = loginUser.getUser().getId().toString();
        String jwt = JwtUtil.createJWT(userid);

        //将完整信息存入redis userid作为key
        redisCache.setCacheObject("login:" + userid, loginUser);
        userService.update(new UpdateWrapper<User>().set("login_time",new Date()).eq("account",user.getAccount()));

        HashMap<String, String> map = new HashMap<>();
        map.put("token", jwt);
        return ResultBody.ok().data(map).message("登陆成功");
    }

    @Override
    public ResultBody logout() {
        //获取SecurityContextHolder中的用户ID
        UsernamePasswordAuthenticationToken authentication = (UsernamePasswordAuthenticationToken) SecurityContextHolder.getContext().getAuthentication();
        LoginUser loginUser = (LoginUser) authentication.getPrincipal();
        String s = loginUser.getUser().getId().toString();
        String redisKey = "login:" + s;


        //删除redis中的用户信息
        redisCache.deleteObject(redisKey);
        return ResultBody.ok().message("退出成功");
    }

    @Override
    public ResultBody register(User user) {
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();

        String password = user.getPassword();
        String encode = passwordEncoder.encode(password);
        user.setPassword(encode);
        user.setCreateTime(new Date());
        user.setCreateBy(user.getCreateBy());
        user.setUpdateBy(user.getAccount());
        try {
            queryWrapper.eq("account", user.getAccount());
            if (userMapper.selectCount(queryWrapper) > 0) {
                return ResultBody.error().message("注册失败，该账户已经被注册").describe("注册失败，该账户已经被注册！");
            }
            userMapper.insert(user);
        } catch (Exception e) {
            return ResultBody.error().message("注册失败").describe("注册失败，请检查后重试！");
        }
        return ResultBody.ok().data("user",user).message("注册成功").describe("注册成功！");
    }
}
package com.campus.service.impl;

import com.campus.entity.LoginUser;
import com.campus.entity.User;
import com.campus.service.LoginService;
import com.campus.utils.JwtUtil;
import com.campus.utils.RedisCache;
import com.campus.utils.ResultBody;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;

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

    @Override
    public ResultBody login(User user) {
        //AuthenticationManager authenticate进行用户态认证
        UsernamePasswordAuthenticationToken authenticationToken = new UsernamePasswordAuthenticationToken(user.getUserName(), user.getPassword());
        Authentication authenticate = authenticationManager.authenticate(authenticationToken);

        //如果没认证
        if (Objects.isNull(authenticate)) {
            throw new RuntimeException("登录失败");
        }
        //如果通过 使用userId生成一个jwt，且jwt存入ResponseResult返回
        LoginUser loginUser = (LoginUser) authenticate.getPrincipal();
        String userId = loginUser.getUser().getId().toString();
        String jwt = JwtUtil.createJWT(userId);

        //把完整的用户信息存入redis
        redisCache.setCacheObject("login:" + userId, loginUser);
        HashMap<String, Object> map = new HashMap<>();
        map.put("token", jwt);



        return  ResultBody.ok().data(map).message("登录成功").describe("登录成功");
    }

    @Override
    public ResultBody logout() {
        //获取SecurityContextHolder的用户Id
        UsernamePasswordAuthenticationToken authentication = (UsernamePasswordAuthenticationToken) SecurityContextHolder.getContext().getAuthentication();
        LoginUser loginUser = (LoginUser) authentication.getPrincipal();
        Long userId = loginUser.getUser().getId();
        //删除缓存
        redisCache.deleteObject("login:" + userId);

        return  ResultBody.ok().message("注销成功");
    }
}

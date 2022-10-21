package com.campus.service;


import com.campus.common.utils.ResultBody;
import com.campus.entity.User;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-10-03 16:58
 **/
public interface LoginService {
    /**
     * 登录
     *
     * @param user
     * @return
     */
    ResultBody login(User user);

    /**
     * 退出
     *
     * @return
     */
    ResultBody logout();

    /**
     * 注册
     *
     * @param user
     * @return
     */
    ResultBody register(User user);
}

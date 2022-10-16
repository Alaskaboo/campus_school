package com.campus.service.service;


import com.campus.entity.User;
import com.campus.common.utils.ResultBody;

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

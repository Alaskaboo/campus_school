package com.campus.common.exception;


import org.springframework.security.core.AuthenticationException;

/**
 * 自定义验证码异常
 *
 * @author Alaskaboo
 * @since 2022-10-23 14:42:37
 */
public class CaptchaException extends AuthenticationException {

    public CaptchaException(String msg) {
        super(msg);
    }
}

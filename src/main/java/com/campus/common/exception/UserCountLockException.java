package com.campus.common.exception;

import org.springframework.security.core.AuthenticationException;

/**
 * @author Alaskaboo
 * @create 2022-10-23 14:42:37
 */
public class UserCountLockException extends AuthenticationException {

    public UserCountLockException(String msg, Throwable t) {
        super(msg, t);
    }

    public UserCountLockException(String msg) {
        super(msg);
    }
}

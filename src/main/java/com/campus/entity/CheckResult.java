package com.campus.entity;

import io.jsonwebtoken.Claims;
import lombok.Data;

/**
 * jwt验证信息
 *
 * @author Alaskaboo
 * @since 2022-10-23 14:42:37
 */
@Data
public class CheckResult {

    private int errCode;

    private boolean success;

    private Claims claims;
}

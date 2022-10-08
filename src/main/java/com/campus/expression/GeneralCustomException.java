package com.campus.expression;

import com.campus.config.CodeConfig;
import com.campus.entity.LoginUser;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;

import java.util.List;

/**
 * @author Alaskaboo
 */

@Getter
@Setter
@NoArgsConstructor
public class GeneralCustomException extends RuntimeException {
    protected Integer code;
    protected String info;

    public GeneralCustomException(CodeConfig codeConfig) {
        this.code = codeConfig.code;
        this.info = codeConfig.message;
    }
}
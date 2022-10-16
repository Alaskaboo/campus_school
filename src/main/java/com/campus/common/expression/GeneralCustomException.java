package com.campus.common.expression;

import com.campus.common.config.CodeConfig;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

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
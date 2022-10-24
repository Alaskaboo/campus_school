package com.campus.common.security;

import cn.hutool.json.JSONUtil;
import com.campus.entity.ResultBody;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.web.access.AccessDeniedHandler;
import org.springframework.stereotype.Component;

import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * jwt访问拒绝处理
 *
 * @author Alaskaboo
 * @since 2022-10-23 14:42:37
 */
@Component
public class JwtAccessDeniedHandler implements AccessDeniedHandler {

    @Override
    public void handle(HttpServletRequest httpServletRequest, HttpServletResponse httpServletResponse, AccessDeniedException e) throws IOException, ServletException {
        httpServletResponse.setContentType("application/json;charset=UTF-8");
        ServletOutputStream outputStream = httpServletResponse.getOutputStream();
        outputStream.write(JSONUtil.toJsonStr(ResultBody.error().code(HttpServletResponse.SC_FORBIDDEN).message("权限不足，无法访问！")).getBytes("UTF-8"));

        outputStream.flush();
        outputStream.close();
    }
}

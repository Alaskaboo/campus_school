package com.campus.common.utils;


import com.campus.common.config.CodeConfig;
import com.campus.common.expression.GeneralCustomException;
import jakarta.validation.ConstraintViolation;
import jakarta.validation.ConstraintViolationException;
import org.springframework.http.converter.HttpMessageConversionException;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.util.CollectionUtils;
import org.springframework.validation.BindException;
import org.springframework.validation.BindingResult;
import org.springframework.validation.ObjectError;
import org.springframework.web.HttpRequestMethodNotSupportedException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.MissingServletRequestParameterException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.util.*;


/**
 * springmvc的异常处理器
 *
 * @author Alaskaboo
 */
@RestControllerAdvice
public class ProjectExceptionAdvice {

    private Map<String, Object> result(Integer code, String message) {
        return result(code, message, null);
    }

    private Map<String, Object> result(Integer code, String message, Object data) {
        Map<String, Object> result = new HashMap<>();
        result.put("success", false);
        result.put("code", code);
        result.put("message", message);
        result.put("data", data);
        return result;
    }

    /**
     * 通用异常处理
     *
     * @param e
     * @return
     */
    @ExceptionHandler(Exception.class)
    @ResponseBody
    public Map<String, Object> error(Exception e) {
        e.printStackTrace();
        return result(CodeConfig.SERVER_BUSY.code, CodeConfig.SERVER_BUSY.message);
    }

    /**
     * 自定义异常处理
     *
     * @param e
     * @return
     */
    @ExceptionHandler(GeneralCustomException.class)
    @ResponseBody
    public Map<String, Object> error(GeneralCustomException e) {
        e.printStackTrace();
        return result(e.getCode(), e.getInfo());
    }

    // url提交，参数错误处理
    @ExceptionHandler(ConstraintViolationException.class)
    @ResponseBody
    public Map<String, Object> resolveConstraintViolationException(ConstraintViolationException ex) {
        List<String> errorList = new ArrayList<>();
        Set<ConstraintViolation<?>> constraintViolations = ex.getConstraintViolations();
        if (!CollectionUtils.isEmpty(constraintViolations)) {
            Iterator<ConstraintViolation<?>> iterator = constraintViolations.iterator();
            while (iterator.hasNext()) {
                ConstraintViolation<?> next = iterator.next();
                String message = next.getMessage();
                errorList.add(message);
            }
        }
        return result(CodeConfig.PARAM_ERROR.code, CodeConfig.PARAM_ERROR.message, errorList);
    }

    /**
     * 解决实体类参数校验错误
     *
     * @param e 错误
     * @return err
     */
    @ExceptionHandler(BindException.class)
    @ResponseBody
    public Map<String, Object> resolveBindException(BindException e) {
        List<String> errorList = new ArrayList<>();
        BindingResult result = e.getBindingResult();
        if (result.hasErrors()) {
            for (ObjectError allError : result.getAllErrors()) {
                errorList.add(allError.getDefaultMessage());
            }
        }
        return result(CodeConfig.PARAM_ERROR.code, CodeConfig.PARAM_ERROR.message, errorList);
    }

    /** json对象提交参数错误处理
     *
     * @param ex
     * @return
     */
    @ExceptionHandler(MethodArgumentNotValidException.class)
    @ResponseBody
    public Map<String, Object> resolveMethodArgumentNotValidException(MethodArgumentNotValidException ex) {
        List<String> errorList = new ArrayList<>();
        BindingResult result = ex.getBindingResult();
        if (result.hasErrors()) {
            for (ObjectError allError : result.getAllErrors()) {
                String defaultMessage = allError.getDefaultMessage();
                errorList.add(defaultMessage);
            }
        }
        return result(CodeConfig.PARAM_ERROR.code, CodeConfig.PARAM_ERROR.message, errorList);
    }

    @ExceptionHandler(HttpRequestMethodNotSupportedException.class)
    @ResponseBody
    public ResultBody resolveHttpRequestMethodNotSupportedException(HttpRequestMethodNotSupportedException e) {
        return ResultBody.error(CodeConfig.ERROR_REQUEST_TYPE);
    }

    /** 提交参数为空
     *
     * @param ex
     * @return
     */
    @ExceptionHandler(HttpMessageConversionException.class)
    @ResponseBody
    public Map<String, Object> httpMessageNotReadableException(HttpMessageConversionException ex) {
        String exMessage = ex.getMessage();
        return result(CodeConfig.PARAM_ERROR.code, CodeConfig.PARAM_ERROR.message, exMessage.substring(0, exMessage.indexOf(":")));
    }

    /**没有参数
     *
     * @param ex
     * @return
     */
    @ExceptionHandler(MissingServletRequestParameterException.class)
    @ResponseBody
    public Map<String, Object> missingServletRequestParameterExceptionHandler(MissingServletRequestParameterException ex) {
        String exMessage = ex.getMessage();
        return result(CodeConfig.PARAM_ERROR.code, CodeConfig.PARAM_ERROR.message, exMessage);
    }

    @ExceptionHandler(BadCredentialsException.class)
    @ResponseBody
    public Map<String, Object> BadCredentialsException(BadCredentialsException ex) {
        String exMessage = ex.getMessage();
        return result(CodeConfig.ERROR_PASSWORD.code, CodeConfig.ERROR_PASSWORD.message, exMessage);
    }


}

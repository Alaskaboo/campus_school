package com.campus.common.utils;


import cn.hutool.core.bean.BeanUtil;
import com.campus.common.config.CodeConfig;
import lombok.Data;

import java.util.HashMap;
import java.util.Map;

@Data
public class ResultBody {

    // 是否成功
    private Boolean success;

    // 返回码
    private Integer code;

    // 返回信息
    private String message;


    private String describe;
    // 返回数据
    private Map<String, Object> data = new HashMap<String, Object>();

    // 附带说明
    private Map<String, String> expound = new HashMap<String, String>();

    private ResultBody() {
    }

    public ResultBody(Integer code, String message) {
        this.code = code;
        this.message = message;
    }

    public ResultBody(int code, String 登录成功, HashMap<String, Object> data) {
        this.code = code;
        this.message = message;
        this.data = data;
    }

    /**
     * 请求成功
     *
     * @return ResultBody
     */
    public static ResultBody ok() {
        ResultBody r = new ResultBody();
        r.setSuccess(true);
        r.setCode(CodeConfig.SUCCESS.code);
        r.setMessage(CodeConfig.SUCCESS.message);
        return r;
    }

    /**
     * 请求失败
     *
     * @return ResultBody
     */
    public static ResultBody error() {
        ResultBody r = new ResultBody();
        r.setSuccess(false);
        r.setCode(CodeConfig.ERROR.code);
        r.setMessage(CodeConfig.ERROR.message);
        return r;
    }

    /**
     * 请求失败
     *
     * @return ResultBody
     */
    public static ResultBody error(CodeConfig code) {
        ResultBody r = new ResultBody();
        r.setSuccess(false);
        r.setCode(code.code);
        r.setMessage(code.message);
        return r;
    }

    /**
     * 设置返回信息
     *
     * @param message
     * @return
     */
    public ResultBody message(String message) {
        this.setMessage(message);
        return this;
    }

    /**
     * 设置返回code
     *
     * @param code
     * @return
     */
    public ResultBody code(Integer code) {
        this.setCode(code);
        return this;
    }

    /**
     * 设置返回数据
     *
     * @param key   key
     * @param value 内容
     * @return
     */
    public ResultBody data(String key, Object value) {
        this.data.put(key, value);
        return this;
    }

    /**
     * 设置返回数据
     *
     * @param map
     * @return
     */
    public ResultBody data(Map<String, Object> map) {
        this.data.putAll(map);
        return this;
    }

    /**
     * 设置返回数据
     * <br/> 基本引用类型、列表类型都不能使用该方法 <br/> 对map集合、对象兼容 <br/> <strong>使用时考虑清楚</strong>
     *
     * @param data
     * @return
     */
    @Deprecated
    public ResultBody data(Object data) {
        BeanUtil.copyProperties(data, this.data);
        return this;
    }

    /**
     * 追加说明信息
     *
     * @param field 追加信息字段名
     * @param info  追加信息内容
     * @return
     */
    public ResultBody info(String field, String info) {
        this.expound.put(field, info);
        return this;
    }

    /**
     * 追加说明信息
     *
     * @param expound 追加信息
     * @return
     */
    public ResultBody info(Map<String, String> expound) {
        this.setExpound(expound);
        return this;
    }

    public ResultBody describe(String describe) {
        this.setDescribe(describe);
        return this;
    }
}

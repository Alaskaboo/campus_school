package com.campus.util;


import cn.hutool.http.HttpUtil;
import cn.hutool.json.JSONObject;
import cn.hutool.json.JSONUtil;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Component
public class SendMsg {

    @Value("${wx.appId}")
    private String appId;

    @Value("${wx.secret}")
    private String secret;

    private  String openid;

    @Value("${wx.templateId}")
    private String templateId;

    private Map<String,String> convertion;

    public  void sendMsg(List<String> ids,String path){
        for(String id:ids){
            this.openid=id;
            //1:获取token（接口调用凭证）
            String token = queryToken();
            //2:发送订阅消息
            sendForEducation(token,);
        }
    }

    // 1: 获取 access_token  (2h过期)
    public String queryToken(){

        String tokenUrl="https://api.weixin.qq.com/cgi-bin/token?grant_type=client_credential";
        tokenUrl = tokenUrl + "&appid=" + appId + "&secret=" + secret;
        String result = HttpUtil.get(tokenUrl);
        JSONObject jsonObject = JSONUtil.parseObj(result);
        String token = jsonObject.get("access_token").toString();
        return token;
    }
    //教育通知今日事宜
    public  void sendForEducation(String token, Map<String,String> notices, String pageName){
        String msgUrl="https://api.weixin.qq.com/cgi-bin/message/template/send?access_token=";
        msgUrl = msgUrl + "?access_token=" + token;
        // 设置模板参数
        HashMap<String, Object> paramMap = new HashMap<>();
        paramMap.put("touser", openid);                 // 接收方
        paramMap.put("template_id", templateId);        // 模板id
        paramMap.put("page",pageName);         // 消息中要跳转的页面 todo
        // 设置data 模板内容
        HashMap<String, Object> data = new HashMap<>();
//        data.put("thing6", formatParam(thing6));
//        data.put("time5", formatParam(time5));
//        data.put("thing8", formatParam(thing8));
//        data.put("thing7", formatParam(thing7));
        for(String key: notices.keySet()){
            data.put(key,formatParam(notices.get(key)));
        }
        paramMap.put("data", data);
        // 转json字符串
        String jsonObject = JSONUtil.toJsonStr(paramMap);
        String result= HttpUtil.post(msgUrl, jsonObject);
        System.out.println(result);
    }

    public HashMap<String, Object> formatParam(String value){
        HashMap<String, Object> data = new HashMap<>();
        data.put("value", value);
        return data;
    }

    private Map<String,String> conversion(Map<String,String> map){

    }
}


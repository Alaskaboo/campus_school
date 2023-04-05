package com.campus.service;

import com.campus.entity.AccountMapOpenid;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.ResultBody;

import java.util.Map;

/**
* @author Administrator
* @description 针对表【account_map_openid】的数据库操作Service
* @createDate 2023-04-05 13:36:30
*/
public interface AccountMapOpenidService extends IService<AccountMapOpenid> {

    ResultBody add(String account, String openid);
    ResultBody sendToPerson(String account, Map<String,String> infos, String path);
    ResultBody sendFromCommittee(String account,Map<String,String> infos,String path);
    ResultBody sendFromInstructor(String account,Map<String,String> infos,String path);
    ResultBody sendFromDormAdmin(String account,Map<String,String> infos,String path);
}

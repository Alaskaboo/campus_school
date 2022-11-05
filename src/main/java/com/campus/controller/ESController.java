package com.campus.controller;

import com.alibaba.fastjson.JSON;
import com.campus.entity.Account;
import com.campus.util.ElasticSearchUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.elasticsearch.core.SearchHits;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Arrays;
import java.util.List;
import java.util.Random;

@RestController
public class ESController {

    @Autowired
    private ElasticSearchUtils electricSearchUtils;
//
    @RequestMapping("/api/save")
    public String save(String  id,List<String> labels){
        Account build = Account.builder()
                .accountId(id)
                .label(labels)
                .build();
        electricSearchUtils.save(build);
        return "success";
    }

    @RequestMapping("/api/init")
    public String init(){
        Random random = new Random();
        for(int i=33;i<=57;i++){
            electricSearchUtils.delete("20202120"+i);
            electricSearchUtils.save(Account.builder().accountId("20202120"+i).label(Arrays.asList(random.nextInt(10000)+"", random.nextInt(10000)+"")).build());
        }
        return "init success";
    }

    @RequestMapping("/api/delete/{id}")
    public String delete(@PathVariable String id){
        electricSearchUtils.delete(id);
        return "Account:"+id+"删除成功";
    }

    @RequestMapping("/api/match")
    public String match(@RequestBody List<String> labels){
        SearchHits<Account> match = electricSearchUtils.match(Account.builder().label(labels).accountId("2020212037").build());
        return JSON.toJSONString(match);
    }
}

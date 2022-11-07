package com.campus.controller;

import com.alibaba.fastjson.JSON;
import com.campus.config.CodeConfig;
import com.campus.entity.Account;
import com.campus.entity.ResultBody;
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

/**
 * @author Alaskaboo
 */
@RestController
@RequestMapping("/api")
public class ESController {

    @Autowired
    private ElasticSearchUtils electricSearchUtils;
//
    @RequestMapping("/save")
    public ResultBody save(String  id,List<String> labels){
        Account build = Account.builder()
                .accountId(id)
                .label(labels)
                .build();
        electricSearchUtils.save(build);
        return ResultBody.ok();
    }

    @RequestMapping("/init")
    public ResultBody init(){
        Random random = new Random();
        for(int i=33;i<=57;i++){
            electricSearchUtils.delete("20202120"+i);
            electricSearchUtils.save(Account.builder().accountId("20202120"+i).label(Arrays.asList(random.nextInt(10000)+"", random.nextInt(10000)+"")).build());
        }
        return ResultBody.ok();
    }

    @RequestMapping("/delete/{id}")
    public ResultBody delete(@PathVariable String id){
        electricSearchUtils.delete(id);
        return ResultBody.ok().data("id",id).message(CodeConfig.DELETE_SUCCESS.message);
    }

    @RequestMapping("/match")
    public ResultBody match(@RequestBody List<String> labels){
        SearchHits<Account> match = electricSearchUtils.match(Account.builder().label(labels).accountId("2020212037").build());
        JSON.toJSONString(match);
        return ResultBody.ok().data("match",match);
    }
}

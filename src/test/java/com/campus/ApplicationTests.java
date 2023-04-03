package com.campus;




import com.campus.util.SendMsg;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@SpringBootTest
class ApplicationTests {


    @Autowired
    private SendMsg sendMsg;

    @Test
    public void test(){
        List<String> ids = new ArrayList<>();
        ids.add("oyQkF6UXm4PtTrLzDEPKPGq3KaO0");//cai
        ids.add("oyQkF6SV0BiFsvD8zzEN5obwXX6Y");//cai
        ids.add("oyQkF6TNvEoWG1tYGxSk5IxkNmIQ");//cai
        ids.add("oyQkF6SKozK0ZE48Fzh_J_WX2uzU");//cai


        Map<String,String> info = new HashMap<>();
        info.put("thing6","1");
        info.put("time5","2");
        info.put("thing8","3");
        info.put("thing7","4");
//                - oyQkF6UXm4PtTrLzDEPKPGq3KaO0 #蔡
//                - oyQkF6SV0BiFsvD8zzEN5obwXX6Y #鲁
//                - oyQkF6TNvEoWG1tYGxSk5IxkNmIQ #li
//                - oyQkF6SKozK0ZE48Fzh_J_WX2uzU #lei
//        sendMsg.sendMsg(ids);
        sendMsg.sendMsg(ids,info,"11111");
    }
}

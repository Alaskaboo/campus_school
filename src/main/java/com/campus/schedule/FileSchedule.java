package com.campus.schedule;

import com.campus.mapper.FileMapper;
import io.jsonwebtoken.lang.Collections;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import javax.annotation.Resource;
import java.io.File;
import java.util.*;
import java.util.stream.Collectors;

@Component
public class FileSchedule {

    @Resource
    private FileMapper fileMapper;

    private final String prefixPath = "http://qny.alaskaboo.cn/";
    private final String fileStorePath="/usr/local/xxxxxxxxx";
    @Scheduled(cron = "0 0 2 * * *")
    public void clearingFile(){
        //七牛云中所有文件,注意忽略前缀
        List<String > filesInQny = new ArrayList<>();
        //数据库中所有文件
        Set<String> setInDb = fileMapper.selectList(null)
                .stream()
                .map((file) ->
                        file.getPath().substring(prefixPath.length()))
                .collect(Collectors.toSet());
        Set<String> toDeleteFile = new HashSet<>(filesInQny);
        toDeleteFile.removeAll(setInDb);
        for(String toDelete : toDeleteFile){
            new File(fileStorePath+toDelete).delete();
        }
    }
}

package com.campus.schedule;
import com.campus.entity.ResultBody;
import com.campus.mapper.FileMapper;
import com.campus.mapper.FileUploadMapper;
import com.qiniu.common.QiniuException;
import com.qiniu.http.Response;
import com.qiniu.storage.BucketManager;
import com.qiniu.storage.Configuration;
import com.qiniu.storage.Region;
import com.qiniu.storage.model.FileInfo;
import com.qiniu.util.Auth;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import java.util.*;
import java.util.stream.Collectors;

@Component
@Slf4j
public class FileSchedule {

    @Resource
    private FileMapper fileMapper;
    @Resource
    private FileUploadMapper fileUploadMapper;


    @Value("${qiniu.accessKey}")
    private String accessKey;
    @Value("${qiniu.secretKey}")
    private String secretKey;
    @Value("${qiniu.bucket}")
    private String bucket;
    @Value("${qiniu.prefix}")
    private String prefix;

    @Scheduled(cron = "0 0 2 * * *")
    public void clearingFile(){
        Configuration cfg = new Configuration(Region.huadong());
        Auth auth = Auth.create(accessKey,secretKey);
        BucketManager bucketManager = new BucketManager(auth, cfg);
        int limit = 1000;
        String delimiter = "";
        BucketManager.FileListIterator fileListIterator = bucketManager.createFileListIterator(bucket,"",limit,delimiter);
        Set<String> toDeleteFile = new HashSet<>();
        Set<String> filesInDb = fileMapper.selectList(null)
                        .stream()
                        .map(file -> file.getPath().substring(prefix.length()+1))
                        .collect(Collectors.toSet());
        filesInDb.addAll(fileUploadMapper.selectList(null)
                    .stream()
                        .map(fileUpload -> fileUpload.getPath().substring(prefix.length()+1))
                        .collect(Collectors.toSet())
                );
        while(fileListIterator.hasNext()){
            FileInfo[] items = fileListIterator.next();
            for(FileInfo item:items){
                toDeleteFile.add(item.key);
            }
        }
        toDeleteFile.removeAll(filesInDb);
        List<String> fileList = new ArrayList<>(toDeleteFile);
//         fileList = new ArrayList<>(Collections.singletonList("QQ图片20221114222814.jpg"));
        for(int i=0 ;i<fileList.size();i+=1000){
            int endIndex= Math.min(i + 1000, fileList.size());
            String[] keyList = fileList.subList(i,endIndex).toArray(new String[endIndex-i]);
            try {
                //单次批量请求的文件数量不得超过1000
                BucketManager.BatchOperations batchOperations = new BucketManager.BatchOperations();
                batchOperations.addDeleteOp(bucket, keyList);
                bucketManager.batch(batchOperations);
            } catch (QiniuException ex) {
                log.error(ex.response.toString());
            }
        }
    }

}

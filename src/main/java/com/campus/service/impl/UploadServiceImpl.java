package com.campus.service.impl;

import com.campus.service.UploadService;
import com.google.gson.Gson;
import com.qiniu.common.QiniuException;
import com.qiniu.http.Response;
import com.qiniu.storage.BucketManager;
import com.qiniu.storage.Configuration;
import com.qiniu.storage.Region;
import com.qiniu.storage.UploadManager;
import com.qiniu.storage.model.BatchStatus;
import com.qiniu.storage.model.DefaultPutRet;
import com.qiniu.util.Auth;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;


@Service
public class UploadServiceImpl implements UploadService {
    // 设置固定的日期格式
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    // 将 yml 中的自定义配置注入到这里
    @Value("${file.uploadFolder}")
    private String filePath;
    @Value("${file.staticPath}")
    private String staticPath;
    // 日志打印
    private Logger log = LoggerFactory.getLogger("FileController");
    @Value("${qiniu.accessKey}")
    private String accessKey;

    @Value("${qiniu.secretKey}")
    private String secretKey;
    @Value("${qiniu.bucket}")
    private String bucket;
    @Value("${qiniu.prefix}")
    private String prefix;


    @Override
    public Map<String, Object> upload(MultipartFile file, String dir) {

        HashMap<String, Object> map = new HashMap<>();
        // 获取上传的文件名称
        String newFileName = file.getOriginalFilename();

        // 得到文件保存的位置以及新文件名
        File dest = new File(filePath + dir);
        try {
            //截图文件名的后缀
            String imgsuffix = newFileName.substring(newFileName.lastIndexOf("."));
            //生成随机名防止覆盖，不能使用中文名
            String s = UUID.randomUUID().toString() + imgsuffix;
            //日期目录
            SimpleDateFormat format1 = new SimpleDateFormat("yyyy/MM/dd");
            String DatePath = format1.format(new Date());

            File rootPATH = new File(dest, DatePath);
            if (!rootPATH.exists()) {
                rootPATH.mkdirs();
            }
            File destName = new File(rootPATH, s);
            // 将文件上传到指定目录
            file.transferTo(destName);
            String reteurnPath = dir + "/" + DatePath + "/" + s;
            // 打印日志
            log.info("上传成功，当前上传的文件保存在 {}", staticPath + "/images/" + reteurnPath);
            // 自定义返回的统一的 JSON 格式的数据，可以直接返回这个字符串也是可以的。
            map.put("url", staticPath + "/images/" + reteurnPath);
            map.put("size", file.getSize());
            map.put("originName", file.getOriginalFilename());
            return map;
        } catch (IOException e) {
            log.error(e.toString());
            map.put("error", "出错了");
            return map;
        }
    }
    @Override
    public void upload2Qiniu(byte[] bytes, String fileName) {
        //构造一个带指定 Region 对象的配置类
        Configuration cfg = new Configuration(Region.autoRegion());
        // 指定分片上传版本
        cfg.resumableUploadAPIVersion = Configuration.ResumableUploadAPIVersion.V2;
        //...其他参数参考类注释
        UploadManager uploadManager = new UploadManager(cfg);

        //默认不指定key的情况下，以文件内容的hash值作为文件名
        String key = fileName;
        Auth auth = Auth.create(accessKey, secretKey);
        String upToken = auth.uploadToken(bucket);
        try {
            Response response = uploadManager.put(bytes, key, upToken);
            //解析上传成功的结果
            DefaultPutRet putRet = new Gson().fromJson(response.bodyString(), DefaultPutRet.class);
            System.out.println(putRet.key);
            System.out.println(putRet.hash);
        } catch (QiniuException ex) {
            Response r = ex.response;
            System.err.println(r.toString());
            try {
                System.err.println(r.bodyString());
            } catch (QiniuException ex2) {
                //ignore
            }
        }
    }

    @Override
    public void deleteFileFromQiniu(String[] fileList) {
        //构造一个带指定 Region 对象的配置类
        Configuration cfg = new Configuration(Region.autoRegion());
        // 指定分片上传版本
        cfg.resumableUploadAPIVersion = Configuration.ResumableUploadAPIVersion.V2;
        Auth auth = Auth.create(accessKey, secretKey);
        BucketManager bucketManager = new BucketManager(auth, cfg);
        try {
            //单次批量请求的文件数量不得超过1000
            BucketManager.BatchOperations batchOperations = new BucketManager.BatchOperations();
            batchOperations.addDeleteOp(bucket, fileList);
            Response response = bucketManager.batch(batchOperations);
            BatchStatus[] batchStatusList = response.jsonToObject(BatchStatus[].class);
            for (int i = 0; i < fileList.length; i++) {
                BatchStatus status = batchStatusList[i];
                String key = fileList[i];
                System.out.print(key + "\t");
                if (status.code == 200) {
                    System.out.println("delete success");
                } else {
                    System.out.println(status.data.error);
                }
            }
        } catch (QiniuException ex) {
            System.err.println(ex.response.toString());
        }
    }

    @Override
    public void upload2Qiniu(String filePath, String fileName) {
        //构造一个带指定 Region 对象的配置类
        Configuration cfg = new Configuration(Region.autoRegion());
        // 指定分片上传版本
        cfg.resumableUploadAPIVersion = Configuration.ResumableUploadAPIVersion.V2;
        UploadManager uploadManager = new UploadManager(cfg);
        Auth auth = Auth.create(accessKey, secretKey);
        String upToken = auth.uploadToken(bucket);
        try {
            Response response = uploadManager.put(filePath, fileName, upToken);
            //解析上传成功的结果
            DefaultPutRet putRet = new Gson().fromJson(response.bodyString(), DefaultPutRet.class);
        } catch (QiniuException ex) {
            Response r = ex.response;
            try {
                System.err.println(r.bodyString());
            } catch (QiniuException ex2) {
                //ignore
            }
        }
    }
}

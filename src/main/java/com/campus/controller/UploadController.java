package com.campus.controller;

import com.campus.config.CodeConfig;
import com.campus.entity.ResultBody;
import com.campus.service.UploadService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.UUID;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-10-01 12:26
 **/
@RestController
@RequestMapping("/api/img")
public class UploadController {
    @Autowired
    private UploadService uploadService;
    @Value("${qiniu.prefix}")
    private String prefix;
    @PostMapping("/upload")
    public ResultBody upload(@RequestParam("imgFile") MultipartFile imgFile) {

        //获取原始文件名
        String originalFilename = imgFile.getOriginalFilename();
        int lastIndexOf = originalFilename.lastIndexOf(".");
        //获取文件后缀
        String suffix = originalFilename.substring(lastIndexOf - 1);
        //使用UUID随机产生文件名称，防止同名文件覆盖
        String fileName = UUID.randomUUID().toString() + suffix;
        try {
            uploadService.upload2Qiniu(imgFile.getBytes(), fileName);
            String Url = prefix + fileName;

            return  ResultBody.ok().data("fileName",prefix+fileName);
        } catch (Exception e) {
            e.printStackTrace();
            //图片上传失败
            return ResultBody.error();
        }

    }

    /**
     * 删除
     *
     * @param fileName
     * @return
     */
    @DeleteMapping("/delete")
    public ResultBody deleteImg(@RequestParam("imgFile") String[] fileName) {

        try {
            uploadService.deleteFileFromQiniu(fileName);
        } catch (Exception e) {
            e.printStackTrace();
            //图片删除失败
            return  ResultBody.error().message(CodeConfig.PIC_DELETE_FAIL.message);
        }
        return ResultBody.ok().data("fileName",prefix+fileName).message(CodeConfig.PIC_DELETE_FAIL.message);
    }
}

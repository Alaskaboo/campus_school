package com.campus.service;

import org.springframework.web.multipart.MultipartFile;

import java.util.Map;

public interface UploadService {
    public Map<String, Object> upload(MultipartFile multipartFile, String dir);

    /**
     * 文件上传
     * @param bytes
     * @param fileName
     */
    void upload2Qiniu(byte[] bytes, String fileName);
    /**
     * 文件上传
     * @param filePath
     * @param fileName
     */
    void upload2Qiniu(String filePath, String fileName);

    /**
     * 删除
     * @param fileName
     */
    void deleteFileFromQiniu(String[] fileName);

}

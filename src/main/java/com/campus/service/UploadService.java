package com.campus.service;


public interface UploadService {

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
    /**
     * 删除
     * @param fileName
     */
    void delete2FileFromQiniu(String fileName);
}

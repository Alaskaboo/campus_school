package com.campus.controller;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-11-20 11:55
 **/

import com.campus.common.constant.RedisConstant;
import com.campus.service.UploadService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import redis.clients.jedis.JedisPool;

import java.util.Date;
import java.util.Set;

/**
 * 定时垃圾清理
 *
 * @Author: AlaskaBoo
 * @Date: 2022-09-26 18:29
 **/
public class ClearImgJobController {
    @Autowired
    private JedisPool jedisPool;
@Autowired
private UploadService  uploadService;
    @Scheduled
    public void clearImg() {
        //根据Redis中保存的两个set集合进行差值计算，获得垃圾图片名称集合
        Set<String> set = jedisPool.getResource().sdiff(RedisConstant.PIC_RESOURCES, RedisConstant.PIC_DB_RESOURCES);
        if (set != null) {
            for (String picName : set) {
                //删除七牛云服务器上的图片
                uploadService.delete2FileFromQiniu(picName);
                //从Redis集合中删除图片名称
                jedisPool.getResource().srem(RedisConstant.PIC_RESOURCES, picName);
                System.out.println(new Date() + ", 自定义清理垃圾图片：" + picName);
            }
        }
    }
}
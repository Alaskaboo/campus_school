package com.campus.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.common.config.CodeConfig;
import com.campus.entity.Info;
import com.campus.entity.ResultBody;
import com.campus.service.InfoService;
import com.campus.service.UploadService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.Arrays;
import java.util.Date;
import java.util.UUID;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-11-02 19:34
 **/
@RestController
@RequestMapping("/api/info")
@Slf4j
public class InfoController {
    @Autowired
    private InfoService infoService;
    @Autowired
    private UploadService uploadService;
    @Value("${qiniu.prefix}")
    private String prefix;

    /**
     * 新增信息
     *
     * @param info
     * @return
     */
    @PostMapping
    @CacheEvict(value="info", allEntries =true)
    public ResultBody saveInfo(Info info, MultipartFile multipartFile) {
        if (multipartFile != null) {
            //获取原始文件名
            String originalFilename = multipartFile.getOriginalFilename();
            int lastIndexOf = originalFilename.lastIndexOf(".");
            //获取文件后缀
            String suffix = originalFilename.substring(lastIndexOf + 1);
            //使用UUID随机产生文件名称，防止同名文件覆盖
            String uuid = UUID.randomUUID().toString();
            String fileName = uuid + "." + suffix;
            String imgSrc = prefix + "/" + fileName;
            try {
                info.setImgSrc(imgSrc);
                info.setCreateTime(new Date());
                infoService.saveOrUpdate(info);
                uploadService.upload2Qiniu(multipartFile.getBytes(), fileName);
            } catch (Exception e) {
                e.printStackTrace();
                //图片上传失败
                return ResultBody.error().message(CodeConfig.PIC_UPLOAD_FAIL.message);
            }
        }
        info.setCreateTime(new Date());
        infoService.saveOrUpdate(info);
        return ResultBody.ok().data("info", info).message("信息发布成功");
    }

    /**
     * 批量删除
     *
     * @param ids
     * @return
     */
    @DeleteMapping
    @CacheEvict(value="info", allEntries =true)
    public ResultBody deleteInfoByIds(Long[] ids) {
        try {
            infoService.removeByIds(Arrays.asList(ids));
        } catch (Exception e) {
            e.printStackTrace();
            return ResultBody.error().message(CodeConfig.DELETE_FAIL.message);
        }
        return ResultBody.ok().data("ids",ids).message(CodeConfig.DELETE_SUCCESS.message);
    }


    /**
     * 模糊查询
     *
     * @param currentPage
     * @param pageSize
     * @param info
     * @return
     */
    @RequestMapping("/getAllInfo/{currentPage}/{pageSize}")
    @Cacheable("info")
    public ResultBody getClazz(@PathVariable("currentPage") Integer currentPage, @PathVariable("pageSize") Integer pageSize, Info info,String account) {
        //分页信息封装Page对象
        Page<Info> page = new Page<>(currentPage, pageSize);
        //进行查询
        IPage<Info> infoList = infoService.InfoList(page, info,account);
        if (infoList.getTotal() > 0) {
            //封装Result返回
            return ResultBody.ok().data("infoList", infoList).message(CodeConfig.QUERY_SUCCESS.message);
        }
        return ResultBody.error().message(CodeConfig.QUERY_FAIL.message);
    }

    /**
     * 根据id查询
     *
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    @Cacheable("info")
    public ResultBody getInfoById(@PathVariable("id") Integer id) {

        Info info = infoService.getById(id);
        if (info != null) {
            return ResultBody.ok().data("info", info).message(CodeConfig.QUERY_SUCCESS.message);
        }
        return ResultBody.error().message(CodeConfig.QUERY_FAIL.message);
    }

}

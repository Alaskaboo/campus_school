package com.campus.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.common.constant.Constant;
import com.campus.config.CodeConfig;
import com.campus.entity.*;
import com.campus.service.InfoService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.List;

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

    /**
     * 新增信息
     *
     * @param info
     * @return
     */
    @PostMapping
    public ResultBody saveInfo(@RequestBody Info info) {
        if (info.getId() == null||info.getId()==-1){
            info.setCreateTime(new Date());
            infoService.save(info);
        }else{
            infoService.updateById(info);
        }
        return ResultBody.ok().data("info",info).message("信息发布成功");
    }

    /**
     * 批量删除
     *
     * @param ids
     * @return
     */
    @DeleteMapping
    public ResultBody deleteInfoByIds(@RequestBody Long[] ids) {
        try {
            infoService.removeByIds(Arrays.asList(ids));
        } catch (Exception e) {
            e.printStackTrace();
            return ResultBody.error().message(CodeConfig.DELETE_FAIL.message);
        }
        return ResultBody.ok().message(CodeConfig.DELETE_SUCCESS.message);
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
    public ResultBody getClazz(@PathVariable("currentPage") Integer currentPage, @PathVariable("pageSize") Integer pageSize, Info info) {
        //分页信息封装Page对象
        Page<Info> page = new Page<>(currentPage, pageSize);
        //进行查询
        IPage<Info> infoList = infoService.InfoList(page, info);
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
    public ResultBody getInfoById(@PathVariable("id") Integer id) {

        Info info = infoService.getById(id);
        if (info != null) {
            return ResultBody.ok().data("info", info).message(CodeConfig.QUERY_SUCCESS.message);
        }
        return ResultBody.error().message(CodeConfig.QUERY_FAIL.message);
    }

}

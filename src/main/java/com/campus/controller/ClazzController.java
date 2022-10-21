package com.campus.controller;

import com.campus.common.config.CodeConfig;
import com.campus.common.utils.ResultBody;
import com.campus.entity.Clazz;
import com.campus.service.ClazzService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-10-21 12:56
 **/
@RestController
@RequestMapping("/campus/clazz")
public class ClazzController {
    @Autowired
    private ClazzService clazzService;

    @PostMapping
    public ResultBody saveClazz(@RequestBody Clazz clazz) {
        return clazzService.saveClazz(clazz);
    }

    @DeleteMapping
    public ResultBody deleteClazzByIds(@RequestBody Long[] ids) {
        try {
            clazzService.removeByIds(Arrays.asList(ids));
        } catch (Exception e) {
            e.printStackTrace();
            return ResultBody.error().message(CodeConfig.DELETE_FAIL.message);
        }
        return ResultBody.ok().message(CodeConfig.DELETE_SUCCESS.message);
    }
}

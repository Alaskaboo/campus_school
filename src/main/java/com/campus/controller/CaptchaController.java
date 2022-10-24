package com.campus.controller;


import com.campus.common.constant.Constant;
import com.campus.entity.ResultBody;
import com.campus.util.RedisUtil;
import com.google.code.kaptcha.Producer;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import sun.misc.BASE64Encoder;

import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * 验证码Controller控制器
 *
 * @author Alaskaboo
 * @since 2022-10-23 14:42:37
 */
@RestController
public class CaptchaController {

    @Autowired
    private Producer producer;

    @Autowired
    private RedisUtil redisUtil;

    @GetMapping("/captcha")
    public ResultBody captcha() throws IOException {
        // 生成随机唯一key
        String key = UUID.randomUUID().toString();
        String code = producer.createText();

        System.out.println("code=" + code);

        BufferedImage image = producer.createImage(code);
        ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
        ImageIO.write(image, "jpg", outputStream);

        BASE64Encoder encoder = new BASE64Encoder();
        String str = "data:image/jpeg;base64,";

        String base64Img = str + encoder.encode(outputStream.toByteArray());

        redisUtil.hset(Constant.CAPTCHA_KEY, key, code, 60 * 5);

        Map<String, Object> resultMap = new HashMap<>();
        resultMap.put("base64Img", base64Img);
        resultMap.put("uuid", key);
        return ResultBody.ok().data("resultMap" + resultMap);

    }

}

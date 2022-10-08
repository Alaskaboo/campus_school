package com.campus.entity;

import cn.hutool.core.date.DateTime;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.math.BigInteger;
import java.time.LocalDateTime;
import java.util.Date;

/**
 * <p>
 * 宿管表
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@TableName(value = "t_room_manager")
public class RoomManager implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * id
     */
    @TableId
    private Long id;

    /**
     * 姓名
     */
    private String userName;

    /**
     * 性别
     */
    private String sex;

    /**
     * 教师身份证号
     */
    private Long identity;

    /**
     * 教师电话
     */
    private String tel;

    /**
     * 寝室
     */
    private String bedroom;

    /**
     * 教师学历
     */
    private String degree;

    /**
     * 创建人
     */
    private Long createBy;

    /**
     * 创建时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date createTime;

    /**
     * 更新人
     */
    private Long updateBy;

    /**
     * 更新时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date updateTime;

    /**
     * 是否删除（0代表未删除，1代表已删除）
     */
    private Integer isFlag;


}

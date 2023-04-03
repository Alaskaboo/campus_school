package com.campus.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import java.sql.Timestamp;
import lombok.Data;

/**
 * @TableName schedule
 */
@TableName(value ="schedule")
@Data
public class Schedule implements Serializable {
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    private String account;

    private String title;

    private String tips;

    private Timestamp beginTime;

    private Timestamp endTime;

    private static final long serialVersionUID = 1L;

}
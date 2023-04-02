package com.campus.entity;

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
    private String account;

    private String plan;

    private Timestamp beginTime;

    private Timestamp endTime;

    private static final long serialVersionUID = 1L;

}
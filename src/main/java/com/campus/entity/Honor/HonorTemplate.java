package com.campus.entity.Honor;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 
 * @author Alaskaboo
 * @TableName t_honor_template
 */
@TableName(value ="t_honor_template")
@Data
public class HonorTemplate implements Serializable {
    /**
     * 
     */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    /**
     * 获奖类别
     */
    @TableField(value = "award_category")
    private String awardCategory;

    /**
     * 获奖等级
     */
    @TableField(value = "award_level")
    private String awardLevel;

    /**
     * 获奖分值
     */
    @TableField(value = "award_score")
    private Double awardScore;

    /**
     * 创建人
     */
    @TableField(value = "create_by")
    private String createBy;

    /**
     * 创建时间
     */
    @TableField(value = "create_time")
    private Date createTime;
    /**
     * 更新时间
     */
    @TableField(value = "update_time")
    private Date updateTime;

    /**
     * 是否删除
     */
    @TableLogic
    @TableField(value = "del_flag")
    private String delFlag;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}
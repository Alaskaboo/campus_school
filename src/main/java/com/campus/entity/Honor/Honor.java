package com.campus.entity.Honor;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.campus.entity.File.File;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

/**
 * 
 * @author Alaskaboo
 * @TableName t_honor
 */
@TableName(value ="t_honor")
@Data
public class Honor implements Serializable {
    /**
     * 
     */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    /**
     * 奖项名
     */
    @TableField(value = "award")
    private String award;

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
    private Integer awardScore;

    /**
     * 获奖时间
     */
    @TableField(value = "award_time")
    private Date awardTime;


    /**
     * 上传时间
     */
    @TableField(value = "upload_time")
    private Date uploadTime;
    /**
     * 更新时间
     */
    @TableField(value = "update_time")
    private Date updateTime;

    /**
     * 是否删除
     */
    @TableField(value = "del_flag")
    private String delFlag;

    @TableField(exist = false)
    private List<File> fileList;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}
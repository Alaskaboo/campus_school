package com.campus.entity.vo;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * @author Alaskaboo
 */
@Data
public class FileUploadVO implements Serializable {
    private Integer id;

    private String fileType;

    private String oldFilename;

    private String newFilename;

    private String path;

    private Integer isShow;

    private String remark;

    private Date uploadTime;

}
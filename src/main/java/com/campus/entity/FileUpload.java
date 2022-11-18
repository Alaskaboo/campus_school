package com.campus.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 荣誉文件表
 * @TableName t_file_upload
 */
@TableName(value ="t_file_upload")
@Data
public class FileUpload implements Serializable {
    /**
     * 
     */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    /**
     * 文件班级
     */
    @TableField(value = "clazz_name")
    private String clazzName;
    /**
     * 文件uuid名字
     */
    @TableField(value = "uuid_name")
    private String uuidName;

    /**
     * 文件分类
     */
    @TableField(value = "file_type")
    private String fileType;

    /**
     * 真实老文件名
     */
    @TableField(value = "old_filename")
    private String oldFilename;

    /**
     * 新文件名
     */
    @TableField(value = "new_filename")
    private String newFilename;

    /**
     * 文件大小
     */
    @TableField(value = "size")
    private Long size;

    /**
     * 文件类型
     */
    @TableField(value = "type")
    private String type;

    /**
     * 路径
     */
    @TableField(value = "path")
    private String path;

    /**
     * 是否可见
     */
    @TableField(value = "is_show")
    private Integer isShow;

    /**
     * 上传备注
     */
    @TableField(value = "remark")
    private String remark;

    /**
     * 创建时间
     */
    @TableField(value = "upload_time")
    private Date uploadTime;

    /**
     * 删除标志（0代表未删除，1代表已删除）
     */
    @TableField(value = "del_flag")
    private Integer delFlag;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}
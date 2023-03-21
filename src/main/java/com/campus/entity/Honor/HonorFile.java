package com.campus.entity.Honor;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 
 * @author Alaskaboo
 * @TableName t_honor_file
 */
@TableName(value ="t_honor_file")
@Data
public class HonorFile implements Serializable {
    /**
     * 
     */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    /**
     * 文件夹id
     */
    @TableField(value = "honor_id")
    private Long honorId;

    /**
     * 文件id
     */
    @TableField(value = "file_id")
    private Long fileId;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}
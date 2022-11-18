package com.campus.entity.vo.File;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 
 * @author Alaskaboo
 * @TableName t_file
 */
@TableName(value ="t_file")
@Data
public class FileVo implements Serializable {

    private Integer id;

    private String oldFilename;

    private String newFilename;

    private String path;

    private String remark;

    private Date uploadTime;

}
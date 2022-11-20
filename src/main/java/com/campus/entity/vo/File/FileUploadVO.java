package com.campus.entity.vo.File;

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

    private String clazzName;

    private String path;

    private Integer isShow;

    private String remark;

    private Date uploadTime;

}
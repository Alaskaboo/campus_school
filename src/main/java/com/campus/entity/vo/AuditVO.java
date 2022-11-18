package com.campus.entity.vo;

import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * @author Alaskaboo
 */
@Data
public class AuditVO implements Serializable {

    private Integer id;

    private String oldFilename;

    private String path;

    private String remark;

    private Date uploadTime;

    private String isShow;
}
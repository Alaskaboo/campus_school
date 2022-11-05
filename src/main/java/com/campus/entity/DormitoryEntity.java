package com.campus.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * @TableName dormitory
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@TableName("dormitory")
public class DormitoryEntity {
    private Integer id;

    private String account;

    private Integer buildingNo;

    private Integer floor;

    private Integer doorplate;

    private Integer bedNo;

}
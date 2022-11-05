package com.campus.entity;


import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
* 
* @author LuTanhang
 * @TableName building
*/

@TableName("building")
@Data
public class BuildingEntity implements Serializable {

    /**
    * 宿舍号
    */

    @TableId(value = "building_no")
    private Integer buildingNo;
    /**
    * 宿舍名字
    */
    private String buildingName;
    /**
    * 宿管职工号
    */
    private Integer buildingAdmin;

}

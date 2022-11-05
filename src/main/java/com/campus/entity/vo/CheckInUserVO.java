package com.campus.entity.vo;

import com.campus.entity.Student;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 打卡接口中的用户信息封装
 *
 * @author Alaskaboo
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class CheckInUserVO {
    private Boolean isChecked;
    private Student studentInfo;
}

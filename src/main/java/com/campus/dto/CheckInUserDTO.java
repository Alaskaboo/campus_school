package com.campus.dto;

import com.campus.entity.Student;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

//打卡接口中的用户信息封装
@Data
@AllArgsConstructor
@NoArgsConstructor
public class CheckInUserDTO {
    private Boolean isChecked;
    private Student studentInfo;
}

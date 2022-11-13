package com.campus.entity.bo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class StudentAttendanceInfoBO {
    private String account;
    private String name;
    private String identity;
    private String sex;
    private String bedroom;
    private String teacher;
    private String email;
    private String tel;
    private String status;
}

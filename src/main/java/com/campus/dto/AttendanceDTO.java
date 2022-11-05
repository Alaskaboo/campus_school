package com.campus.dto;

import com.campus.entity.Student;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class AttendanceDTO {
    private Boolean isAttended;
    private Student studentInfo;
}

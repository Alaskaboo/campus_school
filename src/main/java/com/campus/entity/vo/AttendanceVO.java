package com.campus.entity.vo;

import com.campus.entity.Student;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * @author Alaskaboo
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class AttendanceVO {
    private Boolean isAttended;
    private Student studentInfo;
}

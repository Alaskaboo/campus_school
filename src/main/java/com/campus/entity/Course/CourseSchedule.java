package com.campus.entity.Course;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * @author Alaskaboo
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@TableName("course_schedule")
public class CourseSchedule {
    @TableId(type = IdType.AUTO)
    private Integer id;
    private Integer classId;
    private Integer courseId;
    private String teacherAccount;
    private Integer day;
    private Integer attend;

}

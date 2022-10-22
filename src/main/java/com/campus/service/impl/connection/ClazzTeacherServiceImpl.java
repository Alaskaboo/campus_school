package com.campus.service.impl.connection;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.connection.ClazzTeacher;
import com.campus.mapper.connection.ClazzTeacherMapper;
import com.campus.service.connection.ClazzTeacherService;
import org.springframework.stereotype.Service;

/**
* @author Alaskaboo
* @description 针对表【t_clazz_teacher(教师班级中间表)】的数据库操作Service实现
* @createDate 2022-10-22 11:19:42
*/
@Service
public class ClazzTeacherServiceImpl extends ServiceImpl<ClazzTeacherMapper, ClazzTeacher>
    implements ClazzTeacherService{

}





package com.campus.service.impl.connection;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.connection.ClazzStudent;
import com.campus.service.connection.ClazzStudentService;
import com.campus.mapper.connection.ClazzStudentMapper;
import org.springframework.stereotype.Service;

/**
* @author Alaskaboo
* @description 针对表【t_clazz_student(学生班级中间表)】的数据库操作Service实现
* @createDate 2022-10-22 09:47:42
*/
@Service
public class ClazzStudentServiceImpl extends ServiceImpl<ClazzStudentMapper, ClazzStudent>
    implements ClazzStudentService{

}





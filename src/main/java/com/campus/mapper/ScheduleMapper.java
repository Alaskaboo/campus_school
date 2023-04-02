package com.campus.mapper;

import com.campus.entity.Schedule;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
* @author LuTanhang
* @description 针对表【schedule】的数据库操作Mapper
* @createDate 2023-04-01 14:42:17
* @Entity com.campus.entity.Schedule
*/
@Mapper
public interface ScheduleMapper extends BaseMapper<Schedule> {

}





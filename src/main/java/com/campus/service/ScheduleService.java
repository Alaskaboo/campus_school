package com.campus.service;

import com.campus.entity.ResultBody;
import com.campus.entity.Schedule;
import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.vo.ScheduleVO;

/**
* @author LuTanhang
* @description 针对表【schedule】的数据库操作Service
* @createDate 2023-04-01 14:42:17
*/
public interface ScheduleService extends IService<Schedule> {
    ResultBody add(Schedule schedule);
    ResultBody query(String account,long time);
    ResultBody queryInMonth(String account,String year,String month);
    ResultBody delSchedule(String id);
    ResultBody update(Schedule schedule);
}

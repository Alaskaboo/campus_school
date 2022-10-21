package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Clazz;
import org.apache.ibatis.annotations.Mapper;

import java.util.Map;

/**
* @author Alaskaboo
* @description 针对表【t_class(班级表)】的数据库操作Mapper
* @createDate 2022-10-21 10:39:08
* @Entity com.campus.entity.Class
*/
@Mapper
public interface ClazzMapper extends BaseMapper<Clazz> {
    /**
     * 插入中间关系表
     * @param map
     */
    void setClazzAndStudent(Map<String, String> map);
}





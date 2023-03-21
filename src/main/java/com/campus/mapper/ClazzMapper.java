package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Clazz.Clazz;
import org.apache.ibatis.annotations.Mapper;

/**
 * @author Alaskaboo
 * @description 针对表【t_clazz(班级表)】的数据库操作Mapper
 * @createDate 2022-10-24 11:10:14
 * @Entity com.campus.entity.Clazz.Clazz
 */
@Mapper
public interface ClazzMapper extends BaseMapper<Clazz> {

}





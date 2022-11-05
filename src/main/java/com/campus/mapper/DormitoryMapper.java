package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.DormitoryEntity;
import org.apache.ibatis.annotations.Mapper;

/**
* @author LuTanhang
* @description 针对表【dormitory】的数据库操作Mapper
* @createDate 2022-10-28 23:00:30
* @Entity com.campus.entity.DormitoryEntity
*/
@Mapper
public interface DormitoryMapper extends BaseMapper<DormitoryEntity> {

}





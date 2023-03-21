package com.campus.mapper;

import com.campus.entity.Library.LibraryUsage;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
* @author LuTanhang
* @description 针对表【library_usage】的数据库操作Mapper
* @createDate 2023-02-25 18:43:28
* @Entity com.campus.entity.Library.LibraryUsage
*/
@Mapper
public interface LibraryUsageMapper extends BaseMapper<LibraryUsage> {

}





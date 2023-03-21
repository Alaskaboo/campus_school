package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Library.LibrarySeat;
import org.apache.ibatis.annotations.Mapper;

/**
* @author LuTanhang
* @description 针对表【library_seat】的数据库操作Mapper
* @createDate 2023-02-25 18:32:11
* @Entity com.campus.entity.Library.LibrarySeat
*/

@Mapper
public interface LibrarySeatMapper extends BaseMapper<LibrarySeat> {


}

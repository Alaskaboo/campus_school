package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Menu;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-10-04 20:00
 **/
@Mapper
public interface MenuMapper extends BaseMapper<Menu> {
    /**
     * 根据用户ID查询权限
     * @param userId
     * @return
     */
    List<String> selectPermsByUserId(Long userId);
}

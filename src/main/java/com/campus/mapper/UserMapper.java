package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.User;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * <p>
 * 用户表 Mapper 接口
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
@Mapper
public interface UserMapper extends BaseMapper<User> {
    /**
     * 注册
     *
     * @param user
     * @return
     */
    boolean register(User user);
//
//    /**
//     * 查询所有用户
//     *
//     * @return
//     */
//    List<User> findAll();

}

package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.System.SysUser;
import org.apache.ibatis.annotations.Mapper;

/**
 * @author java1234
 * @description 针对表【sys_user】的数据库操作Mapper
 * @createDate 2022-08-30 10:49:41
 * @Entity com.java1234.entity.SysUser
 */
@Mapper
public interface SysUserMapper extends BaseMapper<SysUser> {

}





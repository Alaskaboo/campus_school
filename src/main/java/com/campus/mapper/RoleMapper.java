package com.campus.mapper;

import com.campus.entity.Role;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
* @author Alaskaboo
* @description 针对表【sys_role(角色表)】的数据库操作Mapper
* @createDate 2022-10-23 15:52:03
* @Entity com.campus.entity.Role
*/
@Mapper
public interface RoleMapper extends BaseMapper<Role> {

}





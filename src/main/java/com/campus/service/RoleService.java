package com.campus.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.campus.entity.Role;
import com.baomidou.mybatisplus.extension.service.IService;

/**
* @author Alaskaboo
* @description 针对表【sys_role(角色表)】的数据库操作Service
* @createDate 2022-10-23 15:52:03
*/
public interface RoleService extends IService<Role> {

    IPage<Role> selectRoleList(Page<Role> rolePage, Role role);
}

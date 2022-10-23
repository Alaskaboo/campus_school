package com.campus.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.Role;
import com.campus.entity.Student;
import com.campus.service.RoleService;
import com.campus.mapper.RoleMapper;
import org.springframework.stereotype.Service;

/**
* @author Alaskaboo
* @description 针对表【sys_role(角色表)】的数据库操作Service实现
* @createDate 2022-10-23 15:52:03
*/
@Service
public class RoleServiceImpl extends ServiceImpl<RoleMapper, Role>
    implements RoleService{

    @Override
    public IPage<Role> selectRoleList(Page<Role> rolePage, Role role) {
        QueryWrapper<Role> queryWrapper = new QueryWrapper<>();
        if(!StringUtils.isEmpty(role.getName())){
            queryWrapper.like("name",role.getName());
        }
        if(!StringUtils.isEmpty(role.getRoleKey())){
            queryWrapper.like("role_key",role.getRoleKey());
        }
        queryWrapper.orderByAsc("id");
        return baseMapper.selectPage(rolePage, queryWrapper);
    }
}





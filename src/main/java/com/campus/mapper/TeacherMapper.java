package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Teacher;
import com.campus.entity.User;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * <p>
 * 教师表 Mapper 接口
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
@Mapper
public interface TeacherMapper extends BaseMapper<Teacher> {
    /**
     * 查询所有用户
     *
     * @return
     */
    List<Teacher> findAll();
}

package com.campus.mapper;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.campus.entity.Student;
import com.campus.entity.User;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * <p>
 * 学生表 Mapper 接口
 * </p>
 *
 * @author Alaskaboo
 * @since 2022-10-07
 */
@Mapper
public interface StudentMapper extends BaseMapper<Student> {
    /**
     * 根据用户ID查询权限
     *
     * @param id
     * @return
     */
    Student selectStudentById(Long id);

    /**
     * 查询所有学生
     *
     * @param page
     * @param queryWrapper
     * @return
     */
    IPage<Student> selectStudentList(IPage<Student> page, LambdaQueryWrapper<Student> queryWrapper);

    /**
     * 通过id删除
     *
     * @param id
     */
    void deleteStudentById(int id);

    /**
     * 通过id删除
     *
     * @param ids
     */
    void deleteStudentByIds(List ids);
    /**
     * 查询所有用户
     *
     * @return
     */
}

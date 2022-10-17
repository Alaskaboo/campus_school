package com.campus.mapper;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.campus.entity.Student;
import com.campus.entity.Teacher;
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
     * 根据用户ID查询权限
     *
     * @param id
     * @return
     */
    Teacher selectTeacherById(Long id);

    /**
     * 查询所有学生
     *
     * @param page
     * @param queryWrapper
     * @return
     */
    IPage<Teacher> selectTeacherList(IPage<Teacher> page, LambdaQueryWrapper<Teacher> queryWrapper);

    /**
     * 通过id删除
     *
     * @param id
     */
    void deleteTeacherById(int id);
    /**
     * 通过id删除
     *
     * @param ids
     */
    void deleteTeacherByIds(List ids);
}

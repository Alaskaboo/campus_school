package com.campus.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.campus.entity.Student;
import org.apache.ibatis.annotations.Mapper;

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

}

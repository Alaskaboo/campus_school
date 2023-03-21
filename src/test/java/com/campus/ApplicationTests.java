//package com.campus;
//
//
//import com.campus.entity.Clazz.Clazz;
//import com.campus.entity.Student;
//import com.campus.entity.User;
//import com.campus.mapper.ClazzMapper;
//import com.campus.mapper.StudentMapper;
//import com.campus.mapper.UserMapper;
//
//import org.junit.jupiter.api.Test;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.boot.test.context.SpringBootTest;
//
//import java.util.List;
//
//@SpringBootTest
//class ApplicationTests {
//
//    @Autowired
//    private StudentMapper studentMapper;
//    @Autowired
//    private UserMapper userMapper;
//    @Autowired
//    private ClazzMapper classMapper;
//
//    @Test
//    void contextLoads() {
//        List<Student> students = studentMapper.selectList(null);
//        System.out.println(students);
//    }
//
//    @Test
//    void contextLoads1() {
//        List<User> users = userMapper.selectList(null);
//        System.out.println(users);
//    }
//    @Test
//    void contextLoads2() {
//        User user = new User();
//        user.setPassword("test");
//        user.setNickName("test");
//
//        System.out.println(userMapper.insert(user));
//    }
//    @Test
//    void contextLoads21(){
//    }
//}

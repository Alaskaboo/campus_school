package com.campus;




import com.campus.entity.Library.LibrarySeat;
import com.campus.mapper.LibrarySeatMapper;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.sql.Timestamp;
import java.util.List;

@SpringBootTest
class ApplicationTests {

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

//    @Autowired
//    private LibrarySeatMapper librarySeatMapper;
//    @Test
//    void contextLoads(){
//        int idx=1;
//        int floor = 12;
//        int row = 6;
//        int col = 14;
//        for(int i=1;i<=floor;i++){
//            for(int j=1;j<=row;j++){
//                for(int k=1;k<=col;k++){
//                    LibrarySeat seat = new LibrarySeat(i,j,k);
//                    seat.setId(idx++);
//                    seat.setEndTime(new Timestamp(System.currentTimeMillis()));
//                    librarySeatMapper.insert(seat);
//                }
//            }
//        }
//    }
}

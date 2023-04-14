package com.campus.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.campus.entity.RoomManager;
import com.campus.service.RoomManagerService;
import com.campus.mapper.RoomManagerMapper;
import org.springframework.stereotype.Service;

/**
* @author Alaskaboo
* @description 针对表【t_room_manager(宿管表)】的数据库操作Service实现
* @createDate 2023-04-14 10:59:39
*/
@Service
public class RoomManagerServiceImpl extends ServiceImpl<RoomManagerMapper, RoomManager>
    implements RoomManagerService{

}





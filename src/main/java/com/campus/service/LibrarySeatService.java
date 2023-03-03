package com.campus.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.campus.entity.LibrarySeat;
import com.campus.entity.LibraryUsage;
import com.campus.entity.ResultBody;

import java.util.Date;

/**
* @author LuTanhang
* @description 针对表【library_seat】的数据库操作Service
* @createDate 2023-02-25 18:32:11
*/
public interface LibrarySeatService extends IService<LibrarySeat> {
    ResultBody checkSeat(String account,Integer floor,Integer rows,Integer column);
    ResultBody addSeat(LibraryUsage usage);

    ResultBody allSeat(int floor);
}

package com.campus.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.campus.entity.vo.CheckInUserVO;
import com.campus.entity.*;
import com.campus.mapper.BuildingMapper;
import com.campus.mapper.CheckInMapper;
import com.campus.mapper.DormitoryMapper;
import com.campus.mapper.StudentMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
public class DormitoryController {

    @Autowired
    private DormitoryMapper dormitoryMapper;
    @Autowired
    private BuildingMapper buildingMapper;
    @Autowired
    private StudentMapper studentMapper;
    @Autowired
    private CheckInMapper checkInMapper;


    @RequestMapping("/resident/{admin}")
    public ResultBody resident(@PathVariable("admin") String admin,Long timestamp){
        Integer buildingNo = buildingMapper.selectOne(new QueryWrapper<BuildingEntity>().eq("building_admin", admin)).getBuildingNo();
        List<DormitoryEntity> residents = dormitoryMapper.selectList(new QueryWrapper<DormitoryEntity>().eq("building_no", buildingNo));
        Map<String,Map<String, Map<String, CheckInUserVO>>> data = new HashMap<>();
        for (DormitoryEntity entity : residents) {
            Map<String, Map<String, CheckInUserVO>> mapDoorplate = data.computeIfAbsent(entity.getFloor().toString(), k -> new HashMap<>());
            Map<String, CheckInUserVO> bed = mapDoorplate.computeIfAbsent(entity.getDoorplate().toString(), k -> new HashMap<>());
            Student account = studentMapper.selectOne(new QueryWrapper<Student>().eq("account", entity.getAccount()));
            //判断条件未写完，应该只查询当天的添加的数据
            bed.put(entity.getBedNo().toString(),new CheckInUserVO(checkInMapper.selectOne(new QueryWrapper<SignInEntity>().eq("account",entity.getAccount()))!=null,studentMapper.selectOne(new QueryWrapper<Student>().eq("account",entity.getAccount()))));
        }
        return ResultBody.ok().data("data",data);
    }

    @RequestMapping("/signin/add/{account}")
    public ResultBody signIn(@PathVariable("account") String account){
        DormitoryEntity info = dormitoryMapper.selectOne(new QueryWrapper<DormitoryEntity>().eq("account", account));
        checkInMapper.insert(new SignInEntity(info.getAccount(), info.getBuildingNo(),info.getFloor(),info.getDoorplate(),info.getBedNo(),new Date(System.currentTimeMillis())));
        return ResultBody.ok();
    }
}

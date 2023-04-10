package com.campus.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;

import com.campus.entity.vo.ScheduleVO;
import lombok.Data;
import org.apache.poi.ss.formula.functions.T;

/**
 * @TableName schedule
 */
@TableName(value ="schedule")
@Data
public class Schedule implements Serializable {


    public Schedule(ScheduleVO vo){
        this.id = Integer.valueOf(vo.getId());
        this.account=vo.getAccount();
        this.title=vo.getTitle();
        this.tips=vo.getTips();
        SimpleDateFormat sdf=new SimpleDateFormat("yyyyMMddHHmm");
        try {
            this.beginTime= new Timestamp(sdf.parse(format(vo.getBeginTime())).getTime());
        } catch (ParseException e) {
            throw new RuntimeException(e);
        }
        this.endTime=new Timestamp(beginTime.getTime()+ (long) Integer.parseInt(vo.getDuration()) *1000*60);
    }
    private String  format(String time){
        String res = "";
        int b=0;
        int a = 0;
        a = time.indexOf('y')+1;
        res+=time.substring(a,a+4);
        a=time.indexOf('m')+1;
        b=time.indexOf('d');
        if(b-a==1){
            res+="0";
        }
        res+=time.substring(a,b);
        a=b+1;
        b=time.indexOf(' ');
        if(b-a==1){
            res+="0";
        }
        res+=time.substring(a,b);
        a=b+1;
        b=time.indexOf(':');
        if(b-a==1){
            res+="0";
        }
        res+=time.substring(a,b);
        res+=time.substring(b+1);
        System.err.println(res);
        return res;
    }
    public Schedule(){}
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    private String account;

    private String title;

    private String tips;

    private Timestamp beginTime;

    private Timestamp endTime;

    private static final long serialVersionUID = 1L;

}
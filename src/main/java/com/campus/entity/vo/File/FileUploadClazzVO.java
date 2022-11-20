package com.campus.entity.vo.File;

import lombok.Data;

import java.io.Serializable;
import java.util.List;


/**
 * @author Alaskaboo
 */
@Data
public class FileUploadClazzVO implements Serializable {

    private Integer id;

    private String school;

    private String college;

    private String grade;

    private String major;

    private String classes;

    private String classNum;

    private String createBy;

    private List<FileUploadVO> fileUploadList;


//    private Integer id;
//    private String clazzName;
//
//    @Override
//    public boolean equals(Object o) {
//        if (o instanceof FileUploadClazzVO) {
//            FileUploadClazzVO o1 = (FileUploadClazzVO) o;
//            return Objects.equals(this.clazzName, o1.clazzName);
//        }
//        return false;
//    }
//
//    @Override
//    public int hashCode() {
//        return clazzName.hashCode();
//    }
}
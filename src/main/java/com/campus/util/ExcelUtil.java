package com.campus.util;

import com.campus.entity.bo.StudentAttendanceInfoBO;
import com.qiniu.common.QiniuException;
import com.qiniu.http.Response;
import com.qiniu.storage.BucketManager;
import com.qiniu.storage.Configuration;
import com.qiniu.storage.Region;
import com.qiniu.storage.UploadManager;
import com.qiniu.util.Auth;
import lombok.extern.slf4j.Slf4j;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.ss.usermodel.Row;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.List;

/**
 * @author LuTanhang
 */
@Component
@Slf4j
public class ExcelUtil {

    private static String accessKey;
    private static String secretKey;
    private static String bucket;
    private static String prefix;

    @Value("${qiniu.accessKey}")
    public static void setAccessKey(String accessKey) {
        ExcelUtil.accessKey = accessKey;
    }

    @Value("${qiniu.secretKey}")
    public static void setSecretKey(String secretKey) {
        ExcelUtil.secretKey = secretKey;
    }

    @Value("${qiniu.bucket}")
    public static void setBucket(String bucket) {
        ExcelUtil.bucket = bucket;
    }

    @Value("${qiniu.prefix}")
    public static void setPrefix(String prefix) {
        ExcelUtil.prefix = prefix;
    }

    private static final String[] HEAD = new String[]{"学号","姓名","身份证号码","性别","宿舍信息","辅导员","邮箱","电话号码","出勤情况"};
    private static final String FILE_GENERATE_PATH = "/usr/share/data/excel/";
    public static String generateExcel(List<StudentAttendanceInfoBO> data, String fileName) throws InvocationTargetException, IllegalAccessException, IOException, NoSuchMethodException {
        Class<StudentAttendanceInfoBO> field = StudentAttendanceInfoBO.class;
        String[] fieldName = fieldName(field);
        HSSFWorkbook wb = new HSSFWorkbook();
        HSSFSheet sheet = wb.createSheet("当日出勤情况");
        HSSFRow row = sheet.createRow(0);
        for (int i = 0; i < fieldName.length; i++) {
            row.createCell(i).setCellValue(HEAD[i]);
        }
        for (int x = 1; x <= data.size(); x++) {
            Row rowNew = sheet.createRow(x);
            for (int i = 0; i < data.size(); i++) {
                StudentAttendanceInfoBO record = data.get(x - 1);
                for (int i1 = 0; i1 < fieldName.length; i1++) {
                    String methodName = "get" + fieldName[i1].substring(0, 1).toUpperCase() + fieldName[i1].substring(1);//获取属性的get方法名
                    Method method = record.getClass().getMethod(methodName);
                    Object invoke = method.invoke(record);//获取属性值
                    rowNew.createCell(i1).setCellValue(invoke.toString());
                }
            }
        }
        //文件生成
        long currTime = System.currentTimeMillis();
        OutputStream outputStream = new FileOutputStream(FILE_GENERATE_PATH+currTime+".xls");
        wb.write(outputStream);
        outputStream.flush();
        outputStream.close();
        //七牛云环境
        Configuration cfg = new Configuration(Region.region0());
        cfg.resumableUploadAPIVersion = Configuration.ResumableUploadAPIVersion.V2;
        UploadManager uploadManager = new UploadManager(cfg);
        Auth auth = Auth.create(accessKey, secretKey);
        BucketManager bucketManager = new BucketManager(auth, cfg);
        try {
            bucketManager.delete(bucket, fileName+".xls");
        } catch (QiniuException ex) {
            //如果遇到异常，说明删除失败
            log.error(String.valueOf(ex.code()));
            log.error(ex.response.toString());
        }
        String upToken = auth.uploadToken(bucket);
        try {
            Response response = uploadManager.put(FILE_GENERATE_PATH+currTime+".xls",fileName+".xls", upToken);
            //解析上传成功的结果
        } catch (QiniuException ignored) {
        }
        boolean delete = new File(FILE_GENERATE_PATH + currTime + ".xls").delete();
        return prefix+"/"+fileName+".xls";
    }

    private static <D> String[] fieldName(Class<D> clazz) {
        Field[] declaredFields = clazz.getDeclaredFields();
        String[] fieldNames = new String[declaredFields.length];
        for (int i = 0; i < declaredFields.length; i++) {
            fieldNames[i] = declaredFields[i].getName(); //通过反射获取属性名
        }
        return fieldNames;
    }
}

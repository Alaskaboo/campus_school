package com.campus.util;

import com.campus.entity.bo.StudentAttendanceInfoBO;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.ss.usermodel.Row;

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
public class ExcelUtil {

    private static final String[] HEAD = new String[]{"学号","姓名","身份证号码","性别","宿舍信息","辅导员","邮箱","电话号码","出勤情况"};
    private static final String NGINX_PATH = "/usr/local/nginx/html/";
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
        //文件上传路径
        OutputStream outputStream = new FileOutputStream(NGINX_PATH+fileName+".xls");
        wb.write(outputStream);
        outputStream.flush();
        outputStream.close();
        return "/"+fileName+".xls";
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

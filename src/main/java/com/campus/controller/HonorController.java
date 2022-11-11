package com.campus.controller;

import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.conditions.query.LambdaQueryChainWrapper;
import com.campus.config.CodeConfig;
import com.campus.entity.*;
import com.campus.entity.vo.AuditVO;
import com.campus.entity.vo.StudentVO;
import com.campus.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.UUID;

/**
 * @Author: AlaskaBoo
 * @Date: 2022-10-27 19:58
 **/
@RestController
@RequestMapping("/api/honor")
@Transactional
public class HonorController {
    @Autowired
    private HonorFileService honorFileService;
    @Autowired
    private StudentService studentService;
    @Autowired
    private HonorStudentService honorStudentService;
    @Autowired
    private HonorService honorService;
    @Autowired
    private FileService fileService;
    @Autowired
    private UploadService uploadService;


    @Value("${qiniu.prefix}")
    private String prefix;

    /**
     * 添加荣誉
     *
     * @param id
     * @param honor
     * @return
     */
    @PostMapping("/{id}")
    public ResultBody saveHonor(@PathVariable("id") Long id, @RequestBody Honor honor) {
        //1.保存荣誉
        honor.setUploadTime(new Date());
        honorService.save(honor);
        //2.获取用户的id
        HonorStudent honorStudent = new HonorStudent();
        honorStudent.setHonorId(Long.valueOf(honor.getId()));
        honorStudent.setStudentId(id);
        //3.写入数据库
        honorStudentService.save(honorStudent);
        return ResultBody.ok().data("honorStudent", honorStudent).data("honor", honor);
    }

    /**
     * 根据学生查询荣誉
     *
     * @param id
     * @return
     */
    @GetMapping("/student/{id}")
    public ResultBody selectTeacherById(@PathVariable Long id) {
        //1.获取学生信息
        Student studentInfo = studentService.getById(id);
        if ((studentInfo == null)) {
            return ResultBody.error().message(CodeConfig.QUERY_FAIL.message);
        }
        //2.获取学生荣誉
        List<Honor> honorList = honorService.list(new QueryWrapper<Honor>().inSql("id", "select honor_id from t_honor_student where student_id=" + studentInfo.getId()));
        honorList.forEach(honor -> {
            List<File> fileList = fileService.list(new QueryWrapper<File>().inSql("id", "select file_id  from t_honor_file where honor_id=" + honor.getId()));
            honor.setFileList(fileList);
        });

        studentInfo.setHonorList(honorList);
        return ResultBody.ok().data("studentInfo", studentInfo);
    }

    /**
     * 修改荣誉
     *
     * @param honor
     * @return
     */
    @PutMapping("/{id}")
    public ResultBody updateHonor(@RequestBody Honor honor) {
        if (honor.getId() != null) {
            honor.setUpdateTime(new Date());
            honorService.updateById(honor);
        } else {
            return ResultBody.error(CodeConfig.ERROR_Information);
        }
        return ResultBody.ok().data("honor", honor);
    }

    /**
     * 荣誉上传
     *
     * @param id
     * @param multipartFile
     * @param remark
     * @return
     */
    @PostMapping("/upload/{id}")
    public ResultBody upload(@PathVariable Long id, @RequestParam("file") MultipartFile multipartFile, String remark) {
        //获取原始文件名
        String originalFilename = multipartFile.getOriginalFilename();
        int lastIndexOf = originalFilename.lastIndexOf(".");
        long fileSize = multipartFile.getSize();
        //获取文件后缀
        String suffix = originalFilename.substring(lastIndexOf + 1);
        //使用UUID随机产生文件名称，防止同名文件覆盖
        String uuid = UUID.randomUUID().toString();
        String fileName = uuid + "." + suffix;
        try {
            uploadService.upload2Qiniu(multipartFile.getBytes(), fileName);
            String url = prefix + "/" + fileName;
            com.campus.entity.File file = new File();
            //数据落库
            file.setUuidName(uuid);
            file.setUploadTime(new Date());
            file.setOldFilename(originalFilename);
            file.setNewFilename(fileName);
            file.setSize(fileSize);
            file.setPath(url);
            file.setType(suffix);
            file.setRemark(remark);
            fileService.save(file);

            File fileInfo = fileService.lambdaQuery().in(File::getUuidName, uuid).one();
            HonorFile honorFile = new HonorFile();
            honorFile.setFileId(Long.valueOf(fileInfo.getId()));
            honorFile.setHonorId(id);
            honorFileService.save(honorFile);

            return ResultBody.ok().data("url", url).data("honorFile", honorFile).message(CodeConfig.PIC_UPLOAD_SUCCESS.message);
        } catch (Exception e) {
            e.printStackTrace();
            //图片上传失败
            return ResultBody.error().message(CodeConfig.PIC_UPLOAD_FAIL.message);
        }

    }

    /**
     * 删除荣誉图片
     *
     * @param fileName
     * @return
     */
    @DeleteMapping("/delete/{id}")
    public ResultBody deleteImg(@PathVariable Long id, @RequestParam("file") String[] fileName) {

        try {
            File fileInfo = fileService.lambdaQuery().in(File::getNewFilename, fileName).one();
            honorFileService.remove(new QueryWrapper<HonorFile>().in("honor_id", id).in("file_id", fileInfo.getId()));
            fileService.remove(new QueryWrapper<File>().in("new_filename", fileName));
            uploadService.deleteFileFromQiniu(fileName);
        } catch (Exception e) {
            e.printStackTrace();
            //图片删除失败
            return ResultBody.error().message(CodeConfig.PIC_DELETE_FAIL.message);
        }
        return ResultBody.ok().data("url", prefix + "/" + fileName).message(CodeConfig.PIC_DELETE_FAIL.message);
    }

    /**
     * 文件审核
     *
     * @param id
     * @param isShow
     * @return
     */
    @PutMapping("/updateIsShow/{id}/isShow={isShow}")
    public ResultBody uploadQuery(@PathVariable(value = "id") Integer id, @PathVariable(value = "isShow") Integer isShow) {
        File file = fileService.getById(id);
        if (file == null) {
            return ResultBody.error(CodeConfig.QUERY_FAIL).message(CodeConfig.QUERY_FAIL.message);
        }
        file.setIsShow(isShow);
        fileService.saveOrUpdate(file);
        return ResultBody.ok().message(CodeConfig.PIC_HAVE_QUEUE.message);
    }

    /**
     * 查询审核通过文件
     * @return
     */
    @GetMapping("/fileAuditPass")
    public ResultBody fileAuditPass(){
        List<File> fileList = fileService.lambdaQuery().eq(File::getIsShow, 1).list();
        List<AuditVO> list = new ArrayList<>();
        fileList.forEach(file1 -> {
            AuditVO auditVO = new AuditVO();
            BeanUtil.copyProperties(file1, auditVO);
            list.add(auditVO);
        });
        return ResultBody.ok().data("fileList",list);
    }



}

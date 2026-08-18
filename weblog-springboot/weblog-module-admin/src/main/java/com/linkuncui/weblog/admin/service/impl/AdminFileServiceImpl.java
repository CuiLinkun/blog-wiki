package com.linkuncui.weblog.admin.service.impl;

import com.linkuncui.weblog.admin.model.vo.file.UploadFileRspVO;
import com.linkuncui.weblog.admin.model.vo.user.FindUserInfoRspVO;
import com.linkuncui.weblog.admin.model.vo.user.UpdateAdminUserPasswordReqVO;
import com.linkuncui.weblog.admin.service.AdminFileService;
import com.linkuncui.weblog.admin.service.AdminUserService;
import com.linkuncui.weblog.admin.utils.MinioUtil;
import com.linkuncui.weblog.common.domain.mapper.UserMapper;
import com.linkuncui.weblog.common.enums.ResponseCodeEnum;
import com.linkuncui.weblog.common.exception.BizException;
import com.linkuncui.weblog.common.utils.Response;
import io.minio.MinioClient;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

/**
 * @author: 崔林坤
 * @url: github.com/linkuncui
 * @date: 2023-09-15 14:03
 * @description: 文件上传
 **/
@Service
@Slf4j
public class AdminFileServiceImpl implements AdminFileService {

    @Autowired
    private MinioUtil minioUtil;

    /**
     * 上传文件
     *
     * @param file
     * @return
     */
    @Override
    public Response uploadFile(MultipartFile file) {
        try {
            // 上传文件
            String url = minioUtil.uploadFile(file);

            // 构建成功返参，将图片的访问链接返回
            return Response.success(UploadFileRspVO.builder().url(url).build());
        } catch (Exception e) {
            log.error("==> 上传文件至 Minio 错误: ", e);
            // 手动抛出业务异常，提示 “文件上传失败”
            throw new BizException(ResponseCodeEnum.FILE_UPLOAD_FAILED);
        }
    }
}

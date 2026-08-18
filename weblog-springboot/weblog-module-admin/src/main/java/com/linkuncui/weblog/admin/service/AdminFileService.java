package com.linkuncui.weblog.admin.service;

import com.linkuncui.weblog.admin.model.vo.user.UpdateAdminUserPasswordReqVO;
import com.linkuncui.weblog.common.utils.Response;
import org.springframework.web.multipart.MultipartFile;

/**
 * @author: 崔林坤
 * @url: github.com/linkuncui
 * @date: 2023-09-15 14:03
 * @description: TODO
 **/
public interface AdminFileService {
    /**
     * 上传文件
     * @param file
     * @return
     */
    Response uploadFile(MultipartFile file);
}

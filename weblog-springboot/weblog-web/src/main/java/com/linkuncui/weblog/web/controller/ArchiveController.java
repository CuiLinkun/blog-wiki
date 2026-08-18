package com.linkuncui.weblog.web.controller;

import com.linkuncui.weblog.common.aspect.ApiOperationLog;
import com.linkuncui.weblog.common.utils.Response;
import com.linkuncui.weblog.web.model.vo.archive.FindArchiveArticlePageListReqVO;
import com.linkuncui.weblog.web.service.ArchiveService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

/**
 * @author: 崔林坤
 * @url: github.com/linkuncui
 * @date: 2023-09-15 14:01
 * @description: 文章归档
 **/
@RestController
@Api(tags = "文章归档")
public class ArchiveController {

    @Autowired
    private ArchiveService archiveService;

    @PostMapping("/archive/list")
    @ApiOperation(value = "获取文章归档分页数据")
    @ApiOperationLog(description = "获取文章归档分页数据")
    public Response findArchivePageList(@RequestBody @Validated FindArchiveArticlePageListReqVO findArchiveArticlePageListReqVO) {
        return archiveService.findArchivePageList(findArchiveArticlePageListReqVO);
    }

}

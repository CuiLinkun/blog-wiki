package com.linkuncui.weblog.web.model.vo.archive;

import com.linkuncui.weblog.common.model.BasePageQuery;
import io.swagger.annotations.ApiModel;
import lombok.Builder;
import lombok.Data;

/**
 * @author: 崔林坤
 * @url: github.com/linkuncui
 * @date: 2023-09-15 14:07
 * @description: 文章归档
 **/
@Data
@Builder
@ApiModel(value = "文章归档分页 VO")
public class FindArchiveArticlePageListReqVO extends BasePageQuery {
}

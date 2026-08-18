package com.linkuncui.weblog.admin.convert;

import com.linkuncui.weblog.admin.model.vo.article.FindArticleDetailRspVO;
import com.linkuncui.weblog.common.domain.dos.ArticleDO;
import org.mapstruct.Mapper;
import org.mapstruct.factory.Mappers;

/**
 * @author: 崔林坤
 * @url: github.com/linkuncui
 * @date: 2023/10/8 14:57
 * @description: 文章详情转换
 **/
@Mapper
public interface ArticleDetailConvert {
    /**
     * 初始化 convert 实例
     */
    ArticleDetailConvert INSTANCE = Mappers.getMapper(ArticleDetailConvert.class);

    /**
     * 将 DO 转化为 VO
     * @param bean
     * @return
     */
    FindArticleDetailRspVO convertDO2VO(ArticleDO bean);

}

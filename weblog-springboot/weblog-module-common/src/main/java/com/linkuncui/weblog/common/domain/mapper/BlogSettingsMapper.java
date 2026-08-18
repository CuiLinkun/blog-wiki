package com.linkuncui.weblog.common.domain.mapper;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.linkuncui.weblog.common.domain.dos.BlogSettingsDO;
import com.linkuncui.weblog.common.domain.dos.UserDO;

import java.time.LocalDateTime;

/**
 * @author: 崔林坤
 * @url: github.com/linkuncui
 * @date: 2023-08-22 17:06
 * @description: TODO
 **/
public interface BlogSettingsMapper extends BaseMapper<BlogSettingsDO> {
}

package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.common.TokenUserResolver;
import com.zyufl.backend.entity.BrowseLog;
import com.zyufl.backend.service.BrowseLogService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@RestController
public class BrowseLogController {

    private final BrowseLogService browseLogService;
    private final TokenUserResolver tokenUserResolver;

    public BrowseLogController(BrowseLogService browseLogService,
                               TokenUserResolver tokenUserResolver) {
        this.browseLogService = browseLogService;
        this.tokenUserResolver = tokenUserResolver;
    }

    /**
     * 记录一次浏览。门户接口允许游客访问，
     * 已登录用户从可选 token 中解析出 userId，未登录则记为匿名访问。
     */
    @PostMapping("/portal/browse-log")
    public Result<Void> log(@RequestBody BrowseLog browseLog, HttpServletRequest request) {
        browseLog.setId(null);
        browseLog.setUserId(tokenUserResolver.resolve(request));
        if (browseLog.getCreateTime() == null) {
            browseLog.setCreateTime(LocalDateTime.now());
        }
        browseLogService.save(browseLog);
        return Result.success();
    }

    @GetMapping("/admin/browse-log/page")
    public Result<Page<BrowseLog>> page(@RequestParam(defaultValue = "1") long current,
                                        @RequestParam(defaultValue = "10") long size) {
        return Result.success(browseLogService.page(new Page<>(current, size),
                new QueryWrapper<BrowseLog>().orderByDesc("id")));
    }

    @GetMapping("/admin/browse-log/type-count")
    public Result<List<Map<String, Object>>> typeCount() {
        QueryWrapper<BrowseLog> wrapper = new QueryWrapper<>();
        wrapper.select("target_type AS targetType, count(*) AS count")
                .groupBy("target_type");
        return Result.success(browseLogService.listMaps(wrapper));
    }
}

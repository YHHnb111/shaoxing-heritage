package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.common.TokenUserResolver;
import com.zyufl.backend.entity.BrowseLog;
import com.zyufl.backend.entity.Heritage;
import com.zyufl.backend.service.BrowseLogService;
import com.zyufl.backend.service.HeritageService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

/**
 * 非遗项目个性化推荐。
 * 规则：取当前用户最近浏览过的非遗项目所属分类，在同分类中挑选未浏览过、浏览量最高的项目；
 * 未登录或没有浏览记录时，退化为按浏览量排序的热门推荐。
 */
@RestController
public class RecommendController {

    /** browse_log 中 target_type = 1 表示非遗项目 */
    private static final int TARGET_HERITAGE = 1;

    private final HeritageService heritageService;
    private final BrowseLogService browseLogService;
    private final TokenUserResolver tokenUserResolver;

    public RecommendController(HeritageService heritageService,
                               BrowseLogService browseLogService,
                               TokenUserResolver tokenUserResolver) {
        this.heritageService = heritageService;
        this.browseLogService = browseLogService;
        this.tokenUserResolver = tokenUserResolver;
    }

    @GetMapping("/portal/recommend/heritage")
    public Result<Map<String, Object>> recommendHeritage(@RequestParam(defaultValue = "4") int size,
                                                         HttpServletRequest request) {
        int limit = Math.min(Math.max(size, 1), 12);
        Long userId = tokenUserResolver.resolve(request);

        List<Long> viewedIds = new ArrayList<>();
        List<Long> categoryIds = new ArrayList<>();

        if (userId != null) {
            List<BrowseLog> logs = browseLogService.list(new LambdaQueryWrapper<BrowseLog>()
                    .eq(BrowseLog::getUserId, userId)
                    .eq(BrowseLog::getTargetType, TARGET_HERITAGE)
                    .orderByDesc(BrowseLog::getId)
                    .last("LIMIT 30"));
            viewedIds = logs.stream()
                    .map(BrowseLog::getTargetId)
                    .filter(Objects::nonNull)
                    .distinct()
                    .collect(Collectors.toList());
            if (!viewedIds.isEmpty()) {
                categoryIds = heritageService.listByIds(viewedIds).stream()
                        .map(Heritage::getCategoryId)
                        .filter(Objects::nonNull)
                        .distinct()
                        .collect(Collectors.toList());
            }
        }

        boolean personalized = !categoryIds.isEmpty();
        List<Heritage> result = new ArrayList<>();

        if (personalized) {
            result = heritageService.list(new LambdaQueryWrapper<Heritage>()
                    .eq(Heritage::getStatus, 1)
                    .in(Heritage::getCategoryId, categoryIds)
                    .notIn(!viewedIds.isEmpty(), Heritage::getId, viewedIds)
                    .orderByDesc(Heritage::getViewCount)
                    .last("LIMIT " + limit));
        }

        // 数量不足时用热门项目补齐
        if (result.size() < limit) {
            List<Long> exclude = new ArrayList<>(viewedIds);
            result.forEach(h -> exclude.add(h.getId()));
            result.addAll(heritageService.list(new LambdaQueryWrapper<Heritage>()
                    .eq(Heritage::getStatus, 1)
                    .notIn(!exclude.isEmpty(), Heritage::getId, exclude)
                    .orderByDesc(Heritage::getViewCount)
                    .last("LIMIT " + (limit - result.size()))));
        }

        Map<String, Object> data = new HashMap<>();
        data.put("strategy", personalized ? "personalized" : "hot");
        data.put("label", personalized ? "根据你的浏览记录推荐" : "大家都在看的热门项目");
        data.put("list", result);
        return Result.success(data);
    }
}

package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.entity.Activity;
import com.zyufl.backend.entity.Heritage;
import com.zyufl.backend.entity.Inheritor;
import com.zyufl.backend.entity.Product;
import com.zyufl.backend.entity.Video;
import com.zyufl.backend.service.ActivityService;
import com.zyufl.backend.service.HeritageService;
import com.zyufl.backend.service.InheritorService;
import com.zyufl.backend.service.ProductService;
import com.zyufl.backend.service.VideoService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * 门户站内全局搜索：一次检索非遗项目、传承人、活动、商品、影像。
 */
@RestController
public class GlobalSearchController {

    private final HeritageService heritageService;
    private final InheritorService inheritorService;
    private final ActivityService activityService;
    private final ProductService productService;
    private final VideoService videoService;

    public GlobalSearchController(HeritageService heritageService,
                                  InheritorService inheritorService,
                                  ActivityService activityService,
                                  ProductService productService,
                                  VideoService videoService) {
        this.heritageService = heritageService;
        this.inheritorService = inheritorService;
        this.activityService = activityService;
        this.productService = productService;
        this.videoService = videoService;
    }

    @GetMapping("/portal/search")
    public Result<Map<String, Object>> search(@RequestParam String keyword,
                                              @RequestParam(defaultValue = "5") int size) {
        String kw = keyword == null ? "" : keyword.trim();
        int limit = Math.min(Math.max(size, 1), 20);

        Map<String, Object> data = new LinkedHashMap<>();
        if (kw.isEmpty()) {
            data.put("keyword", kw);
            data.put("total", 0);
            data.put("heritage", Collections.emptyList());
            data.put("inheritor", Collections.emptyList());
            data.put("activity", Collections.emptyList());
            data.put("product", Collections.emptyList());
            data.put("video", Collections.emptyList());
            return Result.success(data);
        }

        var heritage = heritageService.list(new LambdaQueryWrapper<Heritage>()
                .eq(Heritage::getStatus, 1)
                .and(w -> w.like(Heritage::getName, kw).or().like(Heritage::getDescription, kw))
                .orderByDesc(Heritage::getViewCount)
                .last("LIMIT " + limit));

        var inheritor = inheritorService.list(new LambdaQueryWrapper<Inheritor>()
                .like(Inheritor::getName, kw)
                .last("LIMIT " + limit));

        var activity = activityService.list(new LambdaQueryWrapper<Activity>()
                .like(Activity::getTitle, kw)
                .orderByDesc(Activity::getId)
                .last("LIMIT " + limit));

        var product = productService.list(new LambdaQueryWrapper<Product>()
                .like(Product::getName, kw)
                .orderByDesc(Product::getId)
                .last("LIMIT " + limit));

        var video = videoService.list(new LambdaQueryWrapper<Video>()
                .like(Video::getTitle, kw)
                .orderByDesc(Video::getId)
                .last("LIMIT " + limit));

        data.put("keyword", kw);
        data.put("total", heritage.size() + inheritor.size() + activity.size()
                + product.size() + video.size());
        data.put("heritage", heritage);
        data.put("inheritor", inheritor);
        data.put("activity", activity);
        data.put("product", product);
        data.put("video", video);
        return Result.success(data);
    }
}

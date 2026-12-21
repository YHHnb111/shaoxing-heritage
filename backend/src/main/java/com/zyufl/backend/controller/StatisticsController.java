package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.entity.BrowseLog;
import com.zyufl.backend.entity.Category;
import com.zyufl.backend.entity.Heritage;
import com.zyufl.backend.entity.Orders;
import com.zyufl.backend.mapper.UserMapper;
import com.zyufl.backend.service.*;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/admin/statistics")
public class StatisticsController {

    private final HeritageService heritageService;
    private final InheritorService inheritorService;
    private final ActivityService activityService;
    private final ProductService productService;
    private final OrdersService ordersService;
    private final VideoService videoService;
    private final ConsultationService consultationService;
    private final CategoryService categoryService;
    private final BrowseLogService browseLogService;
    private final UserMapper userMapper;

    public StatisticsController(HeritageService heritageService,
                                InheritorService inheritorService,
                                ActivityService activityService,
                                ProductService productService,
                                OrdersService ordersService,
                                VideoService videoService,
                                ConsultationService consultationService,
                                CategoryService categoryService,
                                BrowseLogService browseLogService,
                                UserMapper userMapper) {
        this.heritageService = heritageService;
        this.inheritorService = inheritorService;
        this.activityService = activityService;
        this.productService = productService;
        this.ordersService = ordersService;
        this.videoService = videoService;
        this.consultationService = consultationService;
        this.categoryService = categoryService;
        this.browseLogService = browseLogService;
        this.userMapper = userMapper;
    }

    /** 总览数据 */
    @GetMapping("/overview")
    public Result<Map<String, Object>> overview() {
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("heritageCount", heritageService.count());
        map.put("inheritorCount", inheritorService.count());
        map.put("activityCount", activityService.count());
        map.put("productCount", productService.count());
        map.put("orderCount", ordersService.count());
        map.put("userCount", userMapper.selectCount(null));
        map.put("videoCount", videoService.count());
        map.put("consultationCount", consultationService.count());
        return Result.success(map);
    }

    /** 非遗项目按分类占比 */
    @GetMapping("/heritage-category")
    public Result<List<Map<String, Object>>> heritageCategory() {
        QueryWrapper<Heritage> wrapper = new QueryWrapper<>();
        wrapper.select("category_id AS categoryId, count(*) AS count")
                .groupBy("category_id");
        List<Map<String, Object>> raw = heritageService.listMaps(wrapper);

        Map<Long, String> nameMap = categoryService.list().stream()
                .collect(Collectors.toMap(Category::getId, Category::getName));

        List<Map<String, Object>> result = new ArrayList<>();
        for (Map<String, Object> row : raw) {
            Long categoryId = toLong(row.get("categoryId"));
            Map<String, Object> item = new HashMap<>();
            item.put("name", nameMap.getOrDefault(categoryId, "未分类"));
            item.put("count", toLong(row.get("count")));
            result.add(item);
        }
        return Result.success(result);
    }

    /** 订单状态分布 */
    @GetMapping("/order-status")
    public Result<List<Map<String, Object>>> orderStatus() {
        QueryWrapper<Orders> wrapper = new QueryWrapper<>();
        wrapper.select("status, count(*) AS count").groupBy("status");
        List<Map<String, Object>> raw = ordersService.listMaps(wrapper);

        List<Map<String, Object>> result = new ArrayList<>();
        for (Map<String, Object> row : raw) {
            Map<String, Object> item = new HashMap<>();
            item.put("status", toLong(row.get("status")));
            item.put("count", toLong(row.get("count")));
            result.add(item);
        }
        return Result.success(result);
    }

    /** 近7天订单趋势 */
    @GetMapping("/order-trend")
    public Result<List<Map<String, Object>>> orderTrend() {
        LocalDate start = LocalDate.now().minusDays(6);
        QueryWrapper<Orders> wrapper = new QueryWrapper<>();
        wrapper.select("DATE(create_time) AS date, count(*) AS count")
                .ge("create_time", start.atStartOfDay())
                .groupBy("DATE(create_time)");
        List<Map<String, Object>> raw = ordersService.listMaps(wrapper);

        Map<String, Long> countMap = new HashMap<>();
        for (Map<String, Object> row : raw) {
            Object dateObj = row.get("date");
            if (dateObj != null) {
                countMap.put(dateObj.toString(), toLong(row.get("count")));
            }
        }

        List<Map<String, Object>> result = new ArrayList<>();
        for (int i = 0; i < 7; i++) {
            LocalDate date = start.plusDays(i);
            Map<String, Object> item = new HashMap<>();
            item.put("date", date.toString());
            item.put("count", countMap.getOrDefault(date.toString(), 0L));
            result.add(item);
        }
        return Result.success(result);
    }

    /** 非遗项目浏览量 Top5 */
    @GetMapping("/heritage-top")
    public Result<List<Map<String, Object>>> heritageTop() {
        List<Heritage> list = heritageService.list(new LambdaQueryWrapper<Heritage>()
                .eq(Heritage::getStatus, 1)
                .orderByDesc(Heritage::getViewCount)
                .last("LIMIT 5"));

        List<Map<String, Object>> result = new ArrayList<>();
        for (Heritage h : list) {
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("name", h.getName());
            item.put("viewCount", h.getViewCount() == null ? 0L : h.getViewCount());
            result.add(item);
        }
        return Result.success(result);
    }

    /** 非遗项目按名录级别分布 */
    @GetMapping("/heritage-level")
    public Result<List<Map<String, Object>>> heritageLevel() {
        QueryWrapper<Heritage> wrapper = new QueryWrapper<>();
        wrapper.select("level, count(*) AS count")
                .eq("status", 1)
                .groupBy("level");
        List<Map<String, Object>> raw = heritageService.listMaps(wrapper);

        List<Map<String, Object>> result = new ArrayList<>();
        for (Map<String, Object> row : raw) {
            Map<String, Object> item = new LinkedHashMap<>();
            Object level = row.get("level");
            item.put("name", level == null ? "未标注" : level.toString());
            item.put("count", toLong(row.get("count")));
            result.add(item);
        }
        return Result.success(result);
    }

    /** 浏览记录按对象类型分布 */
    @GetMapping("/browse-type")
    public Result<List<Map<String, Object>>> browseType() {
        QueryWrapper<BrowseLog> wrapper = new QueryWrapper<>();
        wrapper.select("target_type AS targetType, count(*) AS count").groupBy("target_type");
        List<Map<String, Object>> raw = browseLogService.listMaps(wrapper);

        List<Map<String, Object>> result = new ArrayList<>();
        for (Map<String, Object> row : raw) {
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("type", toLong(row.get("targetType")));
            item.put("count", toLong(row.get("count")));
            result.add(item);
        }
        return Result.success(result);
    }

    /** 近7天浏览趋势 */
    @GetMapping("/browse-trend")
    public Result<List<Map<String, Object>>> browseTrend() {
        LocalDate start = LocalDate.now().minusDays(6);
        QueryWrapper<BrowseLog> wrapper = new QueryWrapper<>();
        wrapper.select("DATE(create_time) AS date, count(*) AS count")
                .ge("create_time", start.atStartOfDay())
                .groupBy("DATE(create_time)");
        List<Map<String, Object>> raw = browseLogService.listMaps(wrapper);

        Map<String, Long> countMap = new HashMap<>();
        for (Map<String, Object> row : raw) {
            Object dateObj = row.get("date");
            if (dateObj != null) {
                countMap.put(dateObj.toString(), toLong(row.get("count")));
            }
        }

        List<Map<String, Object>> result = new ArrayList<>();
        for (int i = 0; i < 7; i++) {
            LocalDate date = start.plusDays(i);
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("date", date.toString());
            item.put("count", countMap.getOrDefault(date.toString(), 0L));
            result.add(item);
        }
        return Result.success(result);
    }

    private Long toLong(Object obj) {
        if (obj == null) {
            return 0L;
        }
        if (obj instanceof Number) {
            return ((Number) obj).longValue();
        }
        return Long.parseLong(obj.toString());
    }
}

package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.entity.Activity;
import com.zyufl.backend.service.ActivityService;
import org.springframework.web.bind.annotation.*;

@RestController
public class ActivityController {

    private final ActivityService activityService;

    public ActivityController(ActivityService activityService) {
        this.activityService = activityService;
    }

    // ==================== 管理端 ====================

    @GetMapping("/admin/activity/page")
    public Result<Page<Activity>> page(@RequestParam(defaultValue = "1") long current,
                                       @RequestParam(defaultValue = "10") long size,
                                       @RequestParam(required = false) String title) {
        LambdaQueryWrapper<Activity> wrapper = new LambdaQueryWrapper<Activity>()
                .like(title != null && !title.isBlank(), Activity::getTitle, title)
                .orderByDesc(Activity::getId);
        return Result.success(activityService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/admin/activity/{id}")
    public Result<Activity> detail(@PathVariable Long id) {
        return Result.success(activityService.getById(id));
    }

    @PostMapping("/admin/activity")
    public Result<Void> save(@RequestBody Activity activity) {
        if (activity.getSignedCount() == null) {
            activity.setSignedCount(0);
        }
        if (activity.getStatus() == null) {
            activity.setStatus(1);
        }
        activityService.save(activity);
        return Result.success();
    }

    @PutMapping("/admin/activity")
    public Result<Void> update(@RequestBody Activity activity) {
        activityService.updateById(activity);
        return Result.success();
    }

    @DeleteMapping("/admin/activity/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        activityService.removeById(id);
        return Result.success();
    }

    // ==================== 门户（公开） ====================

    @GetMapping("/portal/activity/page")
    public Result<Page<Activity>> portalPage(@RequestParam(defaultValue = "1") long current,
                                             @RequestParam(defaultValue = "10") long size,
                                             @RequestParam(required = false) String title) {
        LambdaQueryWrapper<Activity> wrapper = new LambdaQueryWrapper<Activity>()
                .eq(Activity::getStatus, 1)
                .like(title != null && !title.isBlank(), Activity::getTitle, title)
                .orderByDesc(Activity::getId);
        return Result.success(activityService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/portal/activity/{id}")
    public Result<Activity> portalDetail(@PathVariable Long id) {
        return Result.success(activityService.getById(id));
    }
}

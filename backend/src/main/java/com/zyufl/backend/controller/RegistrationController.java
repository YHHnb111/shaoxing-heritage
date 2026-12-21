package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.common.UserContext;
import com.zyufl.backend.entity.Activity;
import com.zyufl.backend.entity.ActivityRegistration;
import com.zyufl.backend.exception.BusinessException;
import com.zyufl.backend.service.ActivityRegistrationService;
import com.zyufl.backend.service.ActivityService;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;

@RestController
public class RegistrationController {

    private final ActivityRegistrationService registrationService;
    private final ActivityService activityService;

    public RegistrationController(ActivityRegistrationService registrationService,
                                  ActivityService activityService) {
        this.registrationService = registrationService;
        this.activityService = activityService;
    }

    // ==================== 用户端 ====================

    @PostMapping("/app/registration/{activityId}")
    public Result<Void> register(@PathVariable Long activityId) {
        Long userId = UserContext.getUserId();
        Activity activity = activityService.getById(activityId);
        if (activity == null || activity.getStatus() != 1) {
            throw new BusinessException("活动不存在或未开放报名");
        }
        Long exists = registrationService.count(new LambdaQueryWrapper<ActivityRegistration>()
                .eq(ActivityRegistration::getActivityId, activityId)
                .eq(ActivityRegistration::getUserId, userId)
                .ne(ActivityRegistration::getStatus, 3));
        if (exists > 0) {
            throw new BusinessException("您已报名该活动，请勿重复报名");
        }
        if (activity.getSignupDeadline() != null && LocalDateTime.now().isAfter(activity.getSignupDeadline())) {
            throw new BusinessException("该活动报名已截止");
        }
        if (activity.getMaxCount() > 0 && activity.getSignedCount() >= activity.getMaxCount()) {
            throw new BusinessException("活动报名人数已满");
        }
        ActivityRegistration registration = new ActivityRegistration();
        registration.setActivityId(activityId);
        registration.setUserId(userId);
        registration.setStatus(0);
        registrationService.save(registration);

        activityService.update(new LambdaUpdateWrapper<Activity>()
                .eq(Activity::getId, activityId)
                .setSql("signed_count = signed_count + 1"));
        return Result.success();
    }

    @GetMapping("/app/registration/my")
    public Result<List<ActivityRegistration>> myRegistrations() {
        return Result.success(registrationService.list(new LambdaQueryWrapper<ActivityRegistration>()
                .eq(ActivityRegistration::getUserId, UserContext.getUserId())
                .orderByDesc(ActivityRegistration::getId)));
    }

    @PutMapping("/app/registration/cancel/{id}")
    public Result<Void> cancel(@PathVariable Long id) {
        ActivityRegistration registration = registrationService.getById(id);
        if (registration == null
                || !registration.getUserId().equals(UserContext.getUserId())) {
            throw new BusinessException("报名记录不存在");
        }
        if (registration.getStatus() == 3) {
            throw new BusinessException("该报名已取消");
        }
        Integer oldStatus = registration.getStatus();
        registration.setStatus(3);
        registrationService.updateById(registration);
        if (oldStatus != 2) {
            activityService.update(new LambdaUpdateWrapper<Activity>()
                    .eq(Activity::getId, registration.getActivityId())
                    .setSql("signed_count = signed_count - 1"));
        }
        return Result.success();
    }

    // ==================== 管理端 ====================

    @GetMapping("/admin/registration/page")
    public Result<?> page(@RequestParam(defaultValue = "1") long current,
                          @RequestParam(defaultValue = "10") long size,
                          @RequestParam(required = false) Long activityId,
                          @RequestParam(required = false) Integer status) {
        LambdaQueryWrapper<ActivityRegistration> wrapper = new LambdaQueryWrapper<ActivityRegistration>()
                .eq(activityId != null, ActivityRegistration::getActivityId, activityId)
                .eq(status != null, ActivityRegistration::getStatus, status)
                .orderByDesc(ActivityRegistration::getId);
        return Result.success(registrationService.page(
                new com.baomidou.mybatisplus.extension.plugins.pagination.Page<>(current, size), wrapper));
    }

    @PutMapping("/admin/registration/audit/{id}/{status}")
    public Result<Void> audit(@PathVariable Long id, @PathVariable Integer status) {
        if (status != 1 && status != 2) {
            throw new BusinessException("审核状态不合法");
        }
        ActivityRegistration registration = registrationService.getById(id);
        if (registration == null) {
            throw new BusinessException("报名记录不存在");
        }
        Integer oldStatus = registration.getStatus();
        registration.setStatus(status);
        registrationService.updateById(registration);
        if (oldStatus == 0 && status == 2) {
            activityService.update(new LambdaUpdateWrapper<Activity>()
                    .eq(Activity::getId, registration.getActivityId())
                    .setSql("signed_count = signed_count - 1"));
        }
        return Result.success();
    }
}

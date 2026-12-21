package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.common.UserContext;
import com.zyufl.backend.entity.Consultation;
import com.zyufl.backend.service.ConsultationService;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;

@RestController
public class ConsultationController {

    private final ConsultationService consultationService;

    public ConsultationController(ConsultationService consultationService) {
        this.consultationService = consultationService;
    }

    // ==================== 用户端 ====================

    @PostMapping("/app/consultation")
    public Result<Void> add(@RequestBody Consultation consultation) {
        consultation.setUserId(UserContext.getUserId());
        consultation.setStatus(0);
        consultationService.save(consultation);
        return Result.success();
    }

    @GetMapping("/app/consultation/my")
    public Result<List<Consultation>> my() {
        return Result.success(consultationService.list(new LambdaQueryWrapper<Consultation>()
                .eq(Consultation::getUserId, UserContext.getUserId())
                .orderByDesc(Consultation::getId)));
    }

    // ==================== 管理端 ====================

    @GetMapping("/admin/consultation/page")
    public Result<Page<Consultation>> page(@RequestParam(defaultValue = "1") long current,
                                           @RequestParam(defaultValue = "10") long size,
                                           @RequestParam(required = false) Integer status) {
        LambdaQueryWrapper<Consultation> wrapper = new LambdaQueryWrapper<Consultation>()
                .eq(status != null, Consultation::getStatus, status)
                .orderByDesc(Consultation::getId);
        return Result.success(consultationService.page(new Page<>(current, size), wrapper));
    }

    @PutMapping("/admin/consultation/reply")
    public Result<Void> reply(@RequestBody Consultation param) {
        Consultation consultation = consultationService.getById(param.getId());
        if (consultation == null) {
            return Result.error("咨询记录不存在");
        }
        consultation.setReply(param.getReply());
        consultation.setReplyTime(LocalDateTime.now());
        consultation.setStatus(1);
        consultationService.updateById(consultation);
        return Result.success();
    }
}

package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.entity.Notice;
import com.zyufl.backend.service.NoticeService;
import org.springframework.web.bind.annotation.*;

@RestController
public class NoticeController {

    private final NoticeService noticeService;

    public NoticeController(NoticeService noticeService) {
        this.noticeService = noticeService;
    }

    // ==================== 管理端 ====================

    @GetMapping("/admin/notice/page")
    public Result<Page<Notice>> page(@RequestParam(defaultValue = "1") long current,
                                     @RequestParam(defaultValue = "10") long size,
                                     @RequestParam(required = false) String title) {
        LambdaQueryWrapper<Notice> wrapper = new LambdaQueryWrapper<Notice>()
                .like(title != null && !title.isBlank(), Notice::getTitle, title)
                .orderByDesc(Notice::getId);
        return Result.success(noticeService.page(new Page<>(current, size), wrapper));
    }

    @PostMapping("/admin/notice")
    public Result<Void> save(@RequestBody Notice notice) {
        if (notice.getStatus() == null) {
            notice.setStatus(0);
        }
        noticeService.save(notice);
        return Result.success();
    }

    @PutMapping("/admin/notice")
    public Result<Void> update(@RequestBody Notice notice) {
        noticeService.updateById(notice);
        return Result.success();
    }

    @DeleteMapping("/admin/notice/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        noticeService.removeById(id);
        return Result.success();
    }

    // ==================== 门户（公开） ====================

    @GetMapping("/portal/notice/page")
    public Result<Page<Notice>> portalPage(@RequestParam(defaultValue = "1") long current,
                                           @RequestParam(defaultValue = "10") long size) {
        LambdaQueryWrapper<Notice> wrapper = new LambdaQueryWrapper<Notice>()
                .eq(Notice::getStatus, 1)
                .orderByDesc(Notice::getPublishTime);
        return Result.success(noticeService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/portal/notice/{id}")
    public Result<Notice> detail(@PathVariable Long id) {
        return Result.success(noticeService.getById(id));
    }
}

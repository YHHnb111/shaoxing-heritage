package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.entity.Video;
import com.zyufl.backend.service.VideoService;
import org.springframework.web.bind.annotation.*;

@RestController
public class VideoController {

    private final VideoService videoService;

    public VideoController(VideoService videoService) {
        this.videoService = videoService;
    }

    // ==================== 管理端 ====================

    @GetMapping("/admin/video/page")
    public Result<Page<Video>> page(@RequestParam(defaultValue = "1") long current,
                                    @RequestParam(defaultValue = "10") long size,
                                    @RequestParam(required = false) String title,
                                    @RequestParam(required = false) Long categoryId) {
        LambdaQueryWrapper<Video> wrapper = new LambdaQueryWrapper<Video>()
                .like(title != null && !title.isBlank(), Video::getTitle, title)
                .eq(categoryId != null, Video::getCategoryId, categoryId)
                .orderByDesc(Video::getId);
        return Result.success(videoService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/admin/video/{id}")
    public Result<Video> detail(@PathVariable Long id) {
        return Result.success(videoService.getById(id));
    }

    @PostMapping("/admin/video")
    public Result<Void> save(@RequestBody Video video) {
        if (video.getViewCount() == null) {
            video.setViewCount(0L);
        }
        videoService.save(video);
        return Result.success();
    }

    @PutMapping("/admin/video")
    public Result<Void> update(@RequestBody Video video) {
        videoService.updateById(video);
        return Result.success();
    }

    @DeleteMapping("/admin/video/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        videoService.removeById(id);
        return Result.success();
    }

    // ==================== 门户（公开） ====================

    @GetMapping("/portal/video/page")
    public Result<Page<Video>> portalPage(@RequestParam(defaultValue = "1") long current,
                                          @RequestParam(defaultValue = "10") long size,
                                          @RequestParam(required = false) Long categoryId) {
        LambdaQueryWrapper<Video> wrapper = new LambdaQueryWrapper<Video>()
                .eq(categoryId != null, Video::getCategoryId, categoryId)
                .orderByDesc(Video::getId);
        return Result.success(videoService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/portal/video/{id}")
    public Result<Video> portalDetail(@PathVariable Long id) {
        videoService.update(new LambdaUpdateWrapper<Video>()
                .eq(Video::getId, id)
                .setSql("view_count = view_count + 1"));
        return Result.success(videoService.getById(id));
    }
}

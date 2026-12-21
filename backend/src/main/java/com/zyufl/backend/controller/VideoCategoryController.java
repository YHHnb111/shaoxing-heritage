package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.entity.VideoCategory;
import com.zyufl.backend.service.VideoCategoryService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
public class VideoCategoryController {

    private final VideoCategoryService videoCategoryService;

    public VideoCategoryController(VideoCategoryService videoCategoryService) {
        this.videoCategoryService = videoCategoryService;
    }

    @GetMapping("/admin/video-category/list")
    public Result<List<VideoCategory>> list() {
        return Result.success(videoCategoryService.list(new LambdaQueryWrapper<VideoCategory>()
                .orderByAsc(VideoCategory::getSort)));
    }

    @PostMapping("/admin/video-category")
    public Result<Void> save(@RequestBody VideoCategory category) {
        videoCategoryService.save(category);
        return Result.success();
    }

    @PutMapping("/admin/video-category")
    public Result<Void> update(@RequestBody VideoCategory category) {
        videoCategoryService.updateById(category);
        return Result.success();
    }

    @DeleteMapping("/admin/video-category/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        videoCategoryService.removeById(id);
        return Result.success();
    }

    @GetMapping("/portal/video-category/list")
    public Result<List<VideoCategory>> portalList() {
        return Result.success(videoCategoryService.list(new LambdaQueryWrapper<VideoCategory>()
                .orderByAsc(VideoCategory::getSort)));
    }
}

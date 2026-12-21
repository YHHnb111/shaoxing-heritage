package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.entity.Heritage;
import com.zyufl.backend.service.HeritageService;
import org.springframework.web.bind.annotation.*;

@RestController
public class HeritageController {

    private final HeritageService heritageService;

    public HeritageController(HeritageService heritageService) {
        this.heritageService = heritageService;
    }

    // ==================== 管理端 ====================

    @GetMapping("/admin/heritage/page")
    public Result<Page<Heritage>> page(@RequestParam(defaultValue = "1") long current,
                                       @RequestParam(defaultValue = "10") long size,
                                       @RequestParam(required = false) String name,
                                       @RequestParam(required = false) Long categoryId,
                                       @RequestParam(required = false) String level) {
        LambdaQueryWrapper<Heritage> wrapper = new LambdaQueryWrapper<Heritage>()
                .like(name != null && !name.isBlank(), Heritage::getName, name)
                .eq(categoryId != null, Heritage::getCategoryId, categoryId)
                .eq(level != null && !level.isBlank(), Heritage::getLevel, level)
                .orderByDesc(Heritage::getId);
        return Result.success(heritageService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/admin/heritage/{id}")
    public Result<Heritage> detail(@PathVariable Long id) {
        return Result.success(heritageService.getById(id));
    }

    @PostMapping("/admin/heritage")
    public Result<Void> save(@RequestBody Heritage heritage) {
        if (heritage.getViewCount() == null) {
            heritage.setViewCount(0L);
        }
        if (heritage.getStatus() == null) {
            heritage.setStatus(1);
        }
        heritageService.save(heritage);
        return Result.success();
    }

    @PutMapping("/admin/heritage")
    public Result<Void> update(@RequestBody Heritage heritage) {
        heritageService.updateById(heritage);
        return Result.success();
    }

    @DeleteMapping("/admin/heritage/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        heritageService.removeById(id);
        return Result.success();
    }

    // ==================== 门户（公开） ====================

    @GetMapping("/portal/heritage/page")
    public Result<Page<Heritage>> portalPage(@RequestParam(defaultValue = "1") long current,
                                             @RequestParam(defaultValue = "10") long size,
                                             @RequestParam(required = false) String name,
                                             @RequestParam(required = false) Long categoryId,
                                             @RequestParam(required = false) String level,
                                             @RequestParam(required = false) String sort) {
        LambdaQueryWrapper<Heritage> wrapper = new LambdaQueryWrapper<Heritage>()
                .eq(Heritage::getStatus, 1)
                .like(name != null && !name.isBlank(), Heritage::getName, name)
                .eq(categoryId != null, Heritage::getCategoryId, categoryId)
                .eq(level != null && !level.isBlank(), Heritage::getLevel, level);
        String sortBy = sort == null ? "latest" : sort;
        switch (sortBy) {
            case "hot" -> wrapper.orderByDesc(Heritage::getViewCount);
            case "name" -> wrapper.orderByAsc(Heritage::getName);
            default -> wrapper.orderByDesc(Heritage::getId);
        }
        return Result.success(heritageService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/portal/heritage/{id}")
    public Result<Heritage> portalDetail(@PathVariable Long id) {
        heritageService.update(new LambdaUpdateWrapper<Heritage>()
                .eq(Heritage::getId, id)
                .setSql("view_count = view_count + 1"));
        return Result.success(heritageService.getById(id));
    }
}

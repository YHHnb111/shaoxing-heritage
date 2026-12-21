package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.entity.Inheritor;
import com.zyufl.backend.service.InheritorService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
public class InheritorController {

    private final InheritorService inheritorService;

    public InheritorController(InheritorService inheritorService) {
        this.inheritorService = inheritorService;
    }

    // ==================== 管理端 ====================

    @GetMapping("/admin/inheritor/page")
    public Result<Page<Inheritor>> page(@RequestParam(defaultValue = "1") long current,
                                        @RequestParam(defaultValue = "10") long size,
                                        @RequestParam(required = false) String name) {
        LambdaQueryWrapper<Inheritor> wrapper = new LambdaQueryWrapper<Inheritor>()
                .like(name != null && !name.isBlank(), Inheritor::getName, name)
                .orderByDesc(Inheritor::getId);
        return Result.success(inheritorService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/admin/inheritor/list")
    public Result<List<Inheritor>> list() {
        return Result.success(inheritorService.list());
    }

    @GetMapping("/admin/inheritor/{id}")
    public Result<Inheritor> detail(@PathVariable Long id) {
        return Result.success(inheritorService.getById(id));
    }

    @PostMapping("/admin/inheritor")
    public Result<Void> save(@RequestBody Inheritor inheritor) {
        inheritorService.save(inheritor);
        return Result.success();
    }

    @PutMapping("/admin/inheritor")
    public Result<Void> update(@RequestBody Inheritor inheritor) {
        inheritorService.updateById(inheritor);
        return Result.success();
    }

    @DeleteMapping("/admin/inheritor/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        inheritorService.removeById(id);
        return Result.success();
    }

    // ==================== 门户（公开） ====================

    @GetMapping("/portal/inheritor/page")
    public Result<Page<Inheritor>> portalPage(@RequestParam(defaultValue = "1") long current,
                                              @RequestParam(defaultValue = "10") long size,
                                              @RequestParam(required = false) String name) {
        LambdaQueryWrapper<Inheritor> wrapper = new LambdaQueryWrapper<Inheritor>()
                .like(name != null && !name.isBlank(), Inheritor::getName, name)
                .orderByDesc(Inheritor::getId);
        return Result.success(inheritorService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/portal/inheritor/{id}")
    public Result<Inheritor> portalDetail(@PathVariable Long id) {
        return Result.success(inheritorService.getById(id));
    }
}

package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.entity.Category;
import com.zyufl.backend.service.CategoryService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
public class CategoryController {

    private final CategoryService categoryService;

    public CategoryController(CategoryService categoryService) {
        this.categoryService = categoryService;
    }

    // ==================== 管理端 ====================

    @GetMapping("/admin/category/page")
    public Result<Page<Category>> page(@RequestParam(defaultValue = "1") long current,
                                       @RequestParam(defaultValue = "10") long size,
                                       @RequestParam(required = false) String name) {
        LambdaQueryWrapper<Category> wrapper = new LambdaQueryWrapper<Category>()
                .like(name != null && !name.isBlank(), Category::getName, name)
                .orderByAsc(Category::getSort);
        return Result.success(categoryService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/admin/category/list")
    public Result<List<Category>> list() {
        return Result.success(categoryService.list(new LambdaQueryWrapper<Category>()
                .orderByAsc(Category::getSort)));
    }

    @PostMapping("/admin/category")
    public Result<Void> save(@RequestBody Category category) {
        categoryService.save(category);
        return Result.success();
    }

    @PutMapping("/admin/category")
    public Result<Void> update(@RequestBody Category category) {
        categoryService.updateById(category);
        return Result.success();
    }

    @DeleteMapping("/admin/category/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        categoryService.removeById(id);
        return Result.success();
    }

    // ==================== 门户（公开） ====================

    @GetMapping("/portal/category/list")
    public Result<List<Category>> portalList() {
        return Result.success(categoryService.list(new LambdaQueryWrapper<Category>()
                .orderByAsc(Category::getSort)));
    }
}

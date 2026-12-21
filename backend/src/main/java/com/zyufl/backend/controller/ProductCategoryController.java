package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.entity.ProductCategory;
import com.zyufl.backend.service.ProductCategoryService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
public class ProductCategoryController {

    private final ProductCategoryService productCategoryService;

    public ProductCategoryController(ProductCategoryService productCategoryService) {
        this.productCategoryService = productCategoryService;
    }

    @GetMapping("/admin/product-category/list")
    public Result<List<ProductCategory>> list() {
        return Result.success(productCategoryService.list(new LambdaQueryWrapper<ProductCategory>()
                .orderByAsc(ProductCategory::getSort)));
    }

    @PostMapping("/admin/product-category")
    public Result<Void> save(@RequestBody ProductCategory category) {
        productCategoryService.save(category);
        return Result.success();
    }

    @PutMapping("/admin/product-category")
    public Result<Void> update(@RequestBody ProductCategory category) {
        productCategoryService.updateById(category);
        return Result.success();
    }

    @DeleteMapping("/admin/product-category/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        productCategoryService.removeById(id);
        return Result.success();
    }

    // ==================== 门户 ====================

    @GetMapping("/portal/product-category/list")
    public Result<List<ProductCategory>> portalList() {
        return Result.success(productCategoryService.list(new LambdaQueryWrapper<ProductCategory>()
                .orderByAsc(ProductCategory::getSort)));
    }
}

package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.entity.Shop;
import com.zyufl.backend.service.ShopService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
public class ShopController {

    private final ShopService shopService;

    public ShopController(ShopService shopService) {
        this.shopService = shopService;
    }

    @GetMapping("/admin/shop/page")
    public Result<Page<Shop>> page(@RequestParam(defaultValue = "1") long current,
                                   @RequestParam(defaultValue = "10") long size,
                                   @RequestParam(required = false) String name) {
        LambdaQueryWrapper<Shop> wrapper = new LambdaQueryWrapper<Shop>()
                .like(name != null && !name.isBlank(), Shop::getName, name)
                .orderByDesc(Shop::getId);
        return Result.success(shopService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/admin/shop/list")
    public Result<List<Shop>> list() {
        return Result.success(shopService.list());
    }

    @PostMapping("/admin/shop")
    public Result<Void> save(@RequestBody Shop shop) {
        if (shop.getStatus() == null) {
            shop.setStatus(1);
        }
        shopService.save(shop);
        return Result.success();
    }

    @PutMapping("/admin/shop")
    public Result<Void> update(@RequestBody Shop shop) {
        shopService.updateById(shop);
        return Result.success();
    }

    @DeleteMapping("/admin/shop/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        shopService.removeById(id);
        return Result.success();
    }

    // ==================== 门户 ====================

    @GetMapping("/portal/shop/list")
    public Result<List<Shop>> portalList() {
        return Result.success(shopService.list(new LambdaQueryWrapper<Shop>()
                .eq(Shop::getStatus, 1)));
    }

    @GetMapping("/portal/shop/{id}")
    public Result<Shop> portalDetail(@PathVariable Long id) {
        return Result.success(shopService.getById(id));
    }
}

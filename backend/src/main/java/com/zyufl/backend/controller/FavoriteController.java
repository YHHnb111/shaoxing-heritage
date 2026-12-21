package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.common.UserContext;
import com.zyufl.backend.entity.ProductFavorite;
import com.zyufl.backend.exception.BusinessException;
import com.zyufl.backend.service.ProductFavoriteService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/app/favorite")
public class FavoriteController {

    private final ProductFavoriteService favoriteService;

    public FavoriteController(ProductFavoriteService favoriteService) {
        this.favoriteService = favoriteService;
    }

    @GetMapping("/list")
    public Result<List<ProductFavorite>> list() {
        return Result.success(favoriteService.list(new LambdaQueryWrapper<ProductFavorite>()
                .eq(ProductFavorite::getUserId, UserContext.getUserId())
                .orderByDesc(ProductFavorite::getId)));
    }

    @GetMapping("/check/{productId}")
    public Result<Boolean> check(@PathVariable Long productId) {
        Long count = favoriteService.count(new LambdaQueryWrapper<ProductFavorite>()
                .eq(ProductFavorite::getUserId, UserContext.getUserId())
                .eq(ProductFavorite::getProductId, productId));
        return Result.success(count > 0);
    }

    @PostMapping("/{productId}")
    public Result<Void> add(@PathVariable Long productId) {
        Long userId = UserContext.getUserId();
        Long count = favoriteService.count(new LambdaQueryWrapper<ProductFavorite>()
                .eq(ProductFavorite::getUserId, userId)
                .eq(ProductFavorite::getProductId, productId));
        if (count > 0) {
            throw new BusinessException("已收藏该商品");
        }
        ProductFavorite favorite = new ProductFavorite();
        favorite.setUserId(userId);
        favorite.setProductId(productId);
        favoriteService.save(favorite);
        return Result.success();
    }

    @DeleteMapping("/{productId}")
    public Result<Void> remove(@PathVariable Long productId) {
        favoriteService.remove(new LambdaQueryWrapper<ProductFavorite>()
                .eq(ProductFavorite::getUserId, UserContext.getUserId())
                .eq(ProductFavorite::getProductId, productId));
        return Result.success();
    }
}

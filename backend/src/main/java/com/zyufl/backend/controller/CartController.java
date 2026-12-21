package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.common.UserContext;
import com.zyufl.backend.entity.Cart;
import com.zyufl.backend.exception.BusinessException;
import com.zyufl.backend.service.CartService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/app/cart")
public class CartController {

    private final CartService cartService;

    public CartController(CartService cartService) {
        this.cartService = cartService;
    }

    @GetMapping("/list")
    public Result<List<Cart>> list() {
        return Result.success(cartService.list(new LambdaQueryWrapper<Cart>()
                .eq(Cart::getUserId, UserContext.getUserId())
                .orderByDesc(Cart::getId)));
    }

    @PostMapping
    public Result<Void> add(@RequestBody Cart cart) {
        if (cart.getProductId() == null) {
            throw new BusinessException("商品不能为空");
        }
        Long userId = UserContext.getUserId();
        cart.setUserId(userId);
        if (cart.getQuantity() == null || cart.getQuantity() < 1) {
            cart.setQuantity(1);
        }
        Cart exists = cartService.getOne(new LambdaQueryWrapper<Cart>()
                .eq(Cart::getUserId, userId)
                .eq(Cart::getProductId, cart.getProductId()));
        if (exists != null) {
            exists.setQuantity(exists.getQuantity() + cart.getQuantity());
            cartService.updateById(exists);
        } else {
            cart.setSelected(1);
            cartService.save(cart);
        }
        return Result.success();
    }

    @PutMapping
    public Result<Void> update(@RequestBody Cart cart) {
        Cart db = cartService.getById(cart.getId());
        if (db == null || !db.getUserId().equals(UserContext.getUserId())) {
            throw new BusinessException("购物车记录不存在");
        }
        if (cart.getQuantity() != null) {
            db.setQuantity(cart.getQuantity());
        }
        if (cart.getSelected() != null) {
            db.setSelected(cart.getSelected());
        }
        cartService.updateById(db);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        Cart db = cartService.getById(id);
        if (db != null && db.getUserId().equals(UserContext.getUserId())) {
            cartService.removeById(id);
        }
        return Result.success();
    }
}

package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.common.UserContext;
import com.zyufl.backend.dto.OrderCreateDTO;
import com.zyufl.backend.entity.*;
import com.zyufl.backend.exception.BusinessException;
import com.zyufl.backend.service.*;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.*;

@RestController
public class OrderController {

    private final OrdersService ordersService;
    private final OrderItemService orderItemService;
    private final CartService cartService;
    private final ProductService productService;

    public OrderController(OrdersService ordersService, OrderItemService orderItemService,
                           CartService cartService, ProductService productService) {
        this.ordersService = ordersService;
        this.orderItemService = orderItemService;
        this.cartService = cartService;
        this.productService = productService;
    }

    // ==================== 用户端 ====================

    @PostMapping("/app/order/create")
    @Transactional(rollbackFor = Exception.class)
    public Result<Long> create(@RequestBody OrderCreateDTO dto) {
        Long userId = UserContext.getUserId();
        List<Cart> carts = cartService.list(new LambdaQueryWrapper<Cart>()
                .eq(Cart::getUserId, userId)
                .eq(Cart::getSelected, 1));
        if (carts.isEmpty()) {
            throw new BusinessException("请选择要结算的商品");
        }

        Orders order = new Orders();
        order.setOrderNo(generateOrderNo());
        order.setUserId(userId);
        order.setStatus(0);
        order.setShippingName(dto.getShippingName());
        order.setShippingPhone(dto.getShippingPhone());
        order.setShippingAddress(dto.getShippingAddress());
        order.setRemark(dto.getRemark());

        BigDecimal total = BigDecimal.ZERO;
        List<OrderItem> items = new ArrayList<>();
        for (Cart cart : carts) {
            Product product = productService.getById(cart.getProductId());
            if (product == null || product.getStatus() != 1) {
                throw new BusinessException("商品已下架");
            }
            if (product.getStock() < cart.getQuantity()) {
                throw new BusinessException("商品【" + product.getName() + "】库存不足");
            }
            BigDecimal itemTotal = product.getPrice().multiply(BigDecimal.valueOf(cart.getQuantity()));
            total = total.add(itemTotal);

            OrderItem item = new OrderItem();
            item.setProductId(product.getId());
            item.setProductName(product.getName());
            item.setProductImage(product.getCoverImage());
            item.setPrice(product.getPrice());
            item.setQuantity(cart.getQuantity());
            item.setTotalAmount(itemTotal);
            items.add(item);

            productService.update(new LambdaUpdateWrapper<Product>()
                    .eq(Product::getId, product.getId())
                    .setSql("stock = stock - " + cart.getQuantity())
                    .setSql("sales = sales + " + cart.getQuantity()));
        }

        order.setTotalAmount(total);
        order.setPayAmount(total);
        ordersService.save(order);

        for (OrderItem item : items) {
            item.setOrderId(order.getId());
            orderItemService.save(item);
        }

        cartService.remove(new LambdaQueryWrapper<Cart>()
                .eq(Cart::getUserId, userId)
                .eq(Cart::getSelected, 1));
        return Result.success(order.getId());
    }

    @GetMapping("/app/order/page")
    public Result<Page<Orders>> myPage(@RequestParam(defaultValue = "1") long current,
                                       @RequestParam(defaultValue = "10") long size,
                                       @RequestParam(required = false) Integer status) {
        LambdaQueryWrapper<Orders> wrapper = new LambdaQueryWrapper<Orders>()
                .eq(Orders::getUserId, UserContext.getUserId())
                .eq(status != null, Orders::getStatus, status)
                .orderByDesc(Orders::getId);
        return Result.success(ordersService.page(new Page<>(current, size), wrapper));
    }

    @GetMapping("/app/order/{id}")
    public Result<Map<String, Object>> detail(@PathVariable Long id) {
        Orders order = ordersService.getById(id);
        if (order == null || !order.getUserId().equals(UserContext.getUserId())) {
            throw new BusinessException("订单不存在");
        }
        Map<String, Object> map = new HashMap<>();
        map.put("order", order);
        map.put("items", orderItemService.list(new LambdaQueryWrapper<OrderItem>()
                .eq(OrderItem::getOrderId, id)));
        return Result.success(map);
    }

    @PutMapping("/app/order/cancel/{id}")
    @Transactional(rollbackFor = Exception.class)
    public Result<Void> cancel(@PathVariable Long id) {
        Orders order = ordersService.getById(id);
        if (order == null || !order.getUserId().equals(UserContext.getUserId())) {
            throw new BusinessException("订单不存在");
        }
        if (order.getStatus() != 0) {
            throw new BusinessException("仅待付款订单可取消");
        }
        order.setStatus(5);
        ordersService.updateById(order);
        restoreStock(id);
        return Result.success();
    }

    @PutMapping("/app/order/confirm/{id}")
    public Result<Void> confirm(@PathVariable Long id) {
        Orders order = ordersService.getById(id);
        if (order == null || !order.getUserId().equals(UserContext.getUserId())) {
            throw new BusinessException("订单不存在");
        }
        if (order.getStatus() != 2) {
            throw new BusinessException("当前状态无法确认收货");
        }
        order.setStatus(3);
        ordersService.updateById(order);
        return Result.success();
    }

    // ==================== 管理端 ====================

    @GetMapping("/admin/order/page")
    public Result<Page<Orders>> adminPage(@RequestParam(defaultValue = "1") long current,
                                          @RequestParam(defaultValue = "10") long size,
                                          @RequestParam(required = false) Integer status,
                                          @RequestParam(required = false) String orderNo) {
        LambdaQueryWrapper<Orders> wrapper = new LambdaQueryWrapper<Orders>()
                .eq(status != null, Orders::getStatus, status)
                .like(orderNo != null && !orderNo.isBlank(), Orders::getOrderNo, orderNo)
                .orderByDesc(Orders::getId);
        return Result.success(ordersService.page(new Page<>(current, size), wrapper));
    }

    @PutMapping("/admin/order/ship")
    public Result<Void> ship(@RequestBody Orders param) {
        Orders order = ordersService.getById(param.getId());
        if (order == null) {
            throw new BusinessException("订单不存在");
        }
        if (order.getStatus() != 1) {
            throw new BusinessException("仅待发货订单可发货");
        }
        order.setStatus(2);
        order.setLogisticsCompany(param.getLogisticsCompany());
        order.setLogisticsNo(param.getLogisticsNo());
        ordersService.updateById(order);
        return Result.success();
    }

    @GetMapping("/admin/order/{id}")
    public Result<Map<String, Object>> adminDetail(@PathVariable Long id) {
        Map<String, Object> map = new HashMap<>();
        map.put("order", ordersService.getById(id));
        map.put("items", orderItemService.list(new LambdaQueryWrapper<OrderItem>()
                .eq(OrderItem::getOrderId, id)));
        return Result.success(map);
    }

    // ==================== 私有方法 ====================

    private void restoreStock(Long orderId) {
        List<OrderItem> items = orderItemService.list(new LambdaQueryWrapper<OrderItem>()
                .eq(OrderItem::getOrderId, orderId));
        for (OrderItem item : items) {
            productService.update(new LambdaUpdateWrapper<Product>()
                    .eq(Product::getId, item.getProductId())
                    .setSql("stock = stock + " + item.getQuantity())
                    .setSql("sales = sales - " + item.getQuantity()));
        }
    }

    private String generateOrderNo() {
        return "FY" + System.currentTimeMillis()
                + String.format("%04d", new Random().nextInt(10000));
    }
}

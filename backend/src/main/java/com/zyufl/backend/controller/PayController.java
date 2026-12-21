package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.common.UserContext;
import com.zyufl.backend.entity.Orders;
import com.zyufl.backend.exception.BusinessException;
import com.zyufl.backend.service.OrdersService;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDateTime;

/**
 * 模拟支付：不接入真实第三方支付，点击后直接将待付款订单标记为已支付。
 * 用于毕业设计演示，保证 下单→支付→发货→收货 流程闭环。
 */
@RestController
public class PayController {

    /** payType：1=在线支付（模拟） */
    private static final int PAY_TYPE_ONLINE = 1;

    private final OrdersService ordersService;

    public PayController(OrdersService ordersService) {
        this.ordersService = ordersService;
    }

    /**
     * 模拟支付：0 待付款 -> 1 待发货，带状态条件保证幂等
     */
    @PutMapping("/app/pay/mock/{orderId}")
    public Result<Void> mockPay(@PathVariable Long orderId) {
        Orders order = ordersService.getById(orderId);
        if (order == null || !order.getUserId().equals(UserContext.getUserId())) {
            throw new BusinessException("订单不存在");
        }
        if (order.getStatus() != 0) {
            throw new BusinessException("当前订单状态不可支付");
        }
        boolean updated = ordersService.update(new LambdaUpdateWrapper<Orders>()
                .eq(Orders::getId, orderId)
                .eq(Orders::getStatus, 0)
                .set(Orders::getStatus, 1)
                .set(Orders::getPayType, PAY_TYPE_ONLINE)
                .set(Orders::getPayTime, LocalDateTime.now()));
        if (!updated) {
            throw new BusinessException("订单状态已变化，请刷新后重试");
        }
        return Result.success();
    }
}

package com.zyufl.backend.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.zyufl.backend.common.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("orders")
public class Orders extends BaseEntity {

    private String orderNo;

    private Long userId;

    private BigDecimal totalAmount;

    private BigDecimal payAmount;

    private Integer status;

    private Integer payType;

    private LocalDateTime payTime;

    private String shippingName;

    private String shippingPhone;

    private String shippingAddress;

    private String logisticsCompany;

    private String logisticsNo;

    private String remark;
}

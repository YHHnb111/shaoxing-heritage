package com.zyufl.backend.dto;

import lombok.Data;

@Data
public class OrderCreateDTO {

    private String shippingName;

    private String shippingPhone;

    private String shippingAddress;

    private String remark;
}

package com.zyufl.backend.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.zyufl.backend.common.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("shop")
public class Shop extends BaseEntity {

    private String name;

    private String logo;

    private String owner;

    private String phone;

    private String description;

    private Integer status;
}

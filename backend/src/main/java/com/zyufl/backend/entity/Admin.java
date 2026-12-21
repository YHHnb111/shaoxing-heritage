package com.zyufl.backend.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.zyufl.backend.common.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("admin")
public class Admin extends BaseEntity {

    private String username;

    private String password;

    private String realName;

    private String avatar;

    private String phone;

    private Integer status;
}

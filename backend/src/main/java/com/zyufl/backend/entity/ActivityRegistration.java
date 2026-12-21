package com.zyufl.backend.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.zyufl.backend.common.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("activity_registration")
public class ActivityRegistration extends BaseEntity {

    private Long activityId;

    private Long userId;

    private Integer status;

    private String remark;
}

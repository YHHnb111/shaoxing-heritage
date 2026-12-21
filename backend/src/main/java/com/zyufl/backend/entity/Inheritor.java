package com.zyufl.backend.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.zyufl.backend.common.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("inheritor")
public class Inheritor extends BaseEntity {

    private String name;

    private Integer gender;

    private String avatar;

    private Long heritageId;

    private String level;

    private String region;

    private String intro;

    private String content;
}

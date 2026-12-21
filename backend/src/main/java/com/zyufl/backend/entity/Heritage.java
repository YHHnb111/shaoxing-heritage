package com.zyufl.backend.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.zyufl.backend.common.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("heritage")
public class Heritage extends BaseEntity {

    private Long categoryId;

    private Long inheritorId;

    private String name;

    private String level;

    private String region;

    private String coverImage;

    private String videoUrl;

    private String description;

    private String content;

    private Long viewCount;

    private Integer status;
}

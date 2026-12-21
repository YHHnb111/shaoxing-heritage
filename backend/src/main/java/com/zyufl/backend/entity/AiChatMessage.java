package com.zyufl.backend.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.zyufl.backend.common.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("ai_chat_message")
public class AiChatMessage extends BaseEntity {

    private Long sessionId;

    private Long userId;

    /** user 用户消息 / assistant AI 回复 */
    private String role;

    private String content;
}

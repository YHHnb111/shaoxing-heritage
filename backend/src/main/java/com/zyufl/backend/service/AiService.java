package com.zyufl.backend.service;

import com.zyufl.backend.entity.AiChatMessage;

import java.util.List;

public interface AiService {

    /**
     * 调用大模型生成回复。
     *
     * @param history      当前会话的历史消息（不含本次提问）
     * @param userQuestion 本次用户提问
     * @return AI 回复内容
     */
    String chat(List<AiChatMessage> history, String userQuestion);
}

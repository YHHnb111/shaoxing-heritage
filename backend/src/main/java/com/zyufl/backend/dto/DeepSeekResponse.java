package com.zyufl.backend.dto;

import lombok.Data;

import java.util.List;

/**
 * DeepSeek / OpenAI 兼容的聊天补全响应
 */
@Data
public class DeepSeekResponse {

    private String id;

    private List<Choice> choices;

    @Data
    public static class Choice {
        private Integer index;
        private Message message;
    }

    @Data
    public static class Message {
        private String role;
        private String content;
    }
}

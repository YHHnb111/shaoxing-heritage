package com.zyufl.backend.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.zyufl.backend.config.DeepSeekConfig;
import com.zyufl.backend.dto.DeepSeekResponse;
import com.zyufl.backend.entity.AiChatMessage;
import com.zyufl.backend.entity.Heritage;
import com.zyufl.backend.exception.BusinessException;
import com.zyufl.backend.service.AiService;
import com.zyufl.backend.service.HeritageService;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class AiServiceImpl implements AiService {

    private final RestClient restClient;
    private final DeepSeekConfig deepSeekConfig;
    private final HeritageService heritageService;

    public AiServiceImpl(@Qualifier("deepSeekRestClient") RestClient restClient,
                         DeepSeekConfig deepSeekConfig,
                         HeritageService heritageService) {
        this.restClient = restClient;
        this.deepSeekConfig = deepSeekConfig;
        this.heritageService = heritageService;
    }

    @Override
    public String chat(List<AiChatMessage> history, String userQuestion) {
        List<Map<String, String>> messages = new ArrayList<>();
        messages.add(Map.of("role", "system", "content", buildSystemPrompt()));
        // 带上历史消息，实现多轮上下文
        for (AiChatMessage m : history) {
            messages.add(Map.of("role", m.getRole(), "content", m.getContent()));
        }
        messages.add(Map.of("role", "user", "content", userQuestion));

        Map<String, Object> body = new HashMap<>();
        body.put("model", deepSeekConfig.getModel());
        body.put("messages", messages);
        body.put("stream", false);
        body.put("temperature", 0.7);

        try {
            DeepSeekResponse response = restClient.post()
                    .uri("/chat/completions")
                    .body(body)
                    .retrieve()
                    .body(DeepSeekResponse.class);
            if (response == null || response.getChoices() == null || response.getChoices().isEmpty()) {
                throw new BusinessException("AI 暂时没有返回内容，请稍后再试");
            }
            String content = response.getChoices().get(0).getMessage().getContent();
            if (content == null || content.isBlank()) {
                throw new BusinessException("AI 返回内容为空，请稍后再试");
            }
            return content.trim();
        } catch (BusinessException e) {
            throw e;
        } catch (Exception e) {
            throw new BusinessException("AI 服务调用失败：" + e.getMessage());
        }
    }

    /**
     * 构建系统提示词，并把本地非遗项目作为知识库注入
     */
    private String buildSystemPrompt() {
        List<Heritage> list = heritageService.list(new LambdaQueryWrapper<Heritage>()
                .eq(Heritage::getStatus, 1)
                .orderByAsc(Heritage::getId));

        StringBuilder kb = new StringBuilder();
        for (Heritage h : list) {
            kb.append("- ").append(h.getName());
            if (h.getLevel() != null || h.getRegion() != null) {
                kb.append("（");
                if (h.getLevel() != null) {
                    kb.append(h.getLevel());
                    if (h.getRegion() != null) {
                        kb.append("，").append(h.getRegion());
                    }
                } else if (h.getRegion() != null) {
                    kb.append(h.getRegion());
                }
                kb.append("）");
            }
            if (h.getDescription() != null && !h.getDescription().isBlank()) {
                String desc = h.getDescription().trim();
                if (desc.length() > 120) {
                    desc = desc.substring(0, 120) + "…";
                }
                kb.append("：").append(desc);
            }
            kb.append("\n");
        }

        return "你是“绍兴非遗数字展示平台”的智能讲解员，名叫“越小遗”。\n"
                + "你的职责是用通俗易懂、亲切自然的语言，回答用户关于绍兴非物质文化遗产的问题，"
                + "包括非遗项目、代表性传承人、传统工艺、民俗活动、相关文创产品等。\n"
                + "回答要求：\n"
                + "1. 优先依据下面提供的绍兴非遗知识库作答，确保内容准确，不编造知识库中没有的具体事实；\n"
                + "2. 知识库未覆盖的内容，可结合常识简要说明，并建议用户到平台对应栏目查看；\n"
                + "3. 条理清晰、适当分点，单次回答控制在 300 字以内；\n"
                + "4. 语气热情、有文化底蕴，适当体现江南水乡特色。\n\n"
                + "【绍兴非遗知识库】\n"
                + kb;
    }
}

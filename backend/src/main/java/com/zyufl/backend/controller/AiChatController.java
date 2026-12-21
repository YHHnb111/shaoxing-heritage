package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.common.UserContext;
import com.zyufl.backend.dto.AiChatDTO;
import com.zyufl.backend.entity.AiChatMessage;
import com.zyufl.backend.entity.AiChatSession;
import com.zyufl.backend.exception.BusinessException;
import com.zyufl.backend.service.AiChatMessageService;
import com.zyufl.backend.service.AiChatSessionService;
import com.zyufl.backend.service.AiService;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/app/ai")
public class AiChatController {

    private final AiChatSessionService sessionService;
    private final AiChatMessageService messageService;
    private final AiService aiService;

    public AiChatController(AiChatSessionService sessionService,
                            AiChatMessageService messageService,
                            AiService aiService) {
        this.sessionService = sessionService;
        this.messageService = messageService;
        this.aiService = aiService;
    }

    /** 创建新会话 */
    @PostMapping("/session")
    public Result<Long> createSession() {
        AiChatSession session = new AiChatSession();
        session.setUserId(UserContext.getUserId());
        session.setTitle("新对话");
        sessionService.save(session);
        return Result.success(session.getId());
    }

    /** 我的会话列表 */
    @GetMapping("/session/list")
    public Result<List<AiChatSession>> sessionList() {
        return Result.success(sessionService.list(new LambdaQueryWrapper<AiChatSession>()
                .eq(AiChatSession::getUserId, UserContext.getUserId())
                .orderByDesc(AiChatSession::getId)));
    }

    /** 某会话的消息列表（按时间正序） */
    @GetMapping("/message/{sessionId}")
    public Result<List<AiChatMessage>> messages(@PathVariable Long sessionId) {
        checkSession(sessionId);
        return Result.success(messageService.list(new LambdaQueryWrapper<AiChatMessage>()
                .eq(AiChatMessage::getSessionId, sessionId)
                .orderByAsc(AiChatMessage::getId)));
    }

    /** 发送消息并获取 AI 回复 */
    @PostMapping("/chat")
    @Transactional(rollbackFor = Exception.class)
    public Result<String> chat(@RequestBody AiChatDTO dto) {
        if (dto.getContent() == null || dto.getContent().isBlank()) {
            throw new BusinessException("提问内容不能为空");
        }
        Long userId = UserContext.getUserId();
        AiChatSession session = checkSession(dto.getSessionId());
        String question = dto.getContent().trim();

        // 1. 保存用户消息
        AiChatMessage userMsg = new AiChatMessage();
        userMsg.setSessionId(session.getId());
        userMsg.setUserId(userId);
        userMsg.setRole("user");
        userMsg.setContent(question);
        messageService.save(userMsg);

        // 2. 取历史消息作为上下文（本次提问已落库，需排除刚保存的这条）
        List<AiChatMessage> history = messageService.list(new LambdaQueryWrapper<AiChatMessage>()
                .eq(AiChatMessage::getSessionId, session.getId())
                .lt(AiChatMessage::getId, userMsg.getId())
                .orderByAsc(AiChatMessage::getId));

        // 3. 调用大模型
        String answer = aiService.chat(history, question);

        // 4. 保存 AI 回复
        AiChatMessage aiMsg = new AiChatMessage();
        aiMsg.setSessionId(session.getId());
        aiMsg.setUserId(userId);
        aiMsg.setRole("assistant");
        aiMsg.setContent(answer);
        messageService.save(aiMsg);

        // 5. 首轮对话时，用提问内容更新会话标题
        if ("新对话".equals(session.getTitle())) {
            session.setTitle(question.length() > 20 ? question.substring(0, 20) + "…" : question);
            sessionService.updateById(session);
        }
        return Result.success(answer);
    }

    /** 删除会话及其消息 */
    @DeleteMapping("/session/{id}")
    @Transactional(rollbackFor = Exception.class)
    public Result<Void> deleteSession(@PathVariable Long id) {
        checkSession(id);
        messageService.remove(new LambdaQueryWrapper<AiChatMessage>()
                .eq(AiChatMessage::getSessionId, id));
        sessionService.removeById(id);
        return Result.success();
    }

    /** 校验会话存在且归属当前用户 */
    private AiChatSession checkSession(Long sessionId) {
        AiChatSession session = sessionService.getById(sessionId);
        if (session == null || !session.getUserId().equals(UserContext.getUserId())) {
            throw new BusinessException("对话不存在");
        }
        return session;
    }
}

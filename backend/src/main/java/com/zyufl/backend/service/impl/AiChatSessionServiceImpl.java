package com.zyufl.backend.service.impl;

import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import com.zyufl.backend.entity.AiChatSession;
import com.zyufl.backend.mapper.AiChatSessionMapper;
import com.zyufl.backend.service.AiChatSessionService;
import org.springframework.stereotype.Service;

@Service
public class AiChatSessionServiceImpl extends ServiceImpl<AiChatSessionMapper, AiChatSession>
        implements AiChatSessionService {
}

package com.zyufl.backend.service.impl;

import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import com.zyufl.backend.entity.AiChatMessage;
import com.zyufl.backend.mapper.AiChatMessageMapper;
import com.zyufl.backend.service.AiChatMessageService;
import org.springframework.stereotype.Service;

@Service
public class AiChatMessageServiceImpl extends ServiceImpl<AiChatMessageMapper, AiChatMessage>
        implements AiChatMessageService {
}

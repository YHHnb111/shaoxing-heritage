package com.zyufl.backend.service.impl;

import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import com.zyufl.backend.entity.Notice;
import com.zyufl.backend.mapper.NoticeMapper;
import com.zyufl.backend.service.NoticeService;
import org.springframework.stereotype.Service;

@Service
public class NoticeServiceImpl extends ServiceImpl<NoticeMapper, Notice> implements NoticeService {
}

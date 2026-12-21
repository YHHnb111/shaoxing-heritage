package com.zyufl.backend.service.impl;

import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import com.zyufl.backend.entity.BrowseLog;
import com.zyufl.backend.mapper.BrowseLogMapper;
import com.zyufl.backend.service.BrowseLogService;
import org.springframework.stereotype.Service;

@Service
public class BrowseLogServiceImpl extends ServiceImpl<BrowseLogMapper, BrowseLog> implements BrowseLogService {
}

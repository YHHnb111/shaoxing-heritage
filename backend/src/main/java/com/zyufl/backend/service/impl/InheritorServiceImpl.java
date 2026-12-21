package com.zyufl.backend.service.impl;

import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import com.zyufl.backend.entity.Inheritor;
import com.zyufl.backend.mapper.InheritorMapper;
import com.zyufl.backend.service.InheritorService;
import org.springframework.stereotype.Service;

@Service
public class InheritorServiceImpl extends ServiceImpl<InheritorMapper, Inheritor> implements InheritorService {
}

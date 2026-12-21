package com.zyufl.backend.service.impl;

import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import com.zyufl.backend.entity.Heritage;
import com.zyufl.backend.mapper.HeritageMapper;
import com.zyufl.backend.service.HeritageService;
import org.springframework.stereotype.Service;

@Service
public class HeritageServiceImpl extends ServiceImpl<HeritageMapper, Heritage> implements HeritageService {
}

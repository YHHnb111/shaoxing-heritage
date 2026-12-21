package com.zyufl.backend.service.impl;

import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import com.zyufl.backend.entity.VideoCategory;
import com.zyufl.backend.mapper.VideoCategoryMapper;
import com.zyufl.backend.service.VideoCategoryService;
import org.springframework.stereotype.Service;

@Service
public class VideoCategoryServiceImpl extends ServiceImpl<VideoCategoryMapper, VideoCategory> implements VideoCategoryService {
}

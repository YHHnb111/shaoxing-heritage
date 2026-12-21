package com.zyufl.backend.service.impl;

import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import com.zyufl.backend.entity.Video;
import com.zyufl.backend.mapper.VideoMapper;
import com.zyufl.backend.service.VideoService;
import org.springframework.stereotype.Service;

@Service
public class VideoServiceImpl extends ServiceImpl<VideoMapper, Video> implements VideoService {
}

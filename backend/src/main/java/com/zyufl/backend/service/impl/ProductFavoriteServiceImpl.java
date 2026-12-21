package com.zyufl.backend.service.impl;

import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import com.zyufl.backend.entity.ProductFavorite;
import com.zyufl.backend.mapper.ProductFavoriteMapper;
import com.zyufl.backend.service.ProductFavoriteService;
import org.springframework.stereotype.Service;

@Service
public class ProductFavoriteServiceImpl extends ServiceImpl<ProductFavoriteMapper, ProductFavorite> implements ProductFavoriteService {
}

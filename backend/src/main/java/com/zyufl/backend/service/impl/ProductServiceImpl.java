package com.zyufl.backend.service.impl;

import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import com.zyufl.backend.entity.Product;
import com.zyufl.backend.mapper.ProductMapper;
import com.zyufl.backend.service.ProductService;
import org.springframework.stereotype.Service;

@Service
public class ProductServiceImpl extends ServiceImpl<ProductMapper, Product> implements ProductService {
}

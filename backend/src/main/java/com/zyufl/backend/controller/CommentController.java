package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.common.UserContext;
import com.zyufl.backend.entity.ProductComment;
import com.zyufl.backend.service.ProductCommentService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
public class CommentController {

    private final ProductCommentService commentService;

    public CommentController(ProductCommentService commentService) {
        this.commentService = commentService;
    }

    // ==================== 用户端 ====================

    @PostMapping("/app/comment")
    public Result<Void> add(@RequestBody ProductComment comment) {
        comment.setUserId(UserContext.getUserId());
        if (comment.getScore() == null) {
            comment.setScore(5);
        }
        commentService.save(comment);
        return Result.success();
    }

    // ==================== 门户（公开） ====================

    @GetMapping("/portal/comment/list/{productId}")
    public Result<List<ProductComment>> list(@PathVariable Long productId) {
        return Result.success(commentService.list(new LambdaQueryWrapper<ProductComment>()
                .eq(ProductComment::getProductId, productId)
                .orderByDesc(ProductComment::getId)));
    }

    // ==================== 管理端 ====================

    @GetMapping("/admin/comment/page")
    public Result<Page<ProductComment>> page(@RequestParam(defaultValue = "1") long current,
                                             @RequestParam(defaultValue = "10") long size) {
        return Result.success(commentService.page(new Page<>(current, size),
                new LambdaQueryWrapper<ProductComment>().orderByDesc(ProductComment::getId)));
    }
}

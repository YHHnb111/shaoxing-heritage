package com.zyufl.backend.common;

import com.zyufl.backend.utils.JwtUtils;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.stereotype.Component;

/**
 * 解析当前请求的用户身份。
 * 已登录的受保护接口可直接从 UserContext 拿到；门户公开接口不经过 JWT 拦截器，
 * 这里会尝试解析请求头里的可选 token，解析失败按游客处理。
 */
@Component
public class TokenUserResolver {

    private final JwtUtils jwtUtils;

    public TokenUserResolver(JwtUtils jwtUtils) {
        this.jwtUtils = jwtUtils;
    }

    public Long resolve(HttpServletRequest request) {
        Long userId = UserContext.getUserId();
        if (userId != null) {
            return userId;
        }
        if (request == null) {
            return null;
        }
        String header = request.getHeader("Authorization");
        if (header == null || header.isBlank()) {
            return null;
        }
        try {
            String token = header.startsWith("Bearer ") ? header.substring(7) : header;
            return Long.valueOf(jwtUtils.parseToken(token).getSubject());
        } catch (Exception e) {
            return null;
        }
    }
}

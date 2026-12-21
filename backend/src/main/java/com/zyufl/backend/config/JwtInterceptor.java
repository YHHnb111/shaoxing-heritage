package com.zyufl.backend.config;

import com.zyufl.backend.common.ResultCode;
import com.zyufl.backend.common.UserContext;
import com.zyufl.backend.exception.BusinessException;
import com.zyufl.backend.utils.JwtUtils;
import io.jsonwebtoken.Claims;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

@Component
public class JwtInterceptor implements HandlerInterceptor {

    private final JwtUtils jwtUtils;

    public JwtInterceptor(JwtUtils jwtUtils) {
        this.jwtUtils = jwtUtils;
    }

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) {
        if ("OPTIONS".equalsIgnoreCase(request.getMethod())) {
            return true;
        }
        String header = request.getHeader("Authorization");
        if (header == null || header.isBlank()) {
            throw new BusinessException(ResultCode.UNAUTHORIZED);
        }
        String token = header.startsWith("Bearer ") ? header.substring(7) : header;
        try {
            Claims claims = jwtUtils.parseToken(token);
            Long userId = Long.valueOf(claims.getSubject());
            String role = claims.get("role", String.class);
            String username = claims.get("username", String.class);
            String uri = request.getRequestURI();
            if (uri.startsWith("/admin/") && !"admin".equals(role)) {
                throw new BusinessException(ResultCode.FORBIDDEN);
            }
            UserContext.set(new UserContext.LoginUser(userId, role, username));
            return true;
        } catch (Exception e) {
            if (e instanceof BusinessException businessException) {
                throw businessException;
            }
            throw new BusinessException(ResultCode.UNAUTHORIZED);
        }
    }

    @Override
    public void afterCompletion(HttpServletRequest request, HttpServletResponse response, Object handler, Exception ex) {
        UserContext.clear();
    }
}

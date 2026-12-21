package com.zyufl.backend.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.convert.converter.Converter;
import org.springframework.format.FormatterRegistry;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    private final JwtInterceptor jwtInterceptor;

    @Value("${file.upload-path}")
    private String uploadPath;

    @Value("${file.access-prefix}")
    private String accessPrefix;

    public WebConfig(JwtInterceptor jwtInterceptor) {
        this.jwtInterceptor = jwtInterceptor;
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(jwtInterceptor)
                .addPathPatterns("/**")
                .excludePathPatterns(
                        "/auth/login",
                        "/auth/register",
                        "/error",
                        accessPrefix + "**",
                        "/portal/**"
                );
    }

    /**
     * 请求参数容错：前端（尤其是小程序 uni.request）在 GET 查询串中可能把空值序列化成
     * 字符串 "null" / "undefined"，直接绑定到 Long、Integer 参数会抛类型转换异常并返回 500。
     * 这里统一将这类空值转换为 null，避免接口因空参数报错。
     */
    @Override
    public void addFormatters(FormatterRegistry registry) {
        registry.addConverter(new Converter<String, Long>() {
            @Override
            public Long convert(String source) {
                if (isBlankToken(source)) {
                    return null;
                }
                return Long.valueOf(source.trim());
            }
        });
        registry.addConverter(new Converter<String, Integer>() {
            @Override
            public Integer convert(String source) {
                if (isBlankToken(source)) {
                    return null;
                }
                return Integer.valueOf(source.trim());
            }
        });
    }

    private static boolean isBlankToken(String source) {
        if (source == null) {
            return true;
        }
        String v = source.trim();
        return v.isEmpty()
                || "null".equalsIgnoreCase(v)
                || "undefined".equalsIgnoreCase(v);
    }

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {        registry.addResourceHandler(accessPrefix + "**")
                .addResourceLocations("file:" + uploadPath);
    }
}

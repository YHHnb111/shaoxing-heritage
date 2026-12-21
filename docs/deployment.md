# 部署与发布指南

本地开发直接使用 `npm run dev` 与 `mvn spring-boot:run` 即可；本文档给出**打包上线**的完整步骤，适用于学院服务器或云服务器单机部署。

## 1. 部署架构

```text
                ┌────────────────────────────────────────────┐
   浏览器 / 小程序 │                 Nginx :80                  │
                │  /            → web/dist   (history 回退)   │
                │  /admin/      → admin/dist (history 回退)   │
                │  /api/        → 127.0.0.1:8080/  (反向代理)  │
                │  /uploads/    → 127.0.0.1:8080/uploads/     │
                └────────────────────────────────────────────┘
                                   │
                        ┌──────────┴───────────┐
                        │  Spring Boot :8080    │  java -jar backend.jar
                        └──────────┬───────────┘
                                   │
                            ┌──────┴──────┐
                            │ MySQL 8.0   │
                            └─────────────┘
```

> 门户与后台在开发环境通过 Vite 代理 `/api` 到 8080；上线后由 Nginx 统一承载静态资源与反向代理，因此前端代码无需修改 `baseURL`。

## 2. 后端打包

```bash
cd backend
mvn -DskipTests clean package
# 产物：target/backend-0.0.1-SNAPSHOT.jar
```

准备生产配置（与 jar 同目录的 `application.yaml`，或放在 `config/` 下，Spring Boot 会自动读取）：

```yaml
server:
  port: 8080
spring:
  datasource:
    url: jdbc:mysql://127.0.0.1:3306/feiyi?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true
    username: feiyi
    password: <强密码>
jwt:
  secret: <长度 ≥ 32 的随机字符串>
file:
  upload-path: /opt/feiyi/uploads/      # Linux 路径以 / 结尾
deepseek:
  api-key: <你的 DeepSeek Key>
```

启动：

```bash
java -jar backend-0.0.1-SNAPSHOT.jar --spring.config.additional-location=file:./application.yaml
```

> 注意：`file.upload-path` 指向的目录需要提前创建并保证运行用户有读写权限；`uploads/` 目录中的演示素材可一并拷贝过去。

## 3. 前端打包

```bash
cd web   && npm ci && npm run build     # 产物 web/dist
cd admin && npm ci && npm run build     # 产物 admin/dist
```

如果后台部署在子路径 `/admin/`，需要在 `admin/vite.config.js` 中增加 `base: '/admin/'`，并确认后台路由使用 `createWebHistory('/admin/')`。

## 4. 小程序打包

```bash
cd uniapp
npm run build:mp-weixin                  # 产物 uniapp/dist/build/mp-weixin
```

1. 把 `uniapp/src/utils/config.js` 的 `BASE_URL` 改为线上接口地址（需 HTTPS，并在微信公众平台配置 request 合法域名）；
2. 在微信开发者工具中导入 `dist/build/mp-weixin`，上传并提交审核；
3. H5 版本：`npm run build:h5`，产物 `dist/build/h5`，可作为静态站点单独部署。

## 5. Nginx 配置示例

```nginx
server {
    listen 80;
    server_name your-domain.com;
    charset utf-8;

    client_max_body_size 50m;          # 与后端 multipart 上限一致

    # 门户
    root /opt/feiyi/web/dist;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;   # history 路由回退
    }

    # 管理后台（子路径部署）
    location /admin/ {
        alias /opt/feiyi/admin/dist/;
        try_files $uri $uri/ /admin/index.html;
    }

    # 接口反向代理（去掉 /api 前缀，与 Vite 代理规则一致）
    location /api/ {
        proxy_pass http://127.0.0.1:8080/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_read_timeout 90s;         # AI 问答响应较慢
    }

    # 上传的图片与视频
    location /uploads/ {
        proxy_pass http://127.0.0.1:8080/uploads/;
        expires 7d;
    }
}
```

## 6. 上线前检查清单

- [ ] 修改 `jwt.secret` 为随机长字符串，修改数据库账号密码
- [ ] `uploads/` 目录已迁移且有写权限
- [ ] Nginx `client_max_body_size` 不小于 50m（上传视频）
- [ ] `proxy_read_timeout` 不小于后端 `deepseek.timeout`（60s）
- [ ] 后台默认账号 `admin / admin123` 已改密码
- [ ] 演示数据中的 `user / user123` 等测试账号按需清理
- [ ] 小程序合法域名已配置（`https`）

## 7. 常见部署问题

| 现象 | 原因 | 解决 |
| --- | --- | --- |
| 刷新 `/heritage/1` 出现 404 | history 路由未回退 | Nginx 增加 `try_files ... /index.html` |
| 接口 404 但本地正常 | 代理没有去掉 `/api` 前缀 | `proxy_pass` 末尾保留 `/`，或前端改用完整前缀 |
| 图片 404 | `upload-path` 与 Nginx `/uploads/` 映射不一致 | 统一使用后端 `/uploads/**` 转发 |
| 上传大视频 413 | Nginx 默认 1m 限制 | `client_max_body_size 50m` |
| AI 问答 504 | 代理超时短于模型响应时间 | 提高 `proxy_read_timeout` |
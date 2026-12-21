# 系统架构说明

## 1. 概述

系统采用**前后端分离**架构：后端只提供 JSON 接口，三端前端（门户、管理后台、小程序）各自独立构建与部署，通过 HTTP 访问同一套接口与数据。这一架构使门户可以面向公众浏览、小程序可以运行在微信环境、后台可以集中管理，而三者看到的是同一份非遗资源数据。

| 端 | 技术 | 默认端口 | 定位 |
| --- | --- | --- | --- |
| 后端 `backend` | Spring Boot 4.2 + MyBatis-Plus + MySQL 8.0 | 8080 | 统一接口与数据层 |
| 管理后台 `admin` | Vue 3 + Element Plus + ECharts | 5173 | 资源管理与数据运营 |
| 门户网站 `web` | Vue 3 + Vue Router + Pinia，原生 CSS | 5174 | 公众浏览与数字展示 |
| 小程序 `uniapp` | uni-app（Vue 3） | 5175（H5） | 移动端浏览与轻交易 |

## 2. 总体架构

```mermaid
flowchart TB
    subgraph 展示层
        W["门户 Web<br/>views: home / heritage / map / inheritor<br/>activity / video / shop / cart / ai / user ..."]
        A["管理后台<br/>views: dashboard / heritage / order<br/>statistics / browse-log ..."]
        M["小程序 / H5<br/>pages: index / heritage / map / shop ..."]
    end

    subgraph 接口层["接口层 · Spring Boot 8080"]
        JI["JwtInterceptor"]
        PC["/portal 公开接口"]
        AC["/app 用户接口"]
        MC["/admin 管理接口"]
        AU["/auth 登录注册"]
        CM["/common 文件上传"]
        EX["/uploads 静态资源"]
    end

    subgraph 业务与数据层
        SV["Service 层（20 个服务）"]
        MP["Mapper 层（MyBatis-Plus）"]
        DB[("MySQL feiyi")]
    end

    W --> JI
    A --> JI
    M --> JI
    JI --> PC & AC & MC & AU & CM
    PC & AC & MC --> SV --> MP --> DB
    EX -.-> FS[("uploads/")]
```

## 3. 后端分层

```text
com.zyufl.backend
├── BackendApplication.java       启动类
├── common/                       Result 统一返回体、ResultCode、UserContext、TokenUserResolver、BaseEntity
├── config/                       CorsConfig、WebConfig（拦截器 + 资源映射 + 参数容错）、JwtInterceptor、
│                                 MybatisPlusConfig（分页插件）、DeepSeekConfig
├── controller/                   25 个控制器
├── dto/                          LoginDTO、RegisterDTO、LoginVO、OrderCreateDTO、AiChatDTO、DeepSeekResponse
├── entity/                       22 个实体类
├── exception/                    BusinessException、GlobalExceptionHandler
├── mapper/                       22 个 MyBatis-Plus Mapper 接口
├── service/                      业务服务
└── utils/                        JwtUtils、Md5Utils
```

**请求处理链路**

1. 请求进入 `JwtInterceptor`：`/portal/**`、`/auth/**`、`/uploads/**` 直接放行；其他路径校验 `Authorization: Bearer <token>`。
2. 校验通过后把用户信息写入 `UserContext`（ThreadLocal），Controller / Service 通过 `UserContext` 或 `TokenUserResolver` 获取当前用户 ID；`afterCompletion` 中清理，避免线程复用造成串号。
3. Controller 只做参数接收与返回包装，业务逻辑集中在 Service，数据访问由 MyBatis-Plus 的 `BaseMapper` 与 `LambdaQueryWrapper` 完成。
4. 统一返回 `Result<T>`：`{ code, message, data }`；异常统一由 `GlobalExceptionHandler` 转换为 `Result`（业务异常返回对应提示，参数绑定错误兜底为可读信息）。

**统一约定**

- 主键：`id bigint unsigned AUTO_INCREMENT`。
- 逻辑删除：`deleted` 字段（0 正常 / 1 删除），MyBatis-Plus 全局配置 `logic-delete-field: deleted`。
- 分页：`MybatisPlusConfig` 注册分页插件，返回 `Page<T>`：`{ current, pages, records, size, total }`。
- 时间：`create_time` / `update_time` 由数据库默认值维护。

## 4. 认证与鉴权

```mermaid
sequenceDiagram
    participant C as 客户端
    participant A as AuthController
    participant J as JwtUtils
    participant I as JwtInterceptor
    C->>A: POST /auth/login { username, password }
    A->>A: Md5Utils 校验密码
    A->>J: 生成 token（HS256，24h 过期）
    J-->>C: { token, userInfo }
    C->>I: 后续请求 Header: Authorization: Bearer <token>
    I->>J: 解析并校验
    I->>I: 写入 UserContext（id、username、role）
    I-->>C: 放行；校验失败返回 code=401
```

前端拦截器收到 `code = 401` 时清除本地 token 并跳转登录页（门户 / 后台），小程序 `uni.request` 封装则 `reLaunch` 到登录页。

## 5. 前端架构

### 门户 web

| 路由 | 页面 | 说明 |
| --- | --- | --- |
| `/` | 首页 | Hero、快捷入口、非遗推荐、猜你喜欢、活动公告 |
| `/heritage`、`/heritage/:id` | 非遗列表 / 详情 | 列表支持分类 / 关键词 / 排序；详情含地图式数字展示 |
| `/map` | 非遗数字地图 | 六区县 SVG 地图，`?region=越城区` 深链 |
| `/inheritor`、`/inheritor/:id` | 传承人 | |
| `/activity`、`/activity/:id` | 文化活动 | 登录后可报名 |
| `/video`、`/video/:id` | 非遗影像 | |
| `/notice`、`/notice/:id` | 公告 | |
| `/shop`、`/product/:id` | 商城 / 商品详情 | 收藏、评价、加购、立即购买 |
| `/search` | 全局搜索 | 热门词、分模块结果 |
| `/cart` `/user` `/consultation` `/ai` | 购物车 / 个人中心 / 咨询 / AI 问答 | 需登录（`meta.requiresAuth`） |

- 路由：`createWebHistory`，`scrollBehavior` 每次回到顶部；全局守卫检查 token。
- 状态：Pinia `user` store 管理 token 与用户信息，持久化到 `localStorage`。
- 请求：`utils/request.js` 基于 Axios，`baseURL = '/api'`，由 Vite 代理去掉前缀转发到 8080。

### 管理后台 admin

- 布局：左侧深墨侧栏（工作台 / 非遗管理 / 活动管理 / 电商管理 / 内容管理 / 数据统计）+ 顶栏 + 主内容区。
- 组件：Element Plus 表格、表单、弹窗；`components/ImageUpload.vue` 封装 `/common/upload`。
- 图表：ECharts 6，按「墨韵越州」主题配色（朱砂、鎏金、墨青、灰蓝、橄榄）。
- 导出：`/admin/export/orders`、`/admin/export/registrations` 返回 CSV（UTF-8 BOM）。

### 小程序 uniapp

- 23 个页面，`tabBar` 为 首页 / 商城 / 购物车 / 我的。
- 请求封装：`utils/request.js` 提供 `get / post / put / del`，统一拼 `BASE_URL`、带 token、处理 401；`get()` 会自动剔除 `null / undefined / ""` 查询参数。
- 静态资源：`resolveUrl()` 把 `/uploads/...` 补全为完整地址；`uni.previewImage` 支持详情封面大图预览。
- 数字地图：`pages/map/index.vue`，离线区县轮廓 PNG + 百分比坐标标注。

## 6. 核心业务流程

### 商城下单

```mermaid
stateDiagram-v2
    [*] --> 待付款: POST /app/order/create
    待付款 --> 待发货: PUT /app/pay/mock/{orderId}（模拟支付）
    待付款 --> 已取消: 用户取消 / 超时
    待发货 --> 待收货: 管理后台 PUT /admin/order/ship
    待收货 --> 已完成: 用户确认收货 PUT /app/order/confirm/{id}
    已完成 --> [*]
    待收货 --> 已取消: 用户取消（规则允许时）
```

- 下单时把购物车中选中的条目转换为 `order_item` 快照（商品名、图片、单价），并扣减库存、增加销量。
- 模拟支付带「当前状态为待付款」的条件更新，保证重复点击幂等。

### 活动报名

`POST /app/registration/{activityId}` 创建报名（状态待审核）→ 后台 `PUT /admin/registration/audit/{id}/{status}` 审核通过 / 驳回 → 用户可在「我的报名」查看或取消。

### AI 非遗问答

```mermaid
sequenceDiagram
    participant U as 用户
    participant C as AiChatController
    participant S as AiService
    participant D as DeepSeek API
    U->>C: POST /app/ai/chat { sessionId, content }
    C->>S: 保存用户消息，组装历史上下文 + 非遗知识库系统提示词
    S->>D: POST /chat/completions（OpenAI 兼容）
    D-->>S: 回复内容
    S->>S: 保存 AI 消息、更新会话时间
    S-->>U: 返回回复文本
```

### 浏览记录与推荐

- 门户 / 小程序进入详情页时调用 `POST /portal/browse-log`（`target_type`：1 非遗项目、2 影像、3 商品、4 活动、5 传承人、6 公告），游客也能上报，登录用户会记录 `user_id`。
- `GET /portal/recommend/heritage?size=4` 按「最近浏览的同分类未看项目 → 热门补齐」生成推荐，返回 `strategy` 标识。

## 7. 关键设计取舍

| 问题 | 方案 | 原因 |
| --- | --- | --- |
| 地图在无密钥环境不可用 | Web 端 GeoJSON → SVG 自己投影；小程序端离线 PNG + 百分比标注 | 不依赖第三方地图 JS SDK / 密钥，答辩与离线演示稳定 |
| 长文本阅读体验 | 语音解说 + 章节导航 + 灯箱 | 非遗介绍文字较长，多模态降低阅读门槛 |
| 小程序 GET 空参数导致 500 | 前端 `cleanParams` + 后端 `String → Long/Integer` 转换器 | 双层兜底，任何客户端传 `"null"` 都不会再触发类型转换异常 |
| 数据库未建外键 | 应用层维护关联与级联 | 演示环境导入导出、重置数据更简单；数据一致性由 Service 保证 |
| 密码 MD5 | 演示用，文档标注需替换 | 降低初始依赖，生产环境应换 BCrypt |
| 上传目录本地存储 | `file.upload-path` 映射 `/uploads/**` | 单机演示足够；如需扩展可替换为对象存储 |
| 三端样式重复 | 「墨韵越州」设计变量在三端各自维护一份 | 三端样式体系不同（原生 CSS / Element Plus / uni-app），统一走设计变量便于同步 |
# 绍兴非遗文化数字展示及资源管理系统

> 浙江越秀外国语学院 · 数字媒体技术专业 · 2027 届本科毕业设计  
> 作者：杨浩　指导教师：于宁宁

![Java](https://img.shields.io/badge/Java-17-orange?logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-4.2-6DB33F?logo=springboot&logoColor=white)
![Vue](https://img.shields.io/badge/Vue-3.5-42B883?logo=vuedotjs&logoColor=white)
![Vite](https://img.shields.io/badge/Vite-8-646CFF?logo=vite&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white)
![uni-app](https://img.shields.io/badge/uni--app-Vue3-0076FF)
![License](https://img.shields.io/badge/License-MIT-blue)

本系统面向绍兴地区非物质文化遗产的**数字化展示与资源管理**，由 **门户网站（Web）**、**管理后台（Admin）**、**微信小程序（uni-app）** 三个前端与一个 **Spring Boot 后端**、**MySQL 数据库** 组成。  
系统把非遗项目、传承人、文化活动、影像资料与非遗文创商品整合到同一套内容管理体系中：游客可以在门户和小程序里看地图、听解说、看影像、逛商城，管理员可以在后台完成资源录入、审核、发货与数据统计。

> **当前数据规模**：非遗项目 **38 项**（国家级 26、省级 12，覆盖九大门类与绍兴六区县）、代表性传承人 **18 位**、文化活动 **9 场**、非遗影像 2 部、文创商品 **12 款**（4 个分类）、平台公告 6 条。

![门户首页](docs/screenshots/web-home.png)

---

## 目录

- [特色亮点](#特色亮点)
- [界面预览](#界面预览)
- [技术栈](#技术栈)
- [系统架构](#系统架构)
- [目录结构](#目录结构)
- [快速开始](#快速开始)
- [测试账号](#测试账号)
- [功能概览](#功能概览)
- [关键实现](#关键实现)
- [文档导航](#文档导航)
- [常见问题](#常见问题)
- [路线图](#路线图)
- [参考与致谢](#参考与致谢)
- [许可与素材说明](#许可与素材说明)

---

## 特色亮点

| | |
| --- | --- |
| 🗺️ **非遗数字地图** | 基于绍兴六区县 GeoJSON 边界，在前端完成等比投影、Y 轴翻转与 evenodd 填充，实时渲染 SVG 地图；按多边形面积加权计算质心作为标注点；支持「非遗项目 / 文化活动」图层切换、类别筛选、点击区县联动列表，`/map?region=越城区` 支持深链定位 |
| 🎧 **多模态数字展示** | 项目详情页提供：封面临摹灯箱放大、浏览器语音合成「听解说」、基于 `IntersectionObserver` 的右侧章节导航、`数字档案 · SXFY-0001` 编号胶囊 |
| 🧭 **三端一体** | 门户（Vue 3 + Vite）、管理后台（Vue 3 + Element Plus + ECharts）、小程序（uni-app 同时编译 H5 与微信小程序），共用同一套后端与业务语义 |
| 🎯 **个性化推荐** | 基于 `browse_log` 浏览记录做「同分类 + 热门兜底」的推荐接口，返回 `strategy=personalized / hot` 让前端展示不同的推荐说明 |
| 🤖 **AI 非遗问答** | 对接 DeepSeek（OpenAI 兼容接口），多会话管理 + 非遗知识库系统提示词，支持上下文追问 |
| 📊 **数据可视化运营** | 后台 6 张 ECharts 图表（分类占比、订单状态、近 7 天订单趋势、浏览量 Top5、名录级别分布、浏览趋势）+ 访问日志类型统计 + 订单/报名 CSV 导出 |
| 🎨 **「墨韵越州」设计体系** | 朱砂红 `#9c2b2b` / 鎏金 `#c9a063` / 墨青 `#1b232b` / 纸白 `#f7f4ee` 四色贯穿三端；宋体标题、胶囊、细描边、双层柔阴影、`cubic-bezier(.22,.61,.36,1)` 统一缓动 |

## 界面预览

### 门户网站（Web）

| 非遗数字地图 | 项目详情（灯箱 · 语音解说 · 章节导航） |
| --- | --- |
| ![数字地图](docs/screenshots/web-map.png) | ![项目详情](docs/screenshots/web-heritage-detail.png) |

| 非遗商城 · 商品详情 | 小程序商城 |
| --- | --- |
| ![商品详情](docs/screenshots/web-product.png) | ![小程序商城](docs/screenshots/mini-shop.png) |

### 管理后台（Admin）

| 工作台 | 数据统计 |
| --- | --- |
| ![工作台](docs/screenshots/admin-dashboard.png) | ![数据统计](docs/screenshots/admin-statistics.png) |

### 微信小程序（uni-app）

| 首页 | 非遗数字地图 |
| --- | --- |
| ![小程序首页](docs/screenshots/mini-home.png) | ![小程序地图](docs/screenshots/mini-map.png) |

> 小程序端因原生 `map` 组件依赖地图服务密钥，改为「离屏渲染的透明底区县轮廓 PNG + 百分比坐标标注」方案，不配置密钥也能运行。

## 技术栈

| 层次 | 技术选型 |
| --- | --- |
| 后端 | Java 17、Spring Boot 4.2、MyBatis-Plus 3.5.18、MySQL 8.0、JWT（jjwt 0.12.6）、Lombok、DeepSeek API |
| 门户 `web` | Vue 3.5 + Vite 8 + Vue Router 4 + Pinia + Axios，原生 CSS 设计系统 |
| 后台 `admin` | Vue 3.5 + Vite 8 + Element Plus 2.14 + ECharts 6 + Axios |
| 小程序 `uniapp` | uni-app（Vue 3）+ Vite 5，可编译为 H5 与微信小程序 |
| 运行环境 | JDK 17、Node.js 20+、MySQL 8.0 |

## 系统架构

```mermaid
flowchart LR
    subgraph 用户端
        W["门户网站 Web<br/>Vue 3 · 5174"]
        A["管理后台 Admin<br/>Vue 3 · Element Plus · 5173"]
        M["微信小程序 / H5<br/>uni-app · 5175"]
    end

    subgraph 服务端["Spring Boot 后端 · 8080"]
        I["JwtInterceptor<br/>鉴权拦截"]
        C["Controller 层<br/>/portal /app /admin /auth"]
        S["Service 层<br/>业务逻辑"]
        P["Mapper 层<br/>MyBatis-Plus"]
        X["外部服务<br/>DeepSeek · 文件上传"]
    end

    DB[("MySQL 8.0<br/>feiyi · 22 张表")]
    FS[("本地文件存储<br/>uploads/**")]

    W -->|"/api 代理 → 8080"| I
    A -->|"/api 代理 → 8080"| I
    M -->|"http://localhost:8080"| I
    I --> C --> S --> P --> DB
    S --> X
    S --> FS
```

```mermaid
sequenceDiagram
    autonumber
    participant U as 门户 / 小程序
    participant J as JwtInterceptor
    participant C as Controller
    participant S as Service
    participant D as MySQL
    U->>J: 请求携带 Authorization: Bearer token
    J->>J: 解析 token，写入 UserContext
    J->>C: 放行（/portal、/auth、/uploads 直接放行）
    C->>S: 调用业务方法
    S->>D: MyBatis-Plus 查询 / 更新
    D-->>S: 结果集
    S-->>C: 业务对象
    C-->>U: Result { code, message, data }
```

更详细的模块划分、请求链路与设计取舍见 [`docs/architecture.md`](docs/architecture.md)。

## 目录结构

```text
feiyi/
├── backend/                     Spring Boot 后端（端口 8080）
│   ├── src/main/java/com/zyufl/backend/
│   │   ├── controller/          25 个控制器，117 个接口，按 /portal、/app、/admin、/auth、/common 划分
│   │   ├── service/             业务层
│   │   ├── mapper/              MyBatis-Plus 数据访问（22 个 Mapper）
│   │   ├── entity/              22 个实体类，对应 22 张表
│   │   ├── dto/                 请求 / 响应对象
│   │   ├── config/              JWT 拦截器、跨域、分页插件、参数容错、DeepSeek 配置
│   │   ├── common/              统一返回体 Result、UserContext、TokenUserResolver
│   │   ├── exception/           全局异常处理
│   │   └── utils/               JwtUtils、Md5Utils
│   └── src/main/resources/
│       ├── application.example.yaml   配置示例（复制为 application.yaml 使用）
│       └── application.yaml           本地配置（已 gitignore，含数据库密码与 API Key）
├── admin/                       管理后台（端口 5173，Vue 3 + Element Plus + ECharts）
├── web/                         门户网站（端口 5174，Vue 3 + 原生 CSS）
│   ├── public/geo/shaoxing.json 绍兴六区县 GeoJSON 边界（阿里云 DataV）
│   └── src/components/ShaoxingMap.vue   GeoJSON → SVG 地图组件
├── uniapp/                      小程序 / H5（端口 5175）
│   └── src/static/map/shaoxing-map.png  离屏渲染的区县轮廓底图
├── uploads/                     上传的图片与视频，映射为 /uploads/**
├── database/feiyi.sql           建库与初始数据（22 张表）
├── docs/                        项目文档与截图
├── start-all.bat                Windows 一键启动脚本（按本机路径修改后使用）
├── CHANGELOG.md                 版本更新记录
└── LICENSE                      MIT License
```

## 快速开始

### 0. 环境要求

| 软件 | 版本 |
| --- | --- |
| JDK | 17+ |
| Maven | 3.9+ |
| Node.js | 20+（本项目使用 26.x 验证） |
| MySQL | 8.0 |

### 1. 导入数据库

```bash
mysql -uroot -p < database/feiyi.sql
```

脚本会创建 `feiyi` 数据库并写入 22 张表与演示数据。

### 2. 配置并启动后端

```bash
cd backend/src/main/resources
# 复制配置示例，按本机情况修改数据库密码、上传目录、DeepSeek API Key
copy application.example.yaml application.yaml
```

```bash
cd backend
mvn spring-boot:run
```

启动成功后控制台出现 `Started BackendApplication`，接口地址 `http://localhost:8080`。

> `application.yaml` 已在 `.gitignore` 中，不会被提交；`deepseek.api-key` 需填写自己的密钥，不填时仅 AI 问答不可用，其余功能不受影响。

### 3. 启动两个 Web 前端

```bash
cd admin && npm install && npm run dev    # http://localhost:5173
cd web   && npm install && npm run dev    # http://localhost:5174
```

两个前端的 Vite 均配置了 `/api` → `http://localhost:8080` 的代理（重写 `/api` 前缀），`/uploads` 同步代理静态资源。

### 4. 启动小程序

```bash
cd uniapp && npm install
npm run dev:h5            # 浏览器调试，http://localhost:5175
npm run dev:mp-weixin     # 生成 dist/dev/mp-weixin，用微信开发者工具导入
```

- 微信开发者工具中需勾选「不校验合法域名」，`uniapp/src/utils/config.js` 的 `BASE_URL` 默认 `http://localhost:8080`。
- 真机预览时把 `BASE_URL` 改成电脑局域网 IP，例如 `http://192.168.1.100:8080`。

### 5. 一键启动（可选）

编辑根目录 `start-all.bat` 中的 JDK、Maven、Node 路径与项目目录为本机路径后双击，可一次拉起后端、后台、门户与小程序 H5。

## 测试账号

| 端 | 账号 | 密码 | 说明 |
| --- | --- | --- | --- |
| 管理后台 `:5173` | `admin` | `admin123` | 全部管理权限 |
| 门户 `:5174` / 小程序 | `user` | `user123` | 普通用户：购物车、下单、报名、收藏、咨询、AI 问答 |

> 演示数据密码使用 MD5 存储，仅用于课程 / 毕设演示，生产环境请替换为 BCrypt 等强哈希算法。

## 功能概览

**门户（web）**

- 首页聚合：Hero 主视觉、五项快捷入口（非遗项目 / 数字地图 / 传承人 / 非遗活动 / 影像展览）、非遗推荐、猜你喜欢、活动与公告
- 非遗项目：列表（分类、级别、关键词、最新 / 最热 / 名称排序）、详情（封面临摹灯箱、语音解说、章节导航、数字档案编号、技艺视频、同类项目）
- 非遗数字地图：六区县分布、图层切换、类别筛选、区县联动面板与排行、URL 深链
- 传承人、文化活动（在线报名）、非遗影像、公告、站内全局搜索
- 非遗商城：分类、搜索、商品详情（收藏、评价）、购物车、下单、模拟支付
- AI 问答、在线咨询、个人中心（订单、报名、收藏、咨询）

**管理后台（admin）**

- 工作台：待办提醒（待发货订单 / 待回复咨询 / 待审核报名）+ 数据概览 8 项指标
- 非遗管理：分类、项目、传承人
- 活动管理：活动信息、报名审核
- 电商管理：店铺、商品分类、商品、订单发货
- 内容管理：公告、影像分类、影像、商品评价
- 数据统计：8 个统计接口 / 6 张 ECharts 图表
- 访问日志（按类型统计 + 明细分页）、订单与报名 CSV 导出

**小程序（uniapp）**

- 首页（Hero + 6 格快捷入口 + 推荐）、非遗项目（分类 / 级别筛选）与详情、非遗数字地图（与门户同源数据）、传承人、活动报名、影像、商城与购物车、订单、收藏、在线咨询、AI 问答、个人中心

完整接口清单见 [`docs/api.md`](docs/api.md)（117 个接口），表结构见 [`docs/database.md`](docs/database.md)（22 张表）。

## 关键实现

### 1. 非遗数字地图：GeoJSON → SVG 前端投影

- 边界数据：`web/public/geo/shaoxing.json`（阿里云 DataV GeoAtlas `330600_full.json`，绍兴六区县）。
- 投影：取所有坐标点的外接矩形（bbox）→ 等比缩放至 `780 × 660` 画布 → Y 轴翻转（屏幕坐标系向下）→ 生成 SVG `path`，`fill-rule="evenodd"` 正确处理带洞多边形。
- 标注点：对每个区县的所有环做**多边形面积加权质心**计算，避免细长区域质心落到边界外。
- 交互：`props.counts` 驱动每个区县的数字徽标，`active` 高亮并显示金色脉冲圈；点击向父组件 `emit('select', name)`，右侧面板与列表随之联动。
- 小程序因原生 `map` 组件需要地图密钥，改为静态透明 PNG 底图 + 百分比坐标绝对定位标注（越城区 57.5/24.6、柯桥区 49.2/33.4、上虞区 73.6/32.4、诸暨市 30.1/55.3、嵊州市 63.7/64.4、新昌县 78.5/79.4），保证零配置可运行。

### 2. 多模态详情页

| 能力 | 实现 |
| --- | --- |
| 封面灯箱 | 点击封面打开全屏遮罩层，`Esc` 或点击空白关闭，右上角「⤢ 点击放大」提示 |
| 语音解说 | 浏览器原生 `SpeechSynthesisUtterance`（`zh-CN`、`rate = 0.92`），朗读「名称 + 简介 + 正文前 520 字」，按钮状态随播报开始 / 结束切换 |
| 章节导航 | `IntersectionObserver` 监听各章节位置，右侧固定目录高亮当前阅读章节，`min-width: 1400px` 才显示，不干扰窄屏阅读 |
| 数字档案编号 | 详情头部显示 `数字档案 · SXFY-0001` 虚线编号胶囊，强化「非遗档案」的展示语义 |

### 3. 个性化推荐

接口 `GET /portal/recommend/heritage?size=4`：

1. 从 `browse_log` 取当前用户最近 30 条非遗项目浏览记录，得到已看项目及其分类；
2. 在同一分类中筛选未浏览过、按浏览量排序的项目补足；
3. 数量不足时用全站热门项目补齐；
4. 未登录或无浏览记录时直接返回热门项目并返回 `strategy=hot`，前端据此显示不同的推荐说明文案。

浏览上报接口 `POST /portal/browse-log` 对游客开放，登录用户的 token 会被解析出来一并记录，因此推荐会随用户浏览行为变化。

### 4. 接口容错：空参数不再 500

小程序 `uni.request` 会把 `null` 序列化为查询串里的字符串 `"null"`，后端 `Long` 参数绑定时会抛出 `NumberFormatException` 并返回 500。系统做了两层防护：

- 前端：`uniapp/src/utils/request.js` 的 `get()` 统一清理 `null / undefined / ""` 参数；
- 后端：`WebConfig#addFormatters` 注册 `String → Long / Integer` 转换器，将 `"null"`、`"undefined"`、空串视为 `null`，对所有接口兜底。

### 5. 统一返回与鉴权

- 返回体：`{ "code": 200, "message": "操作成功", "data": ... }`；分页数据为 `{ current, pages, records, size, total }`。
- 路由分区：`/portal/**` 公开、`/app/**` 需用户 token、`/admin/**` 需管理员 token、`/auth/**` 登录注册、`/common/upload` 文件上传、`/uploads/**` 静态资源。
- JWT：`JwtInterceptor` 解析 `Authorization: Bearer <token>`，写入 `UserContext`，请求结束后清理；401 由前端拦截器统一跳转登录页。

## 文档导航

| 文档 | 内容 |
| --- | --- |
| [`docs/architecture.md`](docs/architecture.md) | 系统架构、模块划分、请求链路、前端路由、设计取舍 |
| [`docs/database.md`](docs/database.md) | 22 张表的字段字典与实体关系图 |
| [`docs/api.md`](docs/api.md) | 117 个接口清单（方法、路径、说明） |
| [`docs/design-system.md`](docs/design-system.md) | 「墨韵越州」设计系统的色板、字体、组件规范 |
| [`docs/deployment.md`](docs/deployment.md) | 生产构建、Nginx 配置、环境变量与部署步骤 |
| [`CHANGELOG.md`](CHANGELOG.md) | 版本变更记录 |

## 常见问题

1. **页面显示「暂无数据」**：先确认后端已启动（访问 `http://localhost:8080/portal/heritage/page` 有返回），再刷新页面。
2. **图片 404**：检查 `uploads/` 目录是否完整，后端资源映射为 `file:${file.upload-path}`。
3. **端口被占用**：Vite 会自动顺延端口，以控制台输出地址为准；后端端口在 `application.yaml` 的 `server.port` 修改。
4. **小程序请求失败**：微信开发者工具勾选「不校验合法域名」，并确认 `uniapp/src/utils/config.js` 中 `BASE_URL` 可访问。
5. **AI 问答报错**：检查 `application.yaml` 中 `deepseek.api-key` 是否已填写且余额充足；未配置密钥不影响其他功能。
6. **克隆后后端启动失败**：`application.yaml` 不在仓库中，请先从 `application.example.yaml` 复制一份并修改数据库连接。

## 路线图

- [x] 门户 / 后台 / 小程序三端基础功能
- [x] 非遗数字地图（Web SVG 投影 + 小程序离线底图）
- [x] 详情页灯箱、语音解说、章节导航、数字档案编号
- [x] 个性化推荐与浏览行为记录
- [x] AI 非遗问答（DeepSeek）
- [ ] 地图热力层与非遗路线规划
- [ ] 小程序订阅消息（活动开奖 / 订单发货提醒）
- [ ] 后台内容富文本编辑器升级与图片批量上传
- [ ] 单元测试覆盖 Service 层核心逻辑

## 参考与致谢

- 地理边界数据：阿里云 DataV.GeoAtlas（`330600_full.json`）
- 非遗名录信息：绍兴市非物质文化遗产保护中心公布名录
- 指导教师：于宁宁

## 许可与素材说明

- 项目代码采用 [MIT License](LICENSE) 开源。
- `uploads/` 目录下的非遗项目、传承人、活动、商品图片与影像素材来自公开报道与官方平台（人民网浙江、新华社、浙江在线、光明图片、国家公共文化云及公开视频平台等），已按展示位置统一裁剪，**仅用于毕业设计教学展示，版权归原作者所有，不在 MIT 许可范围内，请勿用于商业用途**。
- 如需替换为自有素材，可直接在管理后台对应模块重新上传，无需改动代码。
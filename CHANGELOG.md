# 更新日志

本项目遵循 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/) 风格，版本号采用 [语义化版本](https://semver.org/lang/zh-CN/)。

## [1.0.0] - 2026-12-21

毕业设计定稿版本，三端功能完整，文档与仓库规范化完成。

### 新增

- **非遗数字地图（Web）**：`web/src/views/map/index.vue` + `web/src/components/ShaoxingMap.vue`，基于 `web/public/geo/shaoxing.json`（绍兴六区县 GeoJSON）在前端完成投影与 SVG 渲染；支持非遗项目 / 文化活动图层切换、类别筛选、区县联动面板、排行、`?region=` 深链。
- **非遗数字地图（小程序）**：`uniapp/src/pages/map/index.vue`，采用离线透明底区县轮廓 PNG + 百分比坐标标注，无需地图密钥；首页快捷入口与 `pages.json` 同步接入。
- **详情页多维展示**：封面临摹灯箱、浏览器语音合成解说、`IntersectionObserver` 章节导航、`数字档案 · SXFY-0001` 编号胶囊。
- **小程序图片预览**：非遗详情封面支持 `uni.previewImage` 大图预览。
- **接口参数容错**：`WebConfig#addFormatters` 注册 `String → Long / Integer` 转换器，统一将 `"null"`、`"undefined"`、空串视为 `null`；小程序 `utils/request.js` 的 `get()` 增加空值清理。
- **设计系统「墨韵越州」**：三端统一色板、字体、圆角、阴影与缓动变量；门户、后台、小程序全部页面按规范重做。
- **文档与仓库工程化**：`README.md`、`docs/`（架构、数据库、接口、设计系统、部署）、`CHANGELOG.md`、`LICENSE`、`.gitignore`、`.gitattributes`、`.editorconfig`、GitHub Actions CI、`application.example.yaml`。

### 变更

- 门户首页快捷入口扩展为 5 项（新增「数字地图」）；小程序首页快捷入口扩展为 6 项（新增「地图」）。
- 浏览日志 `target_type` 取值统一为：1 非遗项目、2 影像、3 商品、4 活动、5 传承人、6 公告（修正小程序影像详情与后台浏览日志页的类型映射）。

### 修复

- 小程序商城页在分类为空时把 `categoryId=null` 传给后端导致 500（`NumberFormatException`），前后端双层修复。
- 小程序 H5 端 `uni.request` GET 参数中的空值序列化问题。

## [0.9.0] - 2026-12-15

### 新增

- 非遗个性化推荐接口 `/portal/recommend/heritage`（同分类 + 热门兜底，返回 `strategy` 标识）与浏览上报 `/portal/browse-log`。
- 门户首页「猜你喜欢」推荐位、站内全局搜索、商品收藏与评价、活动在线报名。
- AI 非遗问答（DeepSeek，多会话、上下文追问）。
- 管理后台数据统计 6 张 ECharts 图表、访问日志统计、订单与报名 CSV 导出。

### 变更

- 三端统一接入 JWT 鉴权与 401 自动跳转登录。

## [0.5.0] - 2026-11-28

### 新增

- 系统骨架：Spring Boot 4.2 + MyBatis-Plus + MySQL 8.0（22 张表），门户、管理后台、小程序三端基础页面。
- 非遗项目、传承人、文化活动、公告、影像、商城（购物车、订单、模拟支付）基础流程。

[1.0.0]: https://github.com/YHHnb111/shaoxing-heritage/releases/tag/v1.0.0
[0.9.0]: https://github.com/YHHnb111/shaoxing-heritage/releases/tag/v0.9.0
[0.5.0]: https://github.com/YHHnb111/shaoxing-heritage/releases/tag/v0.5.0
# admin · 管理后台

绍兴非遗文化数字展示及资源管理系统管理端，Vue 3 + Vite 8 + Element Plus 2.14 + ECharts 6。

```bash
npm install
npm run dev      # http://localhost:5173（/api 代理至 http://localhost:8080）
npm run build    # 产物 dist/
```

默认账号：`admin / admin123`。

主要模块：

- `src/views/dashboard/` 工作台（待办提醒 + 数据概览）
- `src/views/heritage/`、`category/`、`inheritor/` 非遗资源管理
- `src/views/activity/`、`registration/` 活动与报名审核
- `src/views/shop/`、`product/`、`product-category/`、`order/`、`consultation/` 电商与咨询
- `src/views/notice/`、`video/`、`video-category/`、`browse-log/` 内容与日志
- `src/views/statistics/` 数据统计（ECharts）

全局主题覆盖在 `src/style.css`；完整说明见 [../README.md](../README.md)。
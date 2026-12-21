# web · 门户网站

绍兴非遗文化数字展示门户，Vue 3 + Vite 8 + Vue Router 4 + Pinia，纯原生 CSS 实现「墨韵越州」设计体系。

```bash
npm install
npm run dev      # http://localhost:5174（/api 代理至 http://localhost:8080）
npm run build    # 产物 dist/
```

主要页面：

- `src/views/home/` 首页（Hero、快捷入口、非遗推荐、猜你喜欢）
- `src/views/heritage/` 非遗项目列表与详情（灯箱、语音解说、章节导航、数字档案编号）
- `src/views/map/` + `src/components/ShaoxingMap.vue` 非遗数字地图（GeoJSON → SVG）
- `src/views/inheritor/`、`activity/`、`video/`、`notice/`、`shop/`、`product/`、`cart/`、`search/`、`ai/`、`consultation/`、`user/`

全局样式变量在 `src/style.css`；设计规范见 [../docs/design-system.md](../docs/design-system.md)，完整说明见 [../README.md](../README.md)。
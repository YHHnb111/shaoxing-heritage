# uniapp · 小程序 / H5

基于 uni-app（Vue 3 + Vite 5）的移动端，一套代码同时编译为 H5 与微信小程序。

```bash
npm install
npm run dev:h5          # 浏览器调试 http://localhost:5175
npm run dev:mp-weixin   # 生成 dist/dev/mp-weixin，用微信开发者工具导入
npm run build:mp-weixin # 发布构建 dist/build/mp-weixin
```

- 接口地址：`src/utils/config.js` 中的 `BASE_URL`（默认 `http://localhost:8080`；真机调试改为电脑局域网 IP）
- 请求封装：`src/utils/request.js`，`get()` 会自动剔除 `null / undefined / ""` 参数
- 页面：`src/pages/` 共 23 个页面；首页 6 格快捷入口、非遗数字地图、商城、购物车、订单、收藏、AI 问答、个人中心等
- 数字地图：`src/pages/map/index.vue`，离线轮廓底图 `src/static/map/shaoxing-map.png` + 百分比坐标标注

完整说明见 [../README.md](../README.md)。
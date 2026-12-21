# 接口文档

> 本文档根据 `backend/src/main/java/com/zyufl/backend/controller` 下的控制器源码整理，共 117 个接口。

统一返回体：`{ "code": 200, "message": "操作成功", "data": ... }`；分页数据为 `{ current, pages, records, size, total }`。

鉴权方式：登录后请求头携带 `Authorization: Bearer <token>`。`/portal/**`、`/auth/**`、`/uploads/**` 无需登录。

## 门户公开接口 <code>/portal</code>

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| `GET` | `/portal/activity/page` | 文化活动分页查询 |
| `GET` | `/portal/activity/{id}` | 文化活动详情 |
| `POST` | `/portal/browse-log` | 上报一次浏览记录（游客与登录用户均可） |
| `GET` | `/portal/category/list` | 非遗项目分类列表 |
| `GET` | `/portal/comment/list/{productId}` | 商品评价列表 |
| `GET` | `/portal/search` | 全站关键词搜索（非遗、传承人、活动、商品、公告、影像） |
| `GET` | `/portal/heritage/page` | 非遗项目分页查询（`current`、`size`、`categoryId`、`level`、`name`、`sort`：latest / hot / name） |
| `GET` | `/portal/heritage/{id}` | 非遗项目详情（同时累计浏览量） |
| `GET` | `/portal/inheritor/page` | 传承人分页查询 |
| `GET` | `/portal/inheritor/{id}` | 传承人详情 |
| `GET` | `/portal/notice/page` | 平台公告分页查询 |
| `GET` | `/portal/notice/{id}` | 公告详情 |
| `GET` | `/portal/product-category/list` | 商品分类列表 |
| `GET` | `/portal/product/page` | 商品分页查询（分类、搜索） |
| `GET` | `/portal/product/{id}` | 商品详情 |
| `GET` | `/portal/recommend/heritage` | 非遗个性化推荐（浏览记录不足时回退热门，返回 strategy 标识） |
| `GET` | `/portal/shop/list` | 店铺列表 |
| `GET` | `/portal/shop/{id}` | 店铺详情 |
| `GET` | `/portal/video-category/list` | 影像分类列表 |
| `GET` | `/portal/video/page` | 非遗影像分页查询 |
| `GET` | `/portal/video/{id}` | 影像详情 |

## 用户接口 <code>/app</code>（需登录）

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| `POST` | `/app/ai/session` | 新建 AI 对话会话 |
| `GET` | `/app/ai/session/list` | 我的 AI 会话列表 |
| `GET` | `/app/ai/message/{sessionId}` | 某个会话的消息列表 |
| `POST` | `/app/ai/chat` | 发送消息并获取 AI 回复 |
| `DELETE` | `/app/ai/session/{id}` | 删除 AI 会话 |
| `GET` | `/app/cart/list` | 购物车列表 |
| `POST` | `/app/cart` | 加入购物车 |
| `PUT` | `/app/cart` | 修改购物车数量 / 选中状态 |
| `DELETE` | `/app/cart/{id}` | 删除购物车条目 |
| `POST` | `/app/comment` | 发表商品评价 |
| `POST` | `/app/consultation` | 提交在线咨询 |
| `GET` | `/app/consultation/my` | 我的咨询列表 |
| `GET` | `/app/favorite/list` | 我的收藏列表 |
| `GET` | `/app/favorite/check/{productId}` | 查询是否已收藏该商品 |
| `POST` | `/app/favorite/{productId}` | 收藏商品 |
| `DELETE` | `/app/favorite/{productId}` | 取消收藏 |
| `POST` | `/app/order/create` | 创建订单（购物车结算或立即购买） |
| `GET` | `/app/order/page` | 我的订单分页查询 |
| `GET` | `/app/order/{id}` | 订单详情（含订单明细） |
| `PUT` | `/app/order/cancel/{id}` | 取消订单 |
| `PUT` | `/app/order/confirm/{id}` | 确认收货 |
| `PUT` | `/app/pay/mock/{orderId}` | 模拟支付（待付款 → 待发货，带状态条件保证幂等） |
| `POST` | `/app/registration/{activityId}` | 报名文化活动 |
| `GET` | `/app/registration/my` | 我的报名列表 |
| `PUT` | `/app/registration/cancel/{id}` | 取消报名 |

## 管理接口 <code>/admin</code>（需管理员）

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| `GET` | `/admin/activity/page` | 文化活动管理 · 分页查询 |
| `GET` | `/admin/activity/{id}` | 文化活动管理 · 详情 |
| `POST` | `/admin/activity` | 文化活动管理 · 新增 |
| `PUT` | `/admin/activity` | 文化活动管理 · 修改 |
| `DELETE` | `/admin/activity/{id}` | 文化活动管理 · 删除 |
| `GET` | `/admin/browse-log/page` | 浏览日志分页查询 |
| `GET` | `/admin/browse-log/type-count` | 按对象类型统计浏览量 |
| `GET` | `/admin/category/page` | 非遗分类管理 · 分页查询 |
| `GET` | `/admin/category/list` | 非遗分类管理 · 下拉列表 |
| `POST` | `/admin/category` | 非遗分类管理 · 新增 |
| `PUT` | `/admin/category` | 非遗分类管理 · 修改 |
| `DELETE` | `/admin/category/{id}` | 非遗分类管理 · 删除 |
| `GET` | `/admin/comment/page` | 商品评价分页查询 |
| `GET` | `/admin/consultation/page` | 咨询分页查询 |
| `PUT` | `/admin/consultation/reply` | 回复用户咨询 |
| `GET` | `/admin/export/orders` | 导出订单列表 CSV |
| `GET` | `/admin/export/registrations` | 导出活动报名列表 CSV |
| `GET` | `/admin/heritage/page` | 非遗项目管理 · 分页查询（`name`、`categoryId`、`level`） |
| `GET` | `/admin/heritage/{id}` | 非遗项目管理 · 详情 |
| `POST` | `/admin/heritage` | 非遗项目管理 · 新增 |
| `PUT` | `/admin/heritage` | 非遗项目管理 · 修改 |
| `DELETE` | `/admin/heritage/{id}` | 非遗项目管理 · 删除 |
| `GET` | `/admin/inheritor/page` | 传承人管理 · 分页查询 |
| `GET` | `/admin/inheritor/list` | 传承人管理 · 下拉列表 |
| `GET` | `/admin/inheritor/{id}` | 传承人管理 · 详情 |
| `POST` | `/admin/inheritor` | 传承人管理 · 新增 |
| `PUT` | `/admin/inheritor` | 传承人管理 · 修改 |
| `DELETE` | `/admin/inheritor/{id}` | 传承人管理 · 删除 |
| `GET` | `/admin/notice/page` | 公告管理 · 分页查询 |
| `POST` | `/admin/notice` | 公告管理 · 新增 |
| `PUT` | `/admin/notice` | 公告管理 · 修改 |
| `DELETE` | `/admin/notice/{id}` | 公告管理 · 删除 |
| `GET` | `/admin/order/page` | 订单分页查询 |
| `PUT` | `/admin/order/ship` | 订单发货 |
| `GET` | `/admin/order/{id}` | 订单详情（含订单明细） |
| `GET` | `/admin/product-category/list` | 商品分类管理 · 下拉列表 |
| `POST` | `/admin/product-category` | 商品分类管理 · 新增 |
| `PUT` | `/admin/product-category` | 商品分类管理 · 修改 |
| `DELETE` | `/admin/product-category/{id}` | 商品分类管理 · 删除 |
| `GET` | `/admin/product/page` | 商品管理 · 分页查询 |
| `GET` | `/admin/product/{id}` | 商品管理 · 详情 |
| `POST` | `/admin/product` | 商品管理 · 新增 |
| `PUT` | `/admin/product` | 商品管理 · 修改 |
| `DELETE` | `/admin/product/{id}` | 商品管理 · 删除 |
| `GET` | `/admin/registration/page` | 活动报名分页查询 |
| `PUT` | `/admin/registration/audit/{id}/{status}` | 审核活动报名（通过 / 驳回） |
| `GET` | `/admin/shop/page` | 店铺管理 · 分页查询 |
| `GET` | `/admin/shop/list` | 店铺管理 · 下拉列表 |
| `POST` | `/admin/shop` | 店铺管理 · 新增 |
| `PUT` | `/admin/shop` | 店铺管理 · 修改 |
| `DELETE` | `/admin/shop/{id}` | 店铺管理 · 删除 |
| `GET` | `/admin/statistics/overview` | 数据概览（各模块总数） |
| `GET` | `/admin/statistics/heritage-category` | 非遗项目分类占比 |
| `GET` | `/admin/statistics/order-status` | 订单状态分布 |
| `GET` | `/admin/statistics/order-trend` | 近 7 天订单趋势 |
| `GET` | `/admin/statistics/heritage-top` | 非遗项目浏览量 Top5 |
| `GET` | `/admin/statistics/heritage-level` | 非遗名录级别分布 |
| `GET` | `/admin/statistics/browse-type` | 浏览类型分布 |
| `GET` | `/admin/statistics/browse-trend` | 浏览趋势 |
| `GET` | `/admin/video-category/list` | 影像分类管理 · 下拉列表 |
| `POST` | `/admin/video-category` | 影像分类管理 · 新增 |
| `PUT` | `/admin/video-category` | 影像分类管理 · 修改 |
| `DELETE` | `/admin/video-category/{id}` | 影像分类管理 · 删除 |
| `GET` | `/admin/video/page` | 影像管理 · 分页查询 |
| `GET` | `/admin/video/{id}` | 影像管理 · 详情 |
| `POST` | `/admin/video` | 影像管理 · 新增 |
| `PUT` | `/admin/video` | 影像管理 · 修改 |
| `DELETE` | `/admin/video/{id}` | 影像管理 · 删除 |

## 认证接口 <code>/auth</code>

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| `POST` | `/auth/login` | 登录（返回 token 与用户信息） |
| `POST` | `/auth/register` | 用户注册 |

## 公共接口 <code>/common</code>

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| `POST` | `/common/upload` | 上传图片或视频文件，返回可访问的相对路径 |

---

- 导出接口返回 `text/csv`（UTF-8 BOM），可直接用 Excel 打开。
- 上传接口返回的路径以 `/uploads/` 开头，拼接后端地址即可访问。
- 前端请求封装统一处理 `code != 200` 的情况并弹出 `message`；`code = 401` 时清除本地 token 并跳转登录页。

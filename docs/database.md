# 数据库设计

数据库名：`feiyi`，字符集 `utf8mb4`，共 **22 张表**。建库与初始数据脚本见 [`database/feiyi.sql`](../database/feiyi.sql)。

约定：所有表均使用自增主键 `id`；业务表带 `create_time` / `update_time`，多数表带 `deleted` 逻辑删除字段（MyBatis-Plus `@TableLogic`）；金额统一使用 `decimal(10,2)`。

## 一、表清单

| 表名 | 中文名 | 模块 | 字段数 | 说明 |
| --- | --- | --- | --- | --- |
| `activity` | 文化活动 | 文化活动 | 15 | 非遗活动 |
| `activity_registration` | 活动报名 | 文化活动 | 8 | 活动报名 |
| `admin` | 管理员 | 系统 | 10 | 管理员 |
| `ai_chat_message` | AI 消息 | AI 问答 | 8 | AI对话消息 |
| `ai_chat_session` | AI 会话 | AI 问答 | 6 | AI对话会话 |
| `browse_log` | 浏览日志 | 推荐与统计 | 5 | 浏览日志 |
| `cart` | 购物车 | 商城 | 7 | 购物车 |
| `category` | 非遗项目分类 | 非遗资源 | 8 | 非遗分类 |
| `consultation` | 在线咨询 | 互动 | 10 | 用户咨询 |
| `heritage` | 非遗项目 | 非遗资源 | 15 | 非遗项目 |
| `inheritor` | 非遗传承人 | 非遗资源 | 12 | 传承人 |
| `notice` | 平台公告 | 内容 | 8 | 系统公告 |
| `order_item` | 订单明细 | 商城 | 9 | 订单明细 |
| `orders` | 订单 | 商城 | 17 | 订单 |
| `product` | 商品 | 商城 | 16 | 文创商品 |
| `product_category` | 商品分类 | 商城 | 7 | 商品分类 |
| `product_comment` | 商品评价 | 商城 | 8 | 商品评价 |
| `product_favorite` | 商品收藏 | 商城 | 4 | 商品收藏 |
| `shop` | 店铺 | 商城 | 10 | 店铺信息 |
| `user` | 用户 | 系统 | 13 | 普通用户 |
| `video` | 非遗影像 | 内容 | 11 | 视频展览 |
| `video_category` | 影像分类 | 内容 | 6 | 视频分类 |

## 二、核心实体关系

```mermaid
erDiagram
    category ||--o{ heritage : "分类"
    category ||--o{ category : "父子分类"
    inheritor ||--o{ heritage : "公布/关联"
    heritage ||--o{ browse_log : "浏览统计"
    activity ||--o{ activity_registration : "报名"
    user ||--o{ activity_registration : "参与"
    shop ||--o{ product : "销售"
    product_category ||--o{ product : "归类"
    user ||--o{ cart : "加购"
    product ||--o{ cart : "被加购"
    user ||--o{ orders : "下单"
    orders ||--o{ order_item : "包含"
    product ||--o{ order_item : "交易快照"
    product ||--o{ product_comment : "评价"
    user ||--o{ product_comment : "撰写"
    product ||--o{ product_favorite : "收藏"
    user ||--o{ product_favorite : "收藏"
    user ||--o{ consultation : "咨询"
    user ||--o{ browse_log : "行为日志"
    user ||--o{ ai_chat_session : "会话"
    ai_chat_session ||--o{ ai_chat_message : "消息"
    video_category ||--o{ video : "归类"
```

> 说明：项目未建立数据库外键约束，关系在应用层（Service 查询与级联处理）中维护，降低演示环境迁移成本。

### 当前演示数据规模

| 表 | 记录数 | 说明 |
| --- | ---: | --- |
| `heritage` | 38 | 国家级 26 项、省级 12 项，覆盖 9 个分类与绍兴六区县 |
| `category` | 9 | 传统技艺、传统美术、传统音乐、传统戏剧、曲艺、民俗、民间文学、传统体育游艺与杂技、传统医药 |
| `inheritor` | 18 | 国家级 14 位、省级 3 位、市级 1 位 |
| `activity` | 9 | 线下体验、文艺演出、民俗展演 |
| `product_category` | 4 | 非遗周边、酒水茶饮、手作器物、风物特产 |
| `product` | 12 | 含本轮新增 8 款非遗文创与风物商品 |
| `notice` | 6 | 平台公告 |
| `product_comment` | 11 | 商品评价 |
| `video` / `video_category` | 2 / 2 | 非遗影像 |

## 三、数据字典

### 文化活动 `activity`

非遗活动。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `title` | `varchar(100)` | 否 |  |  | 活动标题 |
| `type` | `varchar(50)` | 是 |  |  | 活动类型 |
| `cover_image` | `varchar(255)` | 是 |  |  | 封面图 |
| `location` | `varchar(200)` | 是 |  |  | 活动地点 |
| `start_time` | `datetime` | 是 |  |  | 开始时间 |
| `end_time` | `datetime` | 是 |  |  | 结束时间 |
| `signup_deadline` | `datetime` | 是 |  |  | 报名截止时间 |
| `max_count` | `int` | 否 | `0` |  | 人数上限 |
| `signed_count` | `int` | 否 | `0` |  | 已报名人数 |
| `content` | `text` | 是 |  |  | 活动详情 |
| `status` | `tinyint` | 否 | `1` |  | 状态 1开启 0关闭 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 活动报名 `activity_registration`

活动报名。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `activity_id` | `bigint unsigned` | 否 |  |  | 活动id |
| `user_id` | `bigint unsigned` | 否 |  |  | 用户id |
| `status` | `tinyint` | 否 | `0` |  | 状态 0待审核 1通过 2拒绝 3已取消 |
| `remark` | `varchar(255)` | 是 |  |  | 备注 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 管理员 `admin`

管理员。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `username` | `varchar(50)` | 否 |  |  | 登录账号 |
| `password` | `varchar(100)` | 否 |  |  | 密码 |
| `real_name` | `varchar(50)` | 是 |  |  | 真实姓名 |
| `avatar` | `varchar(255)` | 是 |  |  | 头像 |
| `phone` | `varchar(20)` | 是 |  |  | 手机号 |
| `status` | `tinyint` | 否 | `1` |  | 状态 1正常 0禁用 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### AI 消息 `ai_chat_message`

AI对话消息。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `session_id` | `bigint unsigned` | 否 |  |  | 会话id |
| `user_id` | `bigint unsigned` | 否 |  |  | 用户id |
| `role` | `varchar(20)` | 否 |  |  | 角色：user用户 assistant AI |
| `content` | `text` | 否 |  |  | 消息内容 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### AI 会话 `ai_chat_session`

AI对话会话。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `user_id` | `bigint unsigned` | 否 |  |  | 用户id |
| `title` | `varchar(100)` | 否 | `新对话` |  | 会话标题 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 浏览日志 `browse_log`

浏览日志。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `user_id` | `bigint unsigned` | 是 |  |  | 用户id |
| `target_type` | `tinyint` | 否 |  |  | 目标类型 1非遗 2视频 3商品 |
| `target_id` | `bigint unsigned` | 否 |  |  | 目标id |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |

### 购物车 `cart`

购物车。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `user_id` | `bigint unsigned` | 否 |  |  | 用户id |
| `product_id` | `bigint unsigned` | 否 |  |  | 商品id |
| `quantity` | `int` | 否 | `1` |  | 数量 |
| `selected` | `tinyint` | 否 | `1` |  | 是否勾选 1是 0否 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |

### 非遗项目分类 `category`

非遗分类。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `name` | `varchar(50)` | 否 |  |  | 分类名称 |
| `parent_id` | `bigint unsigned` | 是 | `0` |  | 父级id 0为顶级 |
| `sort` | `int` | 是 | `0` |  | 排序 |
| `description` | `varchar(255)` | 是 |  |  | 描述 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 在线咨询 `consultation`

用户咨询。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `user_id` | `bigint unsigned` | 否 |  |  | 用户id |
| `title` | `varchar(100)` | 是 |  |  | 咨询标题 |
| `content` | `varchar(500)` | 否 |  |  | 咨询内容 |
| `reply` | `varchar(500)` | 是 |  |  | 回复内容 |
| `reply_time` | `datetime` | 是 |  |  | 回复时间 |
| `status` | `tinyint` | 否 | `0` |  | 0待回复 1已回复 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 非遗项目 `heritage`

非遗项目。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `category_id` | `bigint unsigned` | 否 |  |  | 分类id |
| `inheritor_id` | `bigint unsigned` | 是 |  |  | 传承人id |
| `name` | `varchar(100)` | 否 |  |  | 项目名称 |
| `level` | `varchar(50)` | 是 |  |  | 项目级别 |
| `region` | `varchar(100)` | 是 |  |  | 申报地 |
| `cover_image` | `varchar(255)` | 是 |  |  | 封面图 |
| `video_url` | `varchar(255)` | 是 |  |  | 视频地址 |
| `description` | `varchar(500)` | 是 |  |  | 简介 |
| `content` | `text` | 是 |  |  | 富文本详情 |
| `view_count` | `bigint` | 否 | `0` |  | 浏览量 |
| `status` | `tinyint` | 否 | `1` |  | 状态 1上架 0下架 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 非遗传承人 `inheritor`

传承人。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `name` | `varchar(50)` | 否 |  |  | 姓名 |
| `gender` | `tinyint` | 是 | `1` |  | 性别 1男 2女 |
| `avatar` | `varchar(255)` | 是 |  |  | 头像 |
| `heritage_id` | `bigint unsigned` | 是 |  |  | 代表项目id |
| `level` | `varchar(50)` | 是 |  |  | 传承级别 |
| `region` | `varchar(100)` | 是 |  |  | 所在地区 |
| `intro` | `varchar(500)` | 是 |  |  | 简介 |
| `content` | `text` | 是 |  |  | 富文本详情 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 平台公告 `notice`

系统公告。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `title` | `varchar(100)` | 否 |  |  | 公告标题 |
| `content` | `text` | 是 |  |  | 公告内容 |
| `status` | `tinyint` | 否 | `1` |  | 状态 1发布 0草稿 |
| `publish_time` | `datetime` | 是 |  |  | 发布时间 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 订单明细 `order_item`

订单明细。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `order_id` | `bigint unsigned` | 否 |  |  | 订单id |
| `product_id` | `bigint unsigned` | 否 |  |  | 商品id |
| `product_name` | `varchar(100)` | 是 |  |  | 商品名称快照 |
| `product_image` | `varchar(255)` | 是 |  |  | 商品图片快照 |
| `price` | `decimal(10,2)` | 否 |  |  | 下单单价 |
| `quantity` | `int` | 否 | `1` |  | 数量 |
| `total_amount` | `decimal(10,2)` | 否 |  |  | 小计 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |

### 订单 `orders`

订单。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `order_no` | `varchar(32)` | 否 |  |  | 订单编号 |
| `user_id` | `bigint unsigned` | 否 |  |  | 用户id |
| `total_amount` | `decimal(10,2)` | 否 | `0.00` |  | 订单总额 |
| `pay_amount` | `decimal(10,2)` | 是 |  |  | 实付金额 |
| `status` | `tinyint` | 否 | `0` |  | 0待付款 1待发货 2待收货 3已完成 4退款 5已取消 |
| `pay_type` | `tinyint` | 是 |  |  | 支付方式 1支付宝 |
| `pay_time` | `datetime` | 是 |  |  | 支付时间 |
| `shipping_name` | `varchar(50)` | 是 |  |  | 收货人 |
| `shipping_phone` | `varchar(20)` | 是 |  |  | 收货电话 |
| `shipping_address` | `varchar(255)` | 是 |  |  | 收货地址 |
| `logistics_company` | `varchar(50)` | 是 |  |  | 物流公司 |
| `logistics_no` | `varchar(50)` | 是 |  |  | 物流单号 |
| `remark` | `varchar(255)` | 是 |  |  | 备注 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 商品 `product`

文创商品。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `shop_id` | `bigint unsigned` | 否 |  |  | 店铺id |
| `category_id` | `bigint unsigned` | 否 |  |  | 分类id |
| `name` | `varchar(100)` | 否 |  |  | 商品名称 |
| `cover_image` | `varchar(255)` | 是 |  |  | 封面图 |
| `images` | `text` | 是 |  |  | 图片集合(JSON) |
| `price` | `decimal(10,2)` | 否 | `0.00` |  | 售价 |
| `original_price` | `decimal(10,2)` | 是 |  |  | 原价 |
| `stock` | `int` | 否 | `0` |  | 库存 |
| `sales` | `int` | 否 | `0` |  | 销量 |
| `description` | `varchar(500)` | 是 |  |  | 简介 |
| `content` | `text` | 是 |  |  | 富文本详情 |
| `status` | `tinyint` | 否 | `1` |  | 状态 1上架 0下架 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 商品分类 `product_category`

商品分类。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `name` | `varchar(50)` | 否 |  |  | 分类名称 |
| `parent_id` | `bigint unsigned` | 是 | `0` |  | 父级id |
| `sort` | `int` | 是 | `0` |  | 排序 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 商品评价 `product_comment`

商品评价。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `product_id` | `bigint unsigned` | 否 |  |  | 商品id |
| `user_id` | `bigint unsigned` | 否 |  |  | 用户id |
| `order_id` | `bigint unsigned` | 是 |  |  | 订单id |
| `score` | `tinyint` | 否 | `5` |  | 评分1-5 |
| `content` | `varchar(500)` | 是 |  |  | 评价内容 |
| `images` | `text` | 是 |  |  | 评价图片(JSON) |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |

### 商品收藏 `product_favorite`

商品收藏。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `user_id` | `bigint unsigned` | 否 |  |  | 用户id |
| `product_id` | `bigint unsigned` | 否 |  |  | 商品id |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |

### 店铺 `shop`

店铺信息。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `name` | `varchar(100)` | 否 |  |  | 店铺名称 |
| `logo` | `varchar(255)` | 是 |  |  | 店铺logo |
| `owner` | `varchar(50)` | 是 |  |  | 店主 |
| `phone` | `varchar(20)` | 是 |  |  | 联系电话 |
| `description` | `varchar(500)` | 是 |  |  | 店铺简介 |
| `status` | `tinyint` | 否 | `1` |  | 状态 1营业 0停业 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 用户 `user`

普通用户。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `username` | `varchar(50)` | 否 |  |  | 登录账号 |
| `password` | `varchar(100)` | 否 |  |  | 密码 |
| `nickname` | `varchar(50)` | 是 |  |  | 昵称 |
| `real_name` | `varchar(50)` | 是 |  |  | 真实姓名 |
| `avatar` | `varchar(255)` | 是 |  |  | 头像 |
| `gender` | `tinyint` | 是 | `0` |  | 性别 0未知 1男 2女 |
| `phone` | `varchar(20)` | 是 |  |  | 手机号 |
| `email` | `varchar(100)` | 是 |  |  | 邮箱 |
| `status` | `tinyint` | 否 | `1` |  | 状态 1正常 0禁用 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 非遗影像 `video`

视频展览。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `category_id` | `bigint unsigned` | 否 |  |  | 分类id |
| `title` | `varchar(100)` | 否 |  |  | 视频标题 |
| `cover_image` | `varchar(255)` | 是 |  |  | 封面图 |
| `video_url` | `varchar(255)` | 否 |  |  | 视频地址 |
| `duration` | `varchar(20)` | 是 |  |  | 时长 |
| `view_count` | `bigint` | 否 | `0` |  | 浏览量 |
| `content` | `varchar(500)` | 是 |  |  | 简介 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |

### 影像分类 `video_category`

视频分类。

| 字段 | 类型 | 允许空 | 默认值 | 键 | 说明 |
| --- | --- | --- | --- | --- | --- |
| `id` | `bigint unsigned` | 否 |  |  | 主键 |
| `name` | `varchar(50)` | 否 |  |  | 分类名称 |
| `sort` | `int` | 是 | `0` |  | 排序 |
| `create_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 创建时间 |
| `update_time` | `datetime` | 是 | `CURRENT_TIMESTAMP` |  | 更新时间 |
| `deleted` | `tinyint` | 否 | `0` |  | 逻辑删除 |


-- ============================================================
-- 绍兴非遗文化数字展示及资源管理系统 建表脚本
-- 数据库: feiyi  字符集: utf8mb4  引擎: InnoDB
-- ============================================================

-- ---------- 1. 管理员 ----------
CREATE TABLE admin (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  username    VARCHAR(50)  NOT NULL COMMENT '登录账号',
  password    VARCHAR(100) NOT NULL COMMENT '密码',
  real_name   VARCHAR(50)  DEFAULT NULL COMMENT '真实姓名',
  avatar      VARCHAR(255) DEFAULT NULL COMMENT '头像',
  phone       VARCHAR(20)  DEFAULT NULL COMMENT '手机号',
  status      TINYINT      NOT NULL DEFAULT 1 COMMENT '状态 1正常 0禁用',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  UNIQUE KEY uk_admin_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='管理员';

-- ---------- 2. 普通用户 ----------
CREATE TABLE user (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  username    VARCHAR(50)  NOT NULL COMMENT '登录账号',
  password    VARCHAR(100) NOT NULL COMMENT '密码',
  nickname    VARCHAR(50)  DEFAULT NULL COMMENT '昵称',
  real_name   VARCHAR(50)  DEFAULT NULL COMMENT '真实姓名',
  avatar      VARCHAR(255) DEFAULT NULL COMMENT '头像',
  gender      TINYINT      DEFAULT 0 COMMENT '性别 0未知 1男 2女',
  phone       VARCHAR(20)  DEFAULT NULL COMMENT '手机号',
  email       VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
  status      TINYINT      NOT NULL DEFAULT 1 COMMENT '状态 1正常 0禁用',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  UNIQUE KEY uk_user_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='普通用户';

-- ---------- 3. 非遗分类 ----------
CREATE TABLE category (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  name        VARCHAR(50) NOT NULL COMMENT '分类名称',
  parent_id   BIGINT UNSIGNED DEFAULT 0 COMMENT '父级id 0为顶级',
  sort        INT          DEFAULT 0 COMMENT '排序',
  description VARCHAR(255) DEFAULT NULL COMMENT '描述',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  KEY idx_parent (parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='非遗分类';

-- ---------- 4. 非遗项目 ----------
CREATE TABLE heritage (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  category_id BIGINT UNSIGNED NOT NULL COMMENT '分类id',
  inheritor_id BIGINT UNSIGNED DEFAULT NULL COMMENT '传承人id',
  name        VARCHAR(100) NOT NULL COMMENT '项目名称',
  level       VARCHAR(50)  DEFAULT NULL COMMENT '项目级别',
  region      VARCHAR(100) DEFAULT NULL COMMENT '申报地',
  cover_image VARCHAR(255) DEFAULT NULL COMMENT '封面图',
  video_url   VARCHAR(255) DEFAULT NULL COMMENT '视频地址',
  description VARCHAR(500) DEFAULT NULL COMMENT '简介',
  content     TEXT         COMMENT '富文本详情',
  view_count  BIGINT       NOT NULL DEFAULT 0 COMMENT '浏览量',
  status      TINYINT      NOT NULL DEFAULT 1 COMMENT '状态 1上架 0下架',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  KEY idx_category (category_id),
  KEY idx_inheritor (inheritor_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='非遗项目';

-- ---------- 5. 传承人 ----------
CREATE TABLE inheritor (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  name        VARCHAR(50) NOT NULL COMMENT '姓名',
  gender      TINYINT     DEFAULT 1 COMMENT '性别 1男 2女',
  avatar      VARCHAR(255) DEFAULT NULL COMMENT '头像',
  heritage_id BIGINT UNSIGNED DEFAULT NULL COMMENT '代表项目id',
  level       VARCHAR(50)  DEFAULT NULL COMMENT '传承级别',
  region      VARCHAR(100) DEFAULT NULL COMMENT '所在地区',
  intro       VARCHAR(500) DEFAULT NULL COMMENT '简介',
  content     TEXT         COMMENT '富文本详情',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  KEY idx_heritage (heritage_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='传承人';

-- ---------- 6. 非遗活动 ----------
CREATE TABLE activity (
  id             BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  title          VARCHAR(100) NOT NULL COMMENT '活动标题',
  type           VARCHAR(50)  DEFAULT NULL COMMENT '活动类型',
  cover_image    VARCHAR(255) DEFAULT NULL COMMENT '封面图',
  location       VARCHAR(200) DEFAULT NULL COMMENT '活动地点',
  start_time     DATETIME     DEFAULT NULL COMMENT '开始时间',
  end_time       DATETIME     DEFAULT NULL COMMENT '结束时间',
  signup_deadline DATETIME    DEFAULT NULL COMMENT '报名截止时间',
  max_count      INT          NOT NULL DEFAULT 0 COMMENT '人数上限',
  signed_count   INT          NOT NULL DEFAULT 0 COMMENT '已报名人数',
  content        TEXT         COMMENT '活动详情',
  status         TINYINT      NOT NULL DEFAULT 1 COMMENT '状态 1开启 0关闭',
  create_time    DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time    DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted        TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='非遗活动';

-- ---------- 7. 活动报名 ----------
CREATE TABLE activity_registration (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  activity_id BIGINT UNSIGNED NOT NULL COMMENT '活动id',
  user_id     BIGINT UNSIGNED NOT NULL COMMENT '用户id',
  status      TINYINT      NOT NULL DEFAULT 0 COMMENT '状态 0待审核 1通过 2拒绝 3已取消',
  remark      VARCHAR(255) DEFAULT NULL COMMENT '备注',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  KEY idx_activity (activity_id),
  KEY idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='活动报名';

-- ---------- 8. 店铺 ----------
CREATE TABLE shop (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  name        VARCHAR(100) NOT NULL COMMENT '店铺名称',
  logo        VARCHAR(255) DEFAULT NULL COMMENT '店铺logo',
  owner       VARCHAR(50)  DEFAULT NULL COMMENT '店主',
  phone       VARCHAR(20)  DEFAULT NULL COMMENT '联系电话',
  description VARCHAR(500) DEFAULT NULL COMMENT '店铺简介',
  status      TINYINT      NOT NULL DEFAULT 1 COMMENT '状态 1营业 0停业',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='店铺信息';

-- ---------- 9. 商品分类 ----------
CREATE TABLE product_category (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  name        VARCHAR(50) NOT NULL COMMENT '分类名称',
  parent_id   BIGINT UNSIGNED DEFAULT 0 COMMENT '父级id',
  sort        INT          DEFAULT 0 COMMENT '排序',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  KEY idx_parent (parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品分类';

-- ---------- 10. 文创商品 ----------
CREATE TABLE product (
  id             BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  shop_id        BIGINT UNSIGNED NOT NULL COMMENT '店铺id',
  category_id    BIGINT UNSIGNED NOT NULL COMMENT '分类id',
  name           VARCHAR(100) NOT NULL COMMENT '商品名称',
  cover_image    VARCHAR(255) DEFAULT NULL COMMENT '封面图',
  images         TEXT         COMMENT '图片集合(JSON)',
  price          DECIMAL(10,2) NOT NULL DEFAULT 0 COMMENT '售价',
  original_price DECIMAL(10,2) DEFAULT NULL COMMENT '原价',
  stock          INT          NOT NULL DEFAULT 0 COMMENT '库存',
  sales          INT          NOT NULL DEFAULT 0 COMMENT '销量',
  description    VARCHAR(500) DEFAULT NULL COMMENT '简介',
  content        TEXT         COMMENT '富文本详情',
  status         TINYINT      NOT NULL DEFAULT 1 COMMENT '状态 1上架 0下架',
  create_time    DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time    DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted        TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  KEY idx_shop (shop_id),
  KEY idx_category (category_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='文创商品';

-- ---------- 11. 购物车 ----------
CREATE TABLE cart (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  user_id     BIGINT UNSIGNED NOT NULL COMMENT '用户id',
  product_id  BIGINT UNSIGNED NOT NULL COMMENT '商品id',
  quantity    INT          NOT NULL DEFAULT 1 COMMENT '数量',
  selected    TINYINT      NOT NULL DEFAULT 1 COMMENT '是否勾选 1是 0否',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (id),
  KEY idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='购物车';

-- ---------- 12. 订单 ----------
CREATE TABLE orders (
  id                BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  order_no          VARCHAR(32) NOT NULL COMMENT '订单编号',
  user_id           BIGINT UNSIGNED NOT NULL COMMENT '用户id',
  total_amount      DECIMAL(10,2) NOT NULL DEFAULT 0 COMMENT '订单总额',
  pay_amount        DECIMAL(10,2) DEFAULT NULL COMMENT '实付金额',
  status            TINYINT      NOT NULL DEFAULT 0 COMMENT '0待付款 1待发货 2待收货 3已完成 4退款 5已取消',
  pay_type         TINYINT      DEFAULT NULL COMMENT '支付方式 1支付宝',
  pay_time          DATETIME     DEFAULT NULL COMMENT '支付时间',
  shipping_name     VARCHAR(50)  DEFAULT NULL COMMENT '收货人',
  shipping_phone    VARCHAR(20)  DEFAULT NULL COMMENT '收货电话',
  shipping_address  VARCHAR(255) DEFAULT NULL COMMENT '收货地址',
  logistics_company VARCHAR(50)  DEFAULT NULL COMMENT '物流公司',
  logistics_no      VARCHAR(50)  DEFAULT NULL COMMENT '物流单号',
  remark            VARCHAR(255) DEFAULT NULL COMMENT '备注',
  create_time       DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time       DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted           TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  UNIQUE KEY uk_order_no (order_no),
  KEY idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单';

-- ---------- 13. 订单明细 ----------
CREATE TABLE order_item (
  id            BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  order_id      BIGINT UNSIGNED NOT NULL COMMENT '订单id',
  product_id    BIGINT UNSIGNED NOT NULL COMMENT '商品id',
  product_name  VARCHAR(100) DEFAULT NULL COMMENT '商品名称快照',
  product_image VARCHAR(255) DEFAULT NULL COMMENT '商品图片快照',
  price         DECIMAL(10,2) NOT NULL COMMENT '下单单价',
  quantity      INT          NOT NULL DEFAULT 1 COMMENT '数量',
  total_amount  DECIMAL(10,2) NOT NULL COMMENT '小计',
  create_time   DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (id),
  KEY idx_order (order_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单明细';

-- ---------- 14. 商品评价 ----------
CREATE TABLE product_comment (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  product_id  BIGINT UNSIGNED NOT NULL COMMENT '商品id',
  user_id     BIGINT UNSIGNED NOT NULL COMMENT '用户id',
  order_id    BIGINT UNSIGNED DEFAULT NULL COMMENT '订单id',
  score       TINYINT      NOT NULL DEFAULT 5 COMMENT '评分1-5',
  content     VARCHAR(500) DEFAULT NULL COMMENT '评价内容',
  images      TEXT         COMMENT '评价图片(JSON)',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (id),
  KEY idx_product (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品评价';

-- ---------- 15. 商品收藏 ----------
CREATE TABLE product_favorite (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  user_id     BIGINT UNSIGNED NOT NULL COMMENT '用户id',
  product_id  BIGINT UNSIGNED NOT NULL COMMENT '商品id',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (id),
  KEY idx_user (user_id),
  KEY idx_product (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品收藏';

-- ---------- 16. 用户咨询 ----------
CREATE TABLE consultation (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  user_id     BIGINT UNSIGNED NOT NULL COMMENT '用户id',
  title       VARCHAR(100) DEFAULT NULL COMMENT '咨询标题',
  content     VARCHAR(500) NOT NULL COMMENT '咨询内容',
  reply       VARCHAR(500) DEFAULT NULL COMMENT '回复内容',
  reply_time  DATETIME     DEFAULT NULL COMMENT '回复时间',
  status      TINYINT      NOT NULL DEFAULT 0 COMMENT '0待回复 1已回复',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  KEY idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户咨询';

-- ---------- 17. 系统公告 ----------
CREATE TABLE notice (
  id           BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  title        VARCHAR(100) NOT NULL COMMENT '公告标题',
  content      TEXT         COMMENT '公告内容',
  status       TINYINT      NOT NULL DEFAULT 1 COMMENT '状态 1发布 0草稿',
  publish_time DATETIME     DEFAULT NULL COMMENT '发布时间',
  create_time  DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time  DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted      TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统公告';

-- ---------- 18. 视频分类 ----------
CREATE TABLE video_category (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  name        VARCHAR(50) NOT NULL COMMENT '分类名称',
  sort        INT          DEFAULT 0 COMMENT '排序',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='视频分类';

-- ---------- 19. 视频展览 ----------
CREATE TABLE video (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  category_id BIGINT UNSIGNED NOT NULL COMMENT '分类id',
  title       VARCHAR(100) NOT NULL COMMENT '视频标题',
  cover_image VARCHAR(255) DEFAULT NULL COMMENT '封面图',
  video_url   VARCHAR(255) NOT NULL COMMENT '视频地址',
  duration    VARCHAR(20)  DEFAULT NULL COMMENT '时长',
  view_count  BIGINT       NOT NULL DEFAULT 0 COMMENT '浏览量',
  content     VARCHAR(500) DEFAULT NULL COMMENT '简介',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  KEY idx_category (category_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='视频展览';

-- ---------- 20. 浏览日志 ----------
CREATE TABLE browse_log (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  user_id     BIGINT UNSIGNED DEFAULT NULL COMMENT '用户id',
  target_type TINYINT      NOT NULL COMMENT '目标类型 1非遗 2视频 3商品',
  target_id   BIGINT UNSIGNED NOT NULL COMMENT '目标id',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (id),
  KEY idx_target (target_type, target_id),
  KEY idx_time (create_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='浏览日志';

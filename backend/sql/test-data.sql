-- ============================================================
-- 绍兴非遗系统 测试数据（演示用，可重复执行前先清理）
-- 图片使用 picsum.photos 占位图，真实环境可在管理后台替换为实拍图
-- ============================================================

-- 清理旧测试数据（按外键依赖倒序）
DELETE FROM video;
DELETE FROM video_category;
DELETE FROM product;
DELETE FROM shop;
DELETE FROM notice;
DELETE FROM consultation;
DELETE FROM activity;
DELETE FROM inheritor;
DELETE FROM heritage;

-- ---------- 视频分类 ----------
INSERT INTO video_category (id, name, sort) VALUES
  (1, '技艺展示', 1),
  (2, '戏曲欣赏', 2);

-- ---------- 非遗项目（传承人先留空，后补） ----------
INSERT INTO heritage
  (id, category_id, inheritor_id, name, level, region, cover_image, video_url, description, content, view_count, status)
VALUES
  (1, 1, NULL, '绍兴黄酒酿制技艺', '国家级非物质文化遗产', '浙江绍兴',
   'https://picsum.photos/seed/huangjiu1/600/400',
   'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4',
   '绍兴黄酒是中国历史最悠久的黄酒之一，其酿制技艺以糯米、小麦、水为原料，经浸米、蒸饭、发酵、压榨、封坛等多道工序，历时数年陈酿而成。',
   '绍兴黄酒酿制技艺是国家级非物质文化遗产代表性项目。\n\n绍兴黄酒古称"越酒"，距今已有两千多年历史。其酿制遵循"天有时、地有气、材有美、工有巧"的理念，严格按照节气进行，冬酿夏藏。\n\n主要工序包括：浸米、蒸饭、落缸发酵、开耙、灌坛、后发酵、压榨、澄清、煎酒、封坛陈贮。一坛好酒往往需要数年甚至数十年的陈酿。',
   328, 1),
  (2, 3, NULL, '越剧', '国家级非物质文化遗产', '浙江绍兴',
   'https://picsum.photos/seed/yueju2/600/400',
   'https://www.w3schools.com/html/mov_bbb.mp4',
   '越剧发源于浙江嵊州，是中国第二大剧种，长于抒情、唱腔婉转优美，以《梁山伯与祝英台》《红楼梦》等经典剧目闻名。',
   '越剧是发源于浙江嵊州、兴盛于上海的国家级非物质文化遗产。\n\n越剧前身是清末嵊州一带的"落地唱书"，后逐步发展为女子越剧，形成了柔美细腻、清丽婉约的艺术风格。\n\n代表剧目有《梁山伯与祝英台》《红楼梦》《西厢记》《祥林嫂》等，著名流派包括袁派、尹派、范派、傅派等。',
   256, 1),
  (3, 2, NULL, '兰亭书法艺术', '浙江省级非物质文化遗产', '浙江绍兴',
   'https://picsum.photos/seed/shufa3/600/400',
   NULL,
   '绍兴兰亭是"书圣"王羲之写下"天下第一行书"《兰亭集序》之地，兰亭书法艺术传承千年，是中华书法文化的重要象征。',
   '兰亭书法艺术以绍兴兰亭为发源地，传承魏晋以来的书法文脉。\n\n东晋永和九年，王羲之与友人会于会稽山阴之兰亭，乘兴写下被誉为"天下第一行书"的《兰亭集序》。\n\n绍兴至今保留着临池习字、修禊雅集、曲水流觞等传统，书法教育与兰亭书法节成为这一非遗项目的重要载体。',
   142, 1);

-- ---------- 传承人 ----------
INSERT INTO inheritor
  (id, name, gender, avatar, heritage_id, level, region, intro, content)
VALUES
  (1, '王阿牛', 1, 'https://picsum.photos/seed/face1/200/200', 1,
   '国家级代表性传承人', '浙江绍兴',
   '从事黄酒酿制六十余年，精通开耙、发酵等核心技艺，是绍兴黄酒行业的资深酿酒大师。',
   '王阿牛，国家级非物质文化遗产绍兴黄酒酿制技艺代表性传承人。\n\n他十六岁进入酒坊学艺，师从名家，一生专注于黄酒酿造，尤其擅长把握发酵"开耙"时机，被业内称为"酒头脑"。\n\n如今他仍坚持带徒传艺，致力于让千年黄酒酿造技艺薪火相传。'),
  (2, '李春香', 2, 'https://picsum.photos/seed/face2/200/200', 2,
   '国家级代表性传承人', '浙江绍兴',
   '越剧表演艺术家，工花旦，唱腔清丽，塑造了多个经典舞台形象。',
   '李春香，国家级非物质文化遗产越剧代表性传承人，国家一级演员。\n\n她工花旦，师承袁派，嗓音甜美、表演细腻，曾主演《红楼梦》《西厢记》等剧目。\n\n退休后长期从事越剧教学与推广，培养了大批青年越剧演员。'),
  (3, '张墨池', 1, 'https://picsum.photos/seed/face3/200/200', 3,
   '省级代表性传承人', '浙江绍兴',
   '知名书法家，深耕二王笔法，常年致力于兰亭书法的普及与传承。',
   '张墨池，浙江省级非物质文化遗产兰亭书法艺术代表性传承人。\n\n他自幼习字，专攻王羲之、王献之笔法，作品多次入选全国书法展。\n\n近年来在兰亭开设书法课堂，面向青少年开展书法启蒙与雅集活动。');

-- 回填非遗项目的传承人
UPDATE heritage SET inheritor_id = 1 WHERE id = 1;
UPDATE heritage SET inheritor_id = 2 WHERE id = 2;
UPDATE heritage SET inheritor_id = 3 WHERE id = 3;

-- ---------- 活动 ----------
INSERT INTO activity
  (id, title, type, cover_image, location, start_time, end_time, signup_deadline,
   max_count, signed_count, content, status)
VALUES
  (1, '绍兴黄酒文化节·手工酿酒体验', '线下体验',
   'https://picsum.photos/seed/act1/600/400', '绍兴黄酒博物馆',
   '2026-12-15 09:00:00', '2026-12-15 17:00:00', '2026-12-14 18:00:00',
   50, 12,
   '走进黄酒博物馆，跟随国家级传承人了解黄酒千年历史，亲手体验拌料、落缸等酿酒工序，品鉴陈年佳酿。\n\n活动流程：\n1. 参观黄酒博物馆\n2. 传承人讲解酿造技艺\n3. 手工酿酒体验\n4. 黄酒品鉴与封坛留念',
   1),
  (2, '越剧经典剧目展演', '文艺演出',
   'https://picsum.photos/seed/act2/600/400', '绍兴大剧院',
   '2026-12-20 19:00:00', '2026-12-20 21:30:00', '2026-12-19 20:00:00',
   300, 86,
   '由知名越剧表演艺术家领衔，带来《梁山伯与祝英台》《红楼梦》经典选段，一场不可错过的江南戏曲盛宴。\n\n演出时长约150分钟，含中场休息。',
   1);

-- ---------- 公告 ----------
INSERT INTO notice (id, title, content, status, publish_time) VALUES
  (1, '绍兴非遗数字展示平台正式上线',
   '绍兴非遗文化数字展示及资源管理平台今日正式上线！平台汇聚非遗项目、传承人、文化活动、非遗影像与文创商城，欢迎广大市民游客浏览体验，共同守护绍兴优秀传统文化。',
   1, '2026-11-20 10:00:00'),
  (2, '关于举办2026非遗活动周的通知',
   '2026年12月15日至20日，我市将举办非遗活动周，期间开展黄酒文化节、越剧展演、书法雅集等系列活动，现开放线上报名，名额有限，报满即止。',
   1, '2026-11-25 09:30:00');

-- ---------- 店铺 ----------
INSERT INTO shop (id, name, logo, owner, phone, description, status) VALUES
  (1, '绍兴非遗文创馆', 'https://picsum.photos/seed/shop1/200/200',
   '文创馆运营组', '0575-88888888',
   '官方授权非遗文创店铺，汇集黄酒、越剧、书法等主题文创产品，传承绍兴文化之美。', 1);

-- ---------- 商品 ----------
INSERT INTO product
  (id, shop_id, category_id, name, cover_image, images, price, original_price,
   stock, sales, description, content, status)
VALUES
  (1, 1, 1, '绍兴黄酒十年陈酿礼盒',
   'https://picsum.photos/seed/p1/600/600',
   '["https://picsum.photos/seed/p1a/600/600","https://picsum.photos/seed/p1b/600/600","https://picsum.photos/seed/p1c/600/600"]',
   128.00, 168.00, 100, 45,
   '精选十年陈酿绍兴黄酒，传统陶坛封存，礼盒包装，送礼自饮两相宜。',
   '绍兴黄酒十年陈酿礼盒，采用传统工艺冬酿，陶坛封存陈化十年。\n\n酒体琥珀透亮、醇香浓郁，含礼盒装500ml×2瓶，附手提袋。',
   1),
  (2, 1, 1, '越剧主题文创书签套装',
   'https://picsum.photos/seed/p2/600/600',
   '["https://picsum.photos/seed/p2a/600/600","https://picsum.photos/seed/p2b/600/600"]',
   29.90, 39.00, 200, 132,
   '取材越剧经典人物与水袖元素，黄铜烤漆工艺，一套六枚，精致雅致。',
   '越剧主题文创书签套装，一套六枚，以《梁山伯与祝英台》《红楼梦》等经典剧目人物为设计灵感。\n\n黄铜材质、镂空烤漆，配流苏，是阅读与收藏的雅致小物。',
   1),
  (3, 1, 1, '兰亭序书法折扇',
   'https://picsum.photos/seed/p3/600/600',
   '["https://picsum.photos/seed/p3a/600/600","https://picsum.photos/seed/p3b/600/600"]',
   45.00, 58.00, 80, 67,
   '扇面影印《兰亭集序》，竹骨绢面，古风雅韵，纳凉陈设皆宜。',
   '兰亭序书法折扇，以书圣王羲之《兰亭集序》为扇面主题。\n\n优质竹骨、绢布扇面，展开约33cm，配扇套，兼具实用与收藏价值。',
   1);

-- ---------- 视频 ----------
INSERT INTO video
  (id, category_id, title, cover_image, video_url, duration, view_count, content)
VALUES
  (1, 1, '一片桑叶到一坛酒·黄酒酿制全流程',
   'https://picsum.photos/seed/v1/600/400',
   'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4',
   '08:30', 198,
   '完整记录绍兴黄酒从浸米、蒸饭、发酵到压榨、封坛的传统酿造全流程。'),
  (2, 2, '越剧《梁山伯与祝英台》经典选段',
   'https://picsum.photos/seed/v2/600/400',
   'https://www.w3schools.com/html/mov_bbb.mp4',
   '05:20', 274,
   '越剧名家演绎《梁祝》十八相送经典选段，唱腔婉转、情意绵长。');

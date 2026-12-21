-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: feiyi
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `feiyi`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `feiyi` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `feiyi`;

--
-- Table structure for table `activity`
--

DROP TABLE IF EXISTS `activity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title` varchar(100) NOT NULL COMMENT '活动标题',
  `type` varchar(50) DEFAULT NULL COMMENT '活动类型',
  `cover_image` varchar(255) DEFAULT NULL COMMENT '封面图',
  `location` varchar(200) DEFAULT NULL COMMENT '活动地点',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `signup_deadline` datetime DEFAULT NULL COMMENT '报名截止时间',
  `max_count` int NOT NULL DEFAULT '0' COMMENT '人数上限',
  `signed_count` int NOT NULL DEFAULT '0' COMMENT '已报名人数',
  `content` text COMMENT '活动详情',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态 1开启 0关闭',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='非遗活动';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity`
--

LOCK TABLES `activity` WRITE;
/*!40000 ALTER TABLE `activity` DISABLE KEYS */;
INSERT INTO `activity` VALUES (1,'绍兴黄酒冬酿体验营','线下体验','/uploads/activity/activity_huangjiu.jpg','中国黄酒博物馆（绍兴市越城区光相桥）','2026-12-20 09:00:00','2026-12-20 16:30:00','2026-12-18 18:00:00',40,12,'走进中国黄酒博物馆，跟随酿酒师傅了解绍兴黄酒两千五百余年的酿造历史，并亲手体验冬酿工序。\n\n活动安排：\n1. 参观黄酒博物馆展厅，了解黄酒起源、品类与鉴湖水系\n2. 师傅讲解酒药、麦曲制作与开耙要领\n3. 亲手体验浸米、蒸饭、落缸拌曲\n4. 品鉴元红、加饭、善酿、香雪四类酒样\n5. 封坛留念，领取体验证书\n\n时长约六小时，含午餐。建议穿着便于活动的衣物，现场提供围裙与手套。',1,'2026-11-28 14:03:34','2026-12-15 22:25:31',0),(2,'越剧经典折子戏专场','文艺演出','/uploads/activity/activity_yueju.jpg','绍兴大剧院（越城区解放北路）','2027-01-10 19:30:00','2027-01-10 21:30:00','2027-01-08 20:00:00',300,87,'由绍兴本地院团联袂献演，选取越剧流传最广的经典折子，一晚看尽江南戏曲的婉转清丽。\n\n演出剧目：\n1.《梁山伯与祝英台·十八相送》\n2.《红楼梦·黛玉葬花》\n3.《西厢记·拷红》\n4.《祥林嫂·祝福》\n5.《五女拜寿·奉汤》\n\n演出时长约一百二十分钟，含中场休息十五分钟。凭电子票入场，提前三十分钟检票。',1,'2026-11-28 14:03:34','2026-12-15 22:25:31',0),(3,'水乡社戏·鲁镇夜戏台','民俗展演','/uploads/activity/activity_zhan.jpg','柯岩风景区鲁镇水上戏台','2026-12-28 18:30:00','2026-12-28 20:30:00','2026-12-26 18:00:00',120,46,'入夜后的鲁镇，水上戏台灯火通明，观众乘乌篷船围台而坐，看一场鲁迅笔下的社戏。\n\n演出内容：\n1. 社戏《祥林嫂》选段\n2. 绍兴莲花落《翠姐姐回娘家》选段\n3. 水上戏台民俗表演\n\n每船限乘四人，活动含乌篷船往返与热黄酒一盏。遇雨顺延，具体以短信通知为准。',1,'2026-12-15 22:25:42','2026-12-15 22:25:42',0),(4,'安昌腊肠冬晒季·年味市集','民俗展演','/uploads/activity/activity_lachang.jpg','柯桥区安昌古镇廊棚老街','2026-12-27 09:00:00','2026-12-27 16:30:00','2026-12-25 18:00:00',200,58,'冬日的安昌古镇，廊檐下挂满腊肠酱鸭，酱香浮动。活动带你走进千年古镇的年味现场。\n\n活动安排：\n1. 参观仁昌酱园老作坊，了解古法酿酱与腊肠制作技艺\n2. 现场观摩手工灌肠、扎肠与冬晒晾制\n3. 老师傅教做腊肠炒年糕等水乡年菜\n4. 逛年味市集，写春联、看社戏\n\n活动免费入场，体验环节需提前报名，每场限四十人。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(5,'新昌调腔经典折子戏迎春专场','文艺演出','/uploads/activity/activity_diaoqiang.jpg','新昌县文化中心大剧场','2027-01-01 19:00:00','2027-01-01 21:00:00','2026-12-30 20:00:00',280,96,'古韵调腔迎新年。新昌县调腔剧团倾情献演经典折子戏，带你聆听被誉为“中国戏曲活化石”的古老声腔。\n\n演出剧目：\n1.《北西厢·佳期》\n2.《铁冠图·煤山》\n3.《闹九江》选段\n4.《目连戏·跳无常》\n\n演出时长约一百分钟，凭电子票入场，提前三十分钟检票。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(6,'越窑青瓷拉坯体验课','线下体验','/uploads/activity/activity_qingci.jpg','上虞区越窑青瓷传承基地（上浦镇）','2027-01-09 14:00:00','2027-01-09 16:30:00','2027-01-07 18:00:00',20,12,'走进“世界青瓷之源”上虞，在师傅指导下亲手体验越窑青瓷拉坯成型的乐趣。\n\n活动安排：\n1. 参观越窑青瓷展陈，认识“千峰翠色”的釉色之美\n2. 传承人讲解瓷土配制与拉坯要领\n3. 亲手拉坯、修坯，制作一件属于自己的青瓷小杯\n4. 作品统一施釉烧制后寄送到家\n\n体验费用含陶泥与烧制，建议穿着耐脏衣物，指甲修剪整齐。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(7,'嵊州竹编亲子编织工坊','线下体验','/uploads/activity/activity_zhubian.jpg','嵊州市黄泽镇前良村竹编工坊','2027-01-16 09:30:00','2027-01-16 12:00:00','2027-01-14 18:00:00',24,15,'一根竹篾能编出多少惊喜？跟随嵊州竹编传承人认识破篾、刮青、编织的奥秘。\n\n活动安排：\n1. 参观竹编作品陈列室，观赏模拟动物与竹编提篮\n2. 传承人示范破篾抽丝\n3. 亲子合作完成一件竹编小果盘\n4. 分享交流并合影留念\n\n适合6岁以上儿童与家长共同参与，每组最多两人，材料费现场收取。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(8,'诸暨西路乱弹新春惠民专场','文艺演出','/uploads/heritage/heritage_xilu_luantan.jpg','诸暨市马剑镇文化礼堂','2027-01-23 18:30:00','2027-01-23 20:30:00','2027-01-21 18:00:00',150,42,'乡音乡韵，好戏连台。诸暨西路乱弹传承班社走进马剑镇，为乡亲们献上新春惠民演出。\n\n演出内容：\n1.《双狮图》选段\n2.《紫金鞭》选段\n3. 诸暨地方小调联唱\n4. 现场互动，学唱乱弹唱腔\n\n免费入场，座位先到先得，请提前十五分钟入场。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(9,'绍兴童谣亲子传唱会','民俗展演','/uploads/heritage/heritage_tongyao.jpg','越城区仓桥直街历史文化街区','2027-02-06 14:00:00','2027-02-06 15:30:00','2027-02-04 18:00:00',60,21,'“摇啊摇，摇到外婆桥……”在青石板与古桥边，和孩子一起学说地道的绍兴童谣。\n\n活动安排：\n1. 方言老师领唱《十二月歌》《排排坐》等经典童谣\n2. 配合拍手、跳皮筋等童谣游戏\n3. 亲子创编属于自己的童谣\n4. 颁发“童谣小传人”纪念徽章\n\n适合4至10岁儿童，免费报名，每名儿童可由一位家长陪同。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0);
/*!40000 ALTER TABLE `activity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `activity_registration`
--

DROP TABLE IF EXISTS `activity_registration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity_registration` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `activity_id` bigint unsigned NOT NULL COMMENT '活动id',
  `user_id` bigint unsigned NOT NULL COMMENT '用户id',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态 0待审核 1通过 2拒绝 3已取消',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_activity` (`activity_id`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='活动报名';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_registration`
--

LOCK TABLES `activity_registration` WRITE;
/*!40000 ALTER TABLE `activity_registration` DISABLE KEYS */;
INSERT INTO `activity_registration` VALUES (1,1,1,3,NULL,'2026-11-28 14:05:25','2026-11-28 14:05:25',0),(2,2,1,0,NULL,'2026-11-28 14:31:41','2026-11-28 14:31:41',0),(3,2,2,3,NULL,'2026-12-02 15:53:07','2026-12-02 15:53:07',0);
/*!40000 ALTER TABLE `activity_registration` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(50) NOT NULL COMMENT '登录账号',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `real_name` varchar(50) DEFAULT NULL COMMENT '真实姓名',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态 1正常 0禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_admin_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'admin','0192023a7bbd73250516f069df18b500','系统管理员',NULL,NULL,1,'2026-11-28 12:34:28','2026-11-28 12:34:28',0);
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_chat_message`
--

DROP TABLE IF EXISTS `ai_chat_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_chat_message` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `session_id` bigint unsigned NOT NULL COMMENT '会话id',
  `user_id` bigint unsigned NOT NULL COMMENT '用户id',
  `role` varchar(20) NOT NULL COMMENT '角色：user用户 assistant AI',
  `content` text NOT NULL COMMENT '消息内容',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_session` (`session_id`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI对话消息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_chat_message`
--

LOCK TABLES `ai_chat_message` WRITE;
/*!40000 ALTER TABLE `ai_chat_message` DISABLE KEYS */;
INSERT INTO `ai_chat_message` VALUES (2,2,2,'user','用两句话介绍一下越剧','2026-12-02 15:49:31','2026-12-02 15:49:31',0),(3,2,2,'assistant','越剧发源于浙江嵊州，是国家级非物质文化遗产，也是中国第二大剧种。它长于抒情，唱腔婉转优美，以《梁山伯与祝英台》《红楼梦》等经典剧目闻名，尽显江南水乡的柔美韵味。','2026-12-02 15:49:32','2026-12-02 15:49:32',0),(4,2,2,'user','它有哪些经典剧目？','2026-12-02 15:49:50','2026-12-02 15:49:50',0),(5,2,2,'assistant','越剧经典剧目不少，最负盛名的有：\n\n- **《梁山伯与祝英台》**：被誉为“东方罗密欧与朱丽叶”，是越剧最具代表性的剧目；\n- **《红楼梦》**：以宝黛爱情为主线，唱腔婉转、情感细腻，深受观众喜爱。\n\n此外，常演的还有《西厢记》《祥林嫂》《碧玉簪》《追鱼》等，多以才子佳人、人情世态为题材，正合江南水乡的柔婉气质。若想了解平台上收录的越剧音视频与演出信息，可到“非遗项目—越剧”栏目细看哦。','2026-12-02 15:49:52','2026-12-02 15:49:52',0);
/*!40000 ALTER TABLE `ai_chat_message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_chat_session`
--

DROP TABLE IF EXISTS `ai_chat_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_chat_session` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint unsigned NOT NULL COMMENT '用户id',
  `title` varchar(100) NOT NULL DEFAULT '新对话' COMMENT '会话标题',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI对话会话';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_chat_session`
--

LOCK TABLES `ai_chat_session` WRITE;
/*!40000 ALTER TABLE `ai_chat_session` DISABLE KEYS */;
INSERT INTO `ai_chat_session` VALUES (1,2,'新对话','2026-12-02 15:45:29','2026-12-02 15:45:29',0),(2,2,'用两句话介绍一下越剧','2026-12-02 15:49:31','2026-12-02 15:49:31',0),(3,1,'新对话','2026-12-15 22:09:05','2026-12-15 22:09:05',0);
/*!40000 ALTER TABLE `ai_chat_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `browse_log`
--

DROP TABLE IF EXISTS `browse_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `browse_log` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint unsigned DEFAULT NULL COMMENT '用户id',
  `target_type` tinyint NOT NULL COMMENT '目标类型 1非遗 2视频 3商品',
  `target_id` bigint unsigned NOT NULL COMMENT '目标id',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_target` (`target_type`,`target_id`),
  KEY `idx_time` (`create_time`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='浏览日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `browse_log`
--

LOCK TABLES `browse_log` WRITE;
/*!40000 ALTER TABLE `browse_log` DISABLE KEYS */;
INSERT INTO `browse_log` VALUES (1,NULL,1,1,'2026-11-28 14:04:19'),(2,NULL,3,1,'2026-11-28 14:09:50'),(3,NULL,2,1,'2026-11-28 14:13:17'),(4,NULL,3,2,'2026-11-28 14:26:18'),(5,NULL,1,2,'2026-12-01 15:44:29'),(6,NULL,1,2,'2026-12-15 22:08:37'),(7,NULL,1,3,'2026-12-15 22:10:23'),(8,NULL,1,1,'2026-12-15 22:26:54'),(9,NULL,1,2,'2026-12-15 22:27:11'),(10,NULL,2,1,'2026-12-15 22:27:34'),(11,NULL,3,1,'2026-12-15 22:27:35'),(12,NULL,3,1,'2026-12-15 22:28:10'),(13,NULL,2,2,'2026-12-15 22:28:14'),(14,NULL,1,1,'2026-12-15 22:37:18'),(15,NULL,3,1,'2026-12-15 22:37:59'),(16,NULL,1,3,'2026-12-15 22:51:46'),(17,NULL,2,1,'2026-12-15 22:52:57'),(18,NULL,3,2,'2026-12-15 22:53:55'),(19,1,1,5,'2026-12-18 13:10:05'),(20,1,1,4,'2026-12-18 13:10:05'),(21,NULL,1,2,'2026-12-18 13:18:24'),(22,NULL,1,1,'2026-12-18 13:18:29'),(23,NULL,1,1,'2026-12-18 14:07:34'),(24,NULL,1,1,'2026-12-18 14:31:33'),(25,NULL,3,1,'2026-12-18 14:34:03'),(26,NULL,3,1,'2026-12-18 14:35:57'),(27,NULL,1,1,'2026-12-18 14:36:02'),(28,NULL,1,1,'2026-12-18 14:37:08'),(29,NULL,3,1,'2026-12-18 14:37:13'),(30,NULL,1,1,'2026-12-18 14:37:41'),(31,NULL,1,1,'2026-12-18 15:09:58'),(32,NULL,1,1,'2026-12-18 15:10:28'),(33,NULL,1,1,'2026-12-18 15:11:12'),(34,1,1,9,'2026-12-18 15:50:47'),(35,NULL,1,18,'2026-12-21 14:59:01');
/*!40000 ALTER TABLE `browse_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint unsigned NOT NULL COMMENT '用户id',
  `product_id` bigint unsigned NOT NULL COMMENT '商品id',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '数量',
  `selected` tinyint NOT NULL DEFAULT '1' COMMENT '是否勾选 1是 0否',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='购物车';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (5,1,1,1,1,'2026-12-18 14:48:45','2026-12-18 14:48:45'),(6,1,2,2,1,'2026-12-18 14:48:45','2026-12-18 14:48:45');
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(50) NOT NULL COMMENT '分类名称',
  `parent_id` bigint unsigned DEFAULT '0' COMMENT '父级id 0为顶级',
  `sort` int DEFAULT '0' COMMENT '排序',
  `description` varchar(255) DEFAULT NULL COMMENT '描述',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_parent` (`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='非遗分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'传统技艺',0,1,NULL,'2026-11-28 12:39:56','2026-11-28 12:39:56',0),(2,'传统美术',0,2,NULL,'2026-11-28 12:39:56','2026-11-28 12:39:56',0),(3,'传统音乐',0,0,'','2026-11-28 13:02:33','2026-11-28 13:02:33',0),(4,'传统戏剧',0,4,NULL,'2026-12-15 22:25:30','2026-12-15 22:25:30',0),(5,'曲艺',0,5,NULL,'2026-12-15 22:25:30','2026-12-15 22:25:30',0),(6,'民俗',0,6,NULL,'2026-12-15 22:25:31','2026-12-15 22:25:31',0),(7,'民间文学',0,7,NULL,'2026-12-21 14:56:25','2026-12-21 14:56:25',0),(8,'传统体育、游艺与杂技',0,8,NULL,'2026-12-21 14:56:25','2026-12-21 14:56:25',0),(9,'传统医药',0,9,NULL,'2026-12-21 14:56:25','2026-12-21 14:56:25',0);
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consultation`
--

DROP TABLE IF EXISTS `consultation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consultation` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint unsigned NOT NULL COMMENT '用户id',
  `title` varchar(100) DEFAULT NULL COMMENT '咨询标题',
  `content` varchar(500) NOT NULL COMMENT '咨询内容',
  `reply` varchar(500) DEFAULT NULL COMMENT '回复内容',
  `reply_time` datetime DEFAULT NULL COMMENT '回复时间',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0待回复 1已回复',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户咨询';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consultation`
--

LOCK TABLES `consultation` WRITE;
/*!40000 ALTER TABLE `consultation` DISABLE KEYS */;
INSERT INTO `consultation` VALUES (1,1,'黄酒可以存放多久','请问购买的十年陈黄酒礼盒，开封后应该如何保存，能存放多长时间？',NULL,NULL,0,'2026-11-28 14:12:34','2026-11-28 14:12:34',0),(2,2,'联调咨询-可删','如何预约线下参观？','可通过平台活动栏目预约，或拨打客服电话咨询。','2026-12-02 15:55:17',1,'2026-12-02 15:55:17','2026-12-02 15:55:17',1);
/*!40000 ALTER TABLE `consultation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `heritage`
--

DROP TABLE IF EXISTS `heritage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `heritage` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `category_id` bigint unsigned NOT NULL COMMENT '分类id',
  `inheritor_id` bigint unsigned DEFAULT NULL COMMENT '传承人id',
  `name` varchar(100) NOT NULL COMMENT '项目名称',
  `level` varchar(50) DEFAULT NULL COMMENT '项目级别',
  `region` varchar(100) DEFAULT NULL COMMENT '申报地',
  `cover_image` varchar(255) DEFAULT NULL COMMENT '封面图',
  `video_url` varchar(255) DEFAULT NULL COMMENT '视频地址',
  `description` varchar(500) DEFAULT NULL COMMENT '简介',
  `content` text COMMENT '富文本详情',
  `view_count` bigint NOT NULL DEFAULT '0' COMMENT '浏览量',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态 1上架 0下架',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_category` (`category_id`),
  KEY `idx_inheritor` (`inheritor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='非遗项目';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `heritage`
--

LOCK TABLES `heritage` WRITE;
/*!40000 ALTER TABLE `heritage` DISABLE KEYS */;
INSERT INTO `heritage` VALUES (1,1,1,'绍兴黄酒酿制技艺','国家级非物质文化遗产','绍兴市（鉴湖水系）','/uploads/heritage/heritage_huangjiu.jpg','/uploads/video/huangjiu.mp4','以糯米、麦曲与鉴湖水冬酿而成，经浸米、蒸饭、开耙、榨酒、煎酒、坛陈等工序，发酵八十余天、陈贮三年以上，分为元红、加饭、善酿、香雪四类。2006年列入第一批国家级非遗名录。','绍兴黄酒以糯米、麦曲和鉴湖水为原料，是稻米黄酒的典型代表，也是中国黄酒中最具代表性的品类。\n\n传统酿制讲究“冬酿”。农历七月制酒药，九月制麦曲，十月制淋饭（俗称酒娘），大雪前后落缸开酿，至次年立春结束，主发酵与后酵合计长达八十余天。选择冬季酿造，一是气温低、杂菌不易繁殖，二是鉴湖冬季水质清冽，酿出的酒体更为纯净。\n\n主要工序依次为：筛米、浸米、蒸饭、摊冷、落作（加麦曲、淋饭与鉴湖水）、主发酵、开耙、灌坛后酵、榨酒、澄清、勾兑、煎酒、坛装陈酿。其中开耙是控制发酵温度与风味走向的关键环节，需酿酒师傅凭手感与经验判断何时开耙、开几次，被称为“黄酒之魂”。\n\n成品按糖度与工艺分为元红、加饭、善酿、香雪四大类型，坛装陈酿三年以上方可出厂。酒体呈琥珀色，香气醇厚，入口柔和。\n\n2006年5月，绍兴黄酒酿制技艺经国务院批准列入第一批国家级非物质文化遗产名录。',2876,1,'2026-11-28 14:03:34','2026-12-18 15:11:11',0),(2,4,7,'越剧','国家级非物质文化遗产','浙江嵊州','/uploads/heritage/heritage_yueju.jpg','/uploads/video/yueju.mp4','发源于嵊州，中国第二大戏曲剧种。唱腔以尺调、弦下调为主，长于抒情，表演细腻，代表剧目有《梁山伯与祝英台》《红楼梦》《西厢记》等。2006年列入第一批国家级非遗名录。','越剧发源于浙江嵊州一带，20世纪初由当地“落地唱书”吸收戏曲表演形式逐步形成。早期多为男班，后以女班兴盛，形成清丽婉转、细腻抒情的艺术风格，现为中国第二大戏曲剧种。\n\n唱腔以尺调、弦下调为主，辅以四工调等，旋律流畅、善于叙事抒情。表演讲究手眼身法步的细腻表达，水袖、台步、身段皆有程式。题材多取自民间故事与文学名著，语言以嵊州方言为基础，念白接近书面语，易于外地观众理解。\n\n代表剧目有《梁山伯与祝英台》《红楼梦》《西厢记》《祥林嫂》《五女拜寿》《陆游与唐琬》等。其中《梁山伯与祝英台》于1953年拍成新中国第一部彩色戏曲电影，使越剧影响扩及全国。\n\n绍兴是越剧的重要流布区域与演出中心，嵊州建有越剧博物馆与越剧艺术学校，绍兴小百花越剧团、绍兴市越剧团等院团长期活跃于舞台，并多次赴海外演出。\n\n2006年5月，越剧列入第一批国家级非物质文化遗产名录。',3414,1,'2026-11-28 14:03:34','2026-12-21 14:56:26',0),(3,5,NULL,'绍兴莲花落','国家级非物质文化遗产','绍兴市柯桥区','/uploads/heritage/heritage_lianhualuo.jpg',NULL,'绍兴流传最广的地方曲艺，一人多角、方言说唱，四胡与鼓板伴奏，语言诙谐、故事性强，代表曲目有《翠姐姐回娘家》《闹稽山》。2006年列入第一批国家级非遗名录。','绍兴莲花落是绍兴地区流传最广的地方曲艺之一，因主唱者手持串有铜钱的竹板击节、唱腔起落如莲花开合而得名。\n\n表演以一人多角的说唱为主，用绍兴方言演唱，说表与唱腔交替进行，辅以四胡、鼓板伴奏。语言诙谐生动，故事性强，多取材于民间生活与乡土人物，善于在叙事中穿插笑料，深受乡村观众喜爱。\n\n传统曲目既有《翠姐姐回娘家》《闹稽山》《何文秀》等长篇，也有大量即兴编唱的短段。演唱者需在生、旦、丑等角色间快速切换，靠声腔与身段区分人物，对说唱功底要求很高。\n\n绍兴莲花落由走街串巷的“落地唱”逐步发展为舞台艺术。柯桥区是其核心流布区域，建有莲花书场、钱清江墅等传承基地，常年开展周末剧场演出与传习活动。\n\n2006年5月，绍兴莲花落列入第一批国家级非物质文化遗产名录。',1874,1,'2026-11-28 14:03:34','2026-12-15 22:51:46',0),(4,5,2,'绍兴平湖调','国家级非物质文化遗产','绍兴市','/uploads/heritage/heritage_pinghu.jpg',NULL,'又称越郡南词，有曲艺中“阳春白雪”之誉。一人自弹三弦说唱，另设二至六人伴奏，文辞高雅、一唱三叹。2006年列入第一批国家级非遗名录。','绍兴平湖调又称“越郡南词”，简称“绍兴平调”，是流行于绍兴及周边地区的一种坐唱曲艺。相传初创于明代初期，成型于清代初期，向有“曲艺中的阳春白雪”之称。\n\n演唱由一人自弹三弦说唱，另设二至六人分持二胡、扬琴、琵琶、箫等乐器伴奏。按伴奏人数分为“三品”“五品”“七品”。文辞高雅，曲调以〔平湖调〕为主，含〔蓑衣谱〕〔细调〕等板式，唱腔一唱三叹，意境深远，对演唱者的文学修养与声腔控制要求极高。\n\n曲目分短篇“节诗”与中长篇“回书”两类。传统节目有《曾记梨花》《白蛇传》《甘罗记》《古玉杯》《双鱼坠》等，多改编自弹词与戏曲故事。\n\n因文辞古雅、传习不易，绍兴平湖调一度面临后继乏人的困境。近年来绍兴市文化馆（市非遗中心）持续举办专场展演与培训班，国家级代表性传承人郑关富、王玉英长期从事教学与演出。\n\n2006年5月，绍兴平湖调列入第一批国家级非物质文化遗产名录。',1206,1,'2026-12-15 22:25:31','2026-12-15 22:25:31',0),(5,5,12,'绍兴宣卷','国家级非物质文化遗产','绍兴市柯桥区','/uploads/heritage/heritage_xuanjuan.jpg',NULL,'带宗教色彩的说唱艺术，围桌而坐、照本宣唱“宝卷”，分任生旦净丑，多用于祀神祈福。2008年列入第二批国家级非遗名录。','绍兴宣卷是带有宗教色彩的说唱艺术，多用于祀神祈福、庙会还愿等民俗场合。它形成于清代后期，清末民初流布于上海、杭州、苏州、绍兴、宁波等地，至今已有一百五十余年历史。\n\n艺人演唱时围桌而坐，卷本置于桌上，照本宣唱，故称“宣卷”。唱本通称“宝卷”，总数约百部，内容或取材佛经故事，如《目连宝卷》《刘香女宝卷》；或与戏曲同目，如《琵琶记》《西厢记》《碧玉簪》。\n\n坐唱按方位分任角色：面南者为“禄位”（书位），负责翻卷本，多任旦角；东向者为“福位”（鱼位），击高音木鱼节拍，多任杂色；西向者为“寿位”（静位），击醒木助唱，多任生角。若四人演唱，另设“茶位”斟茶助唱。唱腔统称“宣卷调”，揉合绍剧五宫调、调腔佛莲花与民间小调，帮唱以“南无阿弥陀佛”作辞腔收束。\n\n宣卷无需搭建舞台，桌子一摆便可开唱，是绍兴民间最具生活气息的曲艺形式之一。柯桥区钱清一带至今活跃着多个宣卷班。\n\n2008年6月，绍兴宣卷列入第二批国家级非物质文化遗产名录。',968,1,'2026-12-15 22:25:31','2026-12-21 14:56:26',0),(6,6,NULL,'水乡社戏','国家级非物质文化遗产','绍兴市','/uploads/heritage/heritage_shexi.jpg',NULL,'绍兴水乡庙会年节演出的民俗戏剧。戏台多建于庙前河上，观众乘乌篷船看戏，鲁迅《社戏》所写即此景。2008年列入第二批国家级非遗名录。','社戏是绍兴水乡在庙会、年节、祭祀时演出的民俗戏剧活动。其源头可追溯至远古时期的祭祀歌舞，宋元时期完成祭祀活动与戏曲表演的结合，形成“社、祭、戏”相统一的格局。\n\n绍兴水乡的戏台多构筑在土地庙之类寺庙前的河上，故称“河台”“万年台”。台前水面即观众席，每逢社日，乌篷船、出畈船挤满河面，船上观戏，锣鼓声与橹声相和。鲁迅在《社戏》《女吊》《无常》等作品中反复描摹这一场景，使水乡社戏广为人知。\n\n演出内容以越剧、绍剧、绍兴大班及目连戏为主，兼有民间小调与杂耍。春祈秋报、节日盛典、迎神赛会是社戏最集中的时段，各乡镇群众云集，戏场锣鼓喧天。\n\n柯桥区鲁镇、安昌古镇、越城区东浦等地至今保留水上戏台，常年演出社戏，成为水乡文化旅游的重要内容。\n\n2008年6月，水乡社戏列入第二批国家级非物质文化遗产名录。',2140,1,'2026-12-15 22:25:31','2026-12-15 22:25:31',0),(7,1,17,'石桥营造技艺','国家级非物质文化遗产','绍兴市','/uploads/heritage/heritage_shiqiao.jpg',NULL,'绍兴“桥乡”的造桥技艺。条石错缝叠砌、榫卯咬合不用铁钉，南宋八字桥一桥跨三河、连通四向道路。2008年列入第二批国家级非遗名录。','绍兴素有“桥乡”之称，境内现存古桥数百座，自宋代以来形成成熟的石桥营造技艺，包括石梁桥、石拱桥、多跨组合桥等多种形制。\n\n营造技艺涵盖选址、奠基、砌墩、架梁、铺面、栏板雕饰等环节。桥墩以条石错缝叠砌，石缝间以榫卯咬合、不加铁钉，依靠石材自重与咬合力承重；桥面铺石板，两侧设栏板与望柱，雕刻纹样多为莲花、如意、云水。\n\n位于绍兴古城八字桥直街东端的八字桥，始建于南宋嘉泰年间，现存桥体为1256年重建。它建在三河交汇处，由主桥与辅桥组成，四组台阶分向东南西北，形似“八”字，实现陆路与水路各行其道，被称为古代的“水上立交桥”。\n\n当地工匠遵循“一桥一法”，因水势、河宽与两岸地形确定桥型与跨径。桥梁与河埠、台门、纤道共同构成水乡聚落的肌理。\n\n2008年6月，石桥营造技艺列入第二批国家级非物质文化遗产名录。',1522,1,'2026-12-15 22:25:31','2026-12-21 14:56:26',0),(8,2,4,'绍兴花雕制作工艺','浙江省级非物质文化遗产','绍兴市','/uploads/heritage/heritage_huadiao.jpg',NULL,'在陶坛上以沥粉、堆塑、彩绘装饰的传统美术工艺。旧时作女儿酒陪嫁，清代文献已有“花雕”之名。2007年列入第二批浙江省级非遗名录。','花雕是绍兴黄酒包装与传统美术相结合的产物，指在内装黄酒的陶坛外表或塑或画、施以五彩浮雕装饰的工艺，因坛身纹饰繁复如花而得名。\n\n制作以陶坛为载体，运用沥粉、油泥堆塑、彩绘三大工艺：先以沥粉勾出纹样轮廓，再堆塑人物、花鸟、亭台等浮雕，最后敷彩描金。题材多为吉祥图案与戏曲故事，如“八仙过海”“龙凤呈祥”“嫦娥奔月”，并配以“花好月圆”“状元及第”等彩头文字。\n\n旧时绍兴人家生女即酿数坛，请匠人在坛上彩绘，待女儿出嫁时以坛酒陪嫁，称为“女儿酒”。清代梁章钜《浪迹续谈》已有“其坛率以彩绘，名曰花雕”的记载。清光绪年间，“龙凤呈祥”花雕坛曾用作皇帝大婚用酒容器。\n\n2007年6月，绍兴花雕制作工艺列入第二批浙江省非物质文化遗产名录。中国黄酒博物馆藏有巨型花雕酒坛，绍兴本地仍有花雕工艺厂与传承人从事创作。',1105,1,'2026-12-15 22:25:31','2026-12-15 22:25:31',0),(9,1,5,'乌篷船制作技艺','浙江省级非物质文化遗产','绍兴市','/uploads/heritage/heritage_wupeng.jpg',NULL,'绍兴特有的水上交通工具。杉木船身、竹篾乌篷，船夫脚躅桨、手划楫，是旧时水乡出行与看社戏的主要工具。列入浙江省级非遗名录。','乌篷船是绍兴特有的水上交通工具，因船篷以竹篾编成、涂刷桐油呈黑色而得名。船体狭长轻巧，两端尖翘，适合在纵横交错的水巷中穿行。\n\n制作以杉木为船身，竹篾编篷，经选料、放样、拼板、捻缝、上油、编篷、装配等工序完成。船身以桐油灰捻缝防水，篷分前后两段，可推拉开合，既遮雨又通风。\n\n船夫行船时以脚躅桨为动力、手划楫控方向，可坐可卧，是旧时水乡出行、载货、看社戏的主要工具。鲁迅笔下多次出现乌篷船，成为绍兴水乡最鲜明的文化符号之一。\n\n乌篷船与石桥、台门、河埠共同构成绍兴水乡的生活图景。绍兴东湖、安昌古镇、仓桥直街等地至今保留乌篷船游览，船老大身着蓝布衫、头戴乌毡帽，仍是水乡一景。\n\n乌篷船制作技艺列入浙江省非物质文化遗产名录，绍兴市本级有省级代表性传承人从事船体制作与技艺传习。',1691,1,'2026-12-15 22:25:31','2026-12-18 15:50:46',0),(10,4,9,'绍剧','国家级非物质文化遗产','绍兴市越城区','/uploads/heritage/heritage_shaoju.jpg',NULL,'又称“绍兴乱弹”，唱腔高亢激越，武戏与猴戏独树一帜，脸谱以“二花脸”最具特色。2008年列入第二批国家级非遗名录。','绍剧又称“绍兴乱弹”，是流行于绍兴及周边地区的古老地方戏曲剧种，以乱弹腔为主，兼唱吹腔、时调等。唱腔高亢嘹亮，多用假嗓翻高，配以大锣大鼓，声震屋瓦，气势雄浑。\n\n表演以武戏见长，翻扑跌打、刀枪把子干净利落，尤以“猴戏”独树一帜；脸谱以“二花脸”最具代表性，眉宇间红、黑、白三色勾绘，粗犷中见细腻。传统剧目有《龙虎斗》《三打白骨精》《于谦》等。\n\n绍剧名角辈出，六小龄童、十三龄童等曾名动一时；1961年《孙悟空三打白骨精》进京演出并拍成电影，使绍剧声名远播。\n\n2008年6月，绍剧列入第二批国家级非物质文化遗产名录。近年来浙江绍剧艺术研究院坚持新编剧目与人才培养，推出《佘太君》等佳作，代表性传承人施洁净等活跃于舞台。',1568,1,'2026-12-21 14:56:25','2026-12-21 14:56:26',0),(11,4,10,'新昌调腔','国家级非物质文化遗产','绍兴市新昌县','/uploads/heritage/heritage_diaoqiang.jpg',NULL,'被誉为“中国戏曲活化石”，保留元明南戏北剧遗音，一人领唱、众人帮腔，不托丝竹。2006年列入第一批国家级非遗名录。','新昌调腔是明代南戏四大声腔之一余姚腔的遗音，流行于新昌及绍兴、台州一带，被戏曲史家誉为“中国戏曲活化石”。其剧目保留了元明杂剧、南戏的古老形态，《北西厢》《琵琶记》《白兔记》等古戏至今仍能搬演。\n\n调腔演唱不托丝竹，以锣鼓击节，一人领唱、众人帮腔，唱腔古朴苍劲，有“不托丝竹、以板助节”之说。表演身段古朴，保留了大量早期戏曲的演出遗风，“跳无常”“目连戏”等折子尤为珍贵。\n\n新昌县调腔剧团是全国仅存的调腔专业表演团体，被称为“天下第一团”。\n\n2006年5月，新昌调腔列入第一批国家级非物质文化遗产名录。代表性传承人王莺工老生，被誉为“天下第一团看家人”，长期坚守调腔舞台。',1326,1,'2026-12-21 14:56:25','2026-12-21 14:56:26',0),(12,4,11,'绍兴目连戏','国家级非物质文化遗产','绍兴市嵊州市','/uploads/heritage/heritage_mulianxi.jpg',NULL,'演“目连救母”故事的古老民间戏曲，融宗教仪轨、杂技与戏曲于一炉，鲁迅笔下的无常、女吊即取材于此。2014年列入第四批国家级非遗名录。','绍兴目连戏是流传于嵊州、新昌、上虞、绍兴一带的古老民间戏曲，以“目连救母”故事为题材，常在庙会、中元等场合搬演。鲁迅笔下的《无常》《女吊》即取材于目连戏。\n\n目连戏演出融宗教仪轨、杂技武艺、民间歌舞与戏曲于一炉，有“调腔目连戏”与“哑目连”等形式，唱腔以高腔、调腔为主，锣鼓帮腔古朴苍劲；演出中穿插“跳无常”“女吊”“哑背疯”等折子，场面热烈。\n\n2014年11月，绍兴目连戏列入第四批国家级非物质文化遗产名录（扩展项目）。\n\n近年来，新昌调腔剧团等复排全本《目连救母》：2017年由传承人田敏主持复排，2023年赴全国高腔优秀剧目展演并获优秀剧目奖，使这一古老剧种重焕生机。',987,1,'2026-12-21 14:56:25','2026-12-21 14:56:26',0),(13,4,NULL,'诸暨西路乱弹','国家级非物质文化遗产','绍兴市诸暨市','/uploads/heritage/heritage_xilu_luantan.jpg',NULL,'流行于诸暨西部山乡的民间戏曲，以方言土腔演唱乱弹诸腔，乡土气息浓郁。2011年列入第三批国家级非遗扩展项目名录。','诸暨西路乱弹是流行于诸暨西部及邻近浦江、义乌等地的民间戏曲剧种，因班社流动于山乡草台、多以方言土腔演唱而得名。声腔以乱弹为主，兼唱弦索、徽调及民间小调。\n\n其表演朴素生动，道白用诸暨方言，诙谐幽默，题材多取民间生活与地方传说，深为山村群众喜爱。伴奏以正吹、副吹、大锣、小锣与鼓板等组成，锣鼓火爆，唱腔高亢。传统剧目有《双狮图》《紫金鞭》等。\n\n2011年，诸暨西路乱弹作为扩展项目列入第三批国家级非物质文化遗产名录。\n\n近年来诸暨市恢复组建乱弹班社，整理复排传统剧目，代表性传承人蒋桂凤等积极开展带徒授艺和进校园、进文化礼堂展演，使这一濒危剧种重新唱响乡村舞台。',654,1,'2026-12-21 14:56:25','2026-12-21 14:56:25',0),(14,5,NULL,'绍兴摊簧','国家级非物质文化遗产','绍兴市越城区','/uploads/heritage/heritage_tanhuang.jpg',NULL,'俗称“鹦哥戏”，形成于清乾隆、嘉庆年间，一二人彩扮说唱，方言插科打诨，诙谐风趣。2008年列入第二批国家级非遗名录（扩展项目）。','绍兴摊簧又称“绍兴鹦哥戏”，是流行于绍兴及杭州、嘉兴、湖州一带的曲艺形式，大约形成于清乾隆、嘉庆年间，清末民初达到鼎盛。表演多为一男一女彩扮相对而唱，犹如一对学舌的鹦哥，故有“鹦哥戏”之称。\n\n演出分行当说唱，常以五人为一班，自奏自唱：生拉胡琴，旦弹琵琶，净弹三弦，末击鼓，丑打板，人数多者可加筝、笙、箫、笛、扬琴等。唱词以绍兴方言为主，语言通俗、插科打诨，富于生活情趣，传统曲目多取材于民间生活与家庭故事。\n\n民间旧有“看了鹦哥班，男人勿出畈，女人勿烧饭”之谚，足见其草根魅力。其曲牌与唱腔亦为绍剧等剧种所吸收。\n\n2008年6月，摊簧（绍兴摊簧）列入第二批国家级非物质文化遗产名录（扩展项目）。',876,1,'2026-12-21 14:56:25','2026-12-21 14:56:25',0),(15,5,NULL,'绍兴词调','国家级非物质文化遗产','绍兴市越城区','/uploads/heritage/heritage_cidiao.jpg',NULL,'流行于绍兴一带的坐唱类曲艺，数人围坐分角说唱，唱腔委婉雅致，与平湖调、莲花落等并称绍兴五大曲种。2008年列入第二批国家级非遗名录。','绍兴词调是流行于绍兴及周边地区的传统曲艺形式，属坐唱类曲艺。演出时数人围坐一桌，分生、旦、净、丑等角色说唱，以绍兴方言行腔，配以二胡、三弦、琵琶等丝弦乐器伴奏。\n\n其唱腔委婉细腻、字正腔圆，讲究起承转合与声情并茂；曲目多取材于历史演义、民间传说和家庭故事，文词雅俗共赏，深受城乡听众喜爱。\n\n绍兴词调与绍兴平湖调、绍兴莲花落、绍兴摊簧、绍兴宣卷并称越地五大曲种，是绍兴说唱艺术的重要代表。\n\n2008年6月，绍兴词调列入第二批国家级非物质文化遗产名录（曲艺类，编号Ⅴ-54）。',712,1,'2026-12-21 14:56:25','2026-12-21 14:56:25',0),(16,3,NULL,'嵊州吹打','国家级非物质文化遗产','绍兴市嵊州市','/uploads/heritage/heritage_chuida.jpg',NULL,'浙东锣鼓的代表，以唢呐、先锋、号筒配“五小锣、四大锣”，气势豪迈，与越剧音乐渊源深厚。2006年列入第一批国家级非遗名录。','嵊州吹打是流行于嵊州一带的民间器乐演奏形式，为“浙东锣鼓”的主要组成部分。源于庙会文化，与佛教音乐关系密切，早在春秋战国时期剡地就有“村民社赛”、庙会祭祀的演奏活动。\n\n乐队以唢呐、先锋、号筒等粗吹乐器配以大锣、小锣、鼓、钹，形成锣鼓与吹奏相结合的演奏方式。东西两乡风格各异：西乡以“尖号”吸气吹奏见长，音色激昂高亢；东乡以黄泽白泥坎乐队为代表，融入丝竹，风格细腻。传统曲目有《辕门》《绣球》《十番》《将军令》《夏雨》等。\n\n嵊州民间音乐是越剧音乐的基础，对越剧唱腔与伴奏的发展影响深远。\n\n2006年5月，嵊州吹打列入第一批国家级非物质文化遗产名录。',1043,1,'2026-12-21 14:56:25','2026-12-21 14:56:25',0),(17,1,15,'嵊州竹编','国家级非物质文化遗产','绍兴市嵊州市','/uploads/heritage/heritage_zhubian.jpg',NULL,'以漂白、花筋、蓝胎漆、模拟动物等独特工艺著称，竹丝细如发、编织精如绣，有“中外竹编第一家”之誉。2006年列入第一批国家级非遗名录。','嵊州竹编是嵊州传统手工艺，距今已有两千余年历史。当地山区竹源丰富，匠人以毛竹为料，经锯竹、刮青、破竹、劈篾、抽丝、染色、编织等工序，制成篮、盘、席、屏及动物造型等器物。\n\n嵊州竹编在传统编织基础上创新出漂白、花筋、蓝胎漆、防蛀、脱脂及模拟动物等独特工艺，篾丝细如发丝，编织精如刺绣，造型生动。作品《九狮舞绣球》《昭陵六骏》《龙舟》等屡获殊荣，曾有“中外竹编第一家”之誉。\n\n2006年5月，嵊州竹编列入第一批国家级非物质文化遗产名录。\n\n近年传承人吕成等在坚守传统技法的同时推动竹编生活化，开发茶器、果盘、围炉煮茶家具等新品，嵊州竹编非遗工坊入选全国“非遗工坊典型案例”。',1189,1,'2026-12-21 14:56:25','2026-12-21 14:56:26',0),(18,1,18,'越窑青瓷烧制技艺','国家级非物质文化遗产','绍兴市上虞区','/uploads/heritage/heritage_qingci.jpg',NULL,'上虞是“世界青瓷之源”，越窑青瓷历经汉唐北宋千年窑火，以“类冰似玉、千峰翠色”著称。2011年列入第三批国家级非遗名录。','越窑青瓷烧制技艺是流传于绍兴上虞一带的传统制瓷技艺。上虞被称为“世界青瓷之源”，境内曹娥江流域分布着大量古窑址，东汉时已烧制出成熟青瓷，历经六朝、唐、五代至北宋，千年窑火不绝，以“类冰似玉”“千峰翠色”闻名于世。\n\n其工序包括瓷土粉碎、过筛揉泥、拉坯成型、修坯、刻花、施釉、装窑烧制等，釉色青中泛绿、温润如玉，装饰以刻划花、堆贴为主。唐代越窑青瓷曾作为贡品与外贸瓷远销海外。\n\n2011年，越窑青瓷烧制技艺列入第三批国家级非物质文化遗产名录，申报地区为上虞市。\n\n如今上虞建有青瓷传承基地与博物馆，代表性传承人陈鹏飞等致力于古法复兴与创新，其主导的“越窑青瓷工艺恢复和新产品开发”项目获浙江省科学技术奖二等奖。',1433,1,'2026-12-21 14:56:25','2026-12-21 14:59:00',0),(19,7,NULL,'西施传说','国家级非物质文化遗产','绍兴市诸暨市','/uploads/heritage/heritage_xishi.jpg',NULL,'以诸暨为中心流传的关于西施的民间传说群，涵盖身世、入吴、归隐等故事，与西施故里风物相映成趣。2006年列入第一批国家级非遗名录。','西施传说是以诸暨为中心、流传于江浙一带的民间传说群，以春秋时期越国美女西施为讲述对象，内容涵盖西施出生、浣纱、入吴、复国、归隐等故事，衍生出沉鱼落雁、东施效颦、范蠡与西施等众多典故。\n\n传说中的西施善良聪慧、忍辱负重，寄托了百姓对家国大义与美好人性的赞颂。诸暨苎萝山、浣纱石、西施殿等古迹与传说相互印证，形成独特的地方文化记忆。\n\n2006年5月，西施传说列入第一批国家级非物质文化遗产名录。\n\n如今诸暨通过西施故里旅游区、西施文化节、传说讲述进校园等形式传承这一文化资源，西施已成为绍兴最具辨识度的历史文化符号之一。',1675,1,'2026-12-21 14:56:25','2026-12-21 14:56:25',0),(20,7,NULL,'梁祝传说','国家级非物质文化遗产','绍兴市上虞区','/uploads/heritage/heritage_liangzhu.jpg',NULL,'中国古代四大民间传说之一，上虞祝家庄为祝英台故里，故事承载着忠贞爱情与美好理想。2006年列入第一批国家级非遗名录。','梁祝传说是中国古代四大民间传说之一，讲述梁山伯与祝英台同窗共读、十八相送、楼台相会、化蝶双飞的故事。上虞祝家庄为祝英台故里，当地至今保留祝氏祖堂、英台故里等遗迹。\n\n故事在东晋已有雏形，经唐宋诗文、元明戏曲、清代说唱不断丰富，成为形式最完备、流传最广的中国民间传说之一。其“女扮男装求学”“化蝶”等情节，表达了对忠贞爱情与婚姻自由的礼赞，被誉为“东方的罗密欧与朱丽叶”。\n\n2006年5月，梁祝传说列入第一批国家级非物质文化遗产名录。\n\n上虞以英台故里为依托，建祝家庄景区，开展传说讲述与越剧《梁祝》展演，使这一传说在新时代继续流传。',1738,1,'2026-12-21 14:56:25','2026-12-21 14:56:25',0),(21,7,NULL,'徐文长故事','国家级非物质文化遗产','绍兴市越城区','/uploads/heritage/heritage_xuwenchang.jpg',NULL,'以明代绍兴才子徐渭（字文长）的轶事趣闻为素材的民间故事群，诙谐机智，流传已有四百余篇。2008年列入第二批国家级非遗名录。','徐文长故事是以明代绍兴才子徐渭（字文长）的轶事趣闻为素材的民间故事群，滥觞于明清，盛传于民国，至今已形成文字故事四百余篇。\n\n徐渭是明代文学家、书画家、戏曲家，一生才高命蹇。民间以他的机智、幽默、傲岸为原型，演绎出大量讽刺权贵、嘲弄贪官、妙语解困的故事，与阿凡提故事、巴拉根仓故事并称为中国三大机智人物故事之一，语言诙谐辛辣，尽显越地百姓的幽默与智慧。\n\n2008年6月，徐文长故事列入第二批国家级非物质文化遗产名录（民间文学类，编号Ⅰ-54）。\n\n绍兴青藤书屋是徐渭故居，至今仍举办传说讲述、故事会等活动，让这位越中才子的故事代代相传。',845,1,'2026-12-21 14:56:25','2026-12-21 14:56:25',0),(22,7,NULL,'王羲之传说','国家级非物质文化遗产','绍兴市越城区','/uploads/heritage/heritage_wangxizhi.jpg',NULL,'以“书圣”王羲之在会稽的轶事趣闻为基础的传说群，现有故事二百余篇，与兰亭、题扇桥等遗迹相映成趣。2011年列入第三批国家级非遗名录。','王羲之传说是以“书圣”王羲之在会稽生活和交游中的轶事趣闻为基础形成的民间传说群，现存二百余篇。永和七年，王羲之出任右将军、会稽内史，在绍兴生活十一年，留下兰亭、鹅池、墨池、戒珠寺、题扇桥等众多遗迹。\n\n传说内容包括入木三分、东床快婿、兰亭修禊、写经换鹅、题扇助妪等，既展现了王羲之刻苦习书、博采众长的艺术精神，也刻画了他率真洒脱、体恤百姓的文人风骨。\n\n2011年，王羲之传说列入第三批国家级非物质文化遗产名录。\n\n绍兴至今在兰亭书法节、中小学课堂中传讲王羲之故事，兰亭、戒珠寺等遗迹每年吸引众多书法爱好者寻访。',1210,1,'2026-12-21 14:56:25','2026-12-21 14:56:25',0),(23,7,NULL,'绍兴童谣','国家级非物质文化遗产','绍兴市越城区','/uploads/heritage/heritage_tongyao.jpg',NULL,'流传于绍兴城乡的儿童歌谣，以方言押韵、朗朗上口，内容涵盖自然、民俗与游戏，是越地民间文学的活教材。2011年列入国家级非遗名录。','绍兴童谣是主要流传于绍兴及其周边一带的儿童歌谣，是越地民间文学的重要组成部分。童谣以绍兴方言说唱，押韵自然、节奏明快，多伴以拍手、跳皮筋、跳绳等游戏，朗朗上口，趣味盎然。\n\n其内容涵盖自然物候、乡土风物、节令习俗、家庭生活等，如《摇啊摇》《排排坐》《十二月歌》等，既传递生活常识，又折射水乡特有的民俗风情，是孩子们认识世界的启蒙教材。\n\n2011年，童谣（绍兴童谣）列入第三批国家级非物质文化遗产扩展项目名录。\n\n当前绍兴通过校园童谣传唱、方言保护课程与童谣比赛等方式推动传承，让孩子们在歌谣中亲近乡音、记住乡愁。',934,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(24,6,NULL,'大禹祭典','国家级非物质文化遗产','绍兴市越城区','/uploads/heritage/heritage_dayu.jpg',NULL,'绍兴世代传承的祭祀大禹盛典，公祭与民祭结合，钟鼓仪仗、雅乐佾舞，寄托感念治水功德的乡土情怀。2006年列入第一批国家级非遗名录。','大禹祭典是绍兴世代相传的祭祀大禹的典礼。相传大禹治水告成，会诸侯于会稽山，死后葬于会稽山麓，后人在此建禹陵、禹庙，历代祭祀不绝，秦始皇、历代帝王多遣使致祭，民间祭拜更是香火绵延。\n\n祭典分公祭与民祭。公祭大禹陵典礼规模宏大，依传统仪程设擂鼓、鸣铳、献贡品、敬酒、乐舞告祭等环节，雅乐佾舞庄重典雅；民间则在农历六月初六禹诞等日子自发祭拜，寄托感念功德、祈求风调雨顺的心愿。\n\n2006年5月，大禹祭典列入第一批国家级非物质文化遗产名录。\n\n如今公祭大禹陵典礼已连续举办多年，成为海内外华人寻根祭祖、弘扬大禹精神的重要文化活动。',1465,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(25,6,NULL,'绍兴舜王庙会','国家级非物质文化遗产','绍兴市柯桥区','/uploads/heritage/heritage_shunwang.jpg',NULL,'柯桥王坛舜王庙会，以祭祀虞舜为核心，融庙会市集、仪式、戏曲、巡游于一体，是江南规模盛大的民俗活动。2021年列入第五批国家级非遗名录。','绍兴舜王庙会是以祭祀虞舜为核心的传统民俗活动，主要流传于绍兴柯桥区王坛镇双江溪舜王庙一带。相传虞舜曾巡狩至会稽，越地百姓建庙奉祀，庙会由此相沿成俗，历经千年不衰。\n\n庙会于每年农历九月舜王诞辰前后举行，活动包括祭舜仪式、迎神巡游、庙会市集、社戏演出等，舞龙、吹打、高跷等民间艺术争相献艺，四乡八村香客游人云集，热闹非凡。\n\n2021年5月，绍兴舜王庙会列入第五批国家级非物质文化遗产名录。\n\n如今舜王庙会与虞舜文化旅游节相融合，成为展示越地民俗文化、推动文旅融合的重要平台。',768,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(26,8,13,'调吊','国家级非物质文化遗产','绍兴市越城区','/uploads/heritage/heritage_diaodiao.jpg',NULL,'清代中期形成于绍兴的民间杂技，以多条吊绳悬吊身躯，演绎“十八吊”“三十六吊”“七十二吊”等造型，2008年列入第二批国家级非遗名录。','调吊是清代中期形成于绍兴的民间杂技表演，表演者利用多条吊绳吊带悬于屋梁或高台之上，以腰、臂、腿、颈等部位勾挂缠绕绳索，做出种种悬空造型。\n\n调吊有“十八吊”“三十六吊”“七十二吊”之说，动作名称多取自传统典故与人物形象，如“双线一字”“单仙鹤”“倒挂金钩”等，讲究稳、准、险、美，集力量、技巧与造型艺术于一体。旧时多在庙会、迎神赛会与喜庆场合表演。\n\n2008年6月，调吊列入第二批国家级非物质文化遗产名录。\n\n绍兴金氏调吊世家传承数代，国家级代表性传承人金寿昌、省级代表性传承人金光侠父子先后守艺，并积极探索调吊进校园、进景区展演。',892,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(27,9,NULL,'绍派伤寒','国家级非物质文化遗产','绍兴市越城区','/uploads/heritage/heritage_shanghan.jpg',NULL,'绍兴地区治疗外感热病的独特中医诊疗流派，以六经辨证为纲，辨证重湿、施治主化、用药轻灵。2021年列入第五批国家级非遗名录。','绍派伤寒是绍兴地区医家诊治外感热病形成的独特中医诊疗流派，深受越地卑湿多雨、百姓好饮酒水的生活环境影响，在张仲景伤寒学说的基础上，结合江南温病学经验自成一体。\n\n该流派以六经理论统治外感病，将八纲、卫气营血、三焦辨证汇入六经辨证，望诊重观目，辨苔分六经，擅于腹诊；辨证重湿，施治主化，用药轻灵，善用质地轻清的芳香药与鲜品药汁，并讲究药物特殊炮制，如鳖血炒柴胡、干姜拌捣五味子等，代表方有蒿芩清胆汤、加减葳蕤汤等，并专设瘥后调理法。\n\n2021年5月，绍派伤寒列入第五批国家级非物质文化遗产名录。\n\n绍兴市中医院等机构建有绍派伤寒传承工作室，整理医籍、培养传人，让这一越地医派在临床中继续惠及百姓。',1138,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(28,1,NULL,'安昌腊肠制作技艺','浙江省级非物质文化遗产','绍兴市柯桥区','/uploads/heritage/heritage_anchang_lachang.jpg',NULL,'柯桥安昌古镇的传统腊味技艺，选猪后腿精肉配酱油、黄酒手工灌肠，日晒冬风晾制，酱香浓郁。2023年列入第六批浙江省级非遗名录。','安昌腊肠制作技艺是柯桥区安昌古镇世代相传的传统肉制品加工技艺。每入冬腊月，古镇廊檐下挂满腊肠，成为江南水乡独有的年味风景。\n\n技艺选料讲究，取猪后腿精肉与适量肥膘，斩肉成丁，配以本地酱油、绍兴黄酒、白糖、食盐等腌渍入味，再灌入天然肠衣，以细绳分节扎紧，经日晒与冬风自然晾制半个月左右而成。制作不用烟熏，全凭冬日阳光与干冷微风脱水风干，成品色泽红亮、咸中带甜、酱香浓郁。\n\n2023年1月，安昌腊肠制作技艺列入第六批浙江省非物质文化遗产名录。\n\n如今古镇作坊与食品企业并举，每年举办腊月风情节推广这一技艺，使安昌腊肠成为知名的绍兴伴手礼。',1325,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(29,1,NULL,'嵊州小笼制作技艺','浙江省级非物质文化遗产','绍兴市嵊州市','/uploads/heritage/heritage_shengzhou_xiaolong.jpg',NULL,'嵊州传统点心技艺，老面发酵、鲜肉小葱作馅，皮薄松软、褶口细密，配豆瓣酱与清汤别具风味。2023年列入第六批浙江省级非遗名录。','嵊州小笼制作技艺是嵊州地方传统面点制作技艺，以老面发酵、现包现蒸为特色。嵊州小笼包个头小巧，皮薄而松软，顶部捏出细密褶口，馅料多用当日鲜猪肉配小葱，讲究“皮薄、馅嫩、味鲜”。\n\n制作工序包括和面发酵、揉面摘剂、擀皮包馅、上笼旺火蒸制等，老面发酵使面皮松软带麦香，蒸熟后饱满白净。当地人吃小笼惯配一碟鲜甜微辣的豆瓣酱，再佐一碗紫菜汤或豆浆，是市井晨光里最踏实的温暖。\n\n2023年1月，嵊州小笼制作技艺列入第六批浙江省非物质文化遗产名录。\n\n近年来嵊州小笼不断走向全国，速冻包装与连锁门店并举，成为继越剧之后嵊州又一张闪亮名片。',1876,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(30,1,NULL,'次坞打面制作技艺','浙江省级非物质文化遗产','绍兴市诸暨市','/uploads/heritage/heritage_ciwu_damian.jpg',NULL,'诸暨次坞镇传统面食技艺，木杠千锤百打、边打边叠成面皮，面条柔韧有筋道，浇头现炒鲜香。2023年列入第六批浙江省级非遗名录。','次坞打面制作技艺是诸暨市次坞镇的传统面食技艺。其面条以小麦粉加少许碱水揉成面团，用特制木杠反复捶打、折叠再打，历经千锤百打，面皮薄而匀、面性紧实柔韧，久煮不烂，入口爽滑筋道。\n\n切面讲究刀工，宽细由人；烹饪时先以猪油爆香姜蒜，现炒时令浇头如河虾、爆鱼、咸菜肉丝、三鲜等，再落面同煮，汤浓味鲜。一碗次坞打面上桌，面条根根分明、鲜香扑鼻。\n\n2023年1月，次坞打面制作技艺列入第六批浙江省非物质文化遗产名录。\n\n如今次坞打面已在绍兴、杭州、上海等地开设门店，成为诸暨最具辨识度的地方风味小吃之一。',1548,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(31,8,NULL,'新昌叠罗汉','浙江省级非物质文化遗产','绍兴市新昌县','/uploads/heritage/heritage_dieluohan.jpg',NULL,'新昌南洲村世代相传的民间表演艺术，演员徒手叠搭成塔，融武术、杂技与造型于一体，已有五百余年历史。2023年列入第六批浙江省级非遗名录。','新昌叠罗汉是流传于新昌县南洲村一带的传统民间表演艺术，在民间杂技、武术基础上发展而成，至今已有五百多年历史。据传南洲村村民世代习武，将武术与叠人造型结合，逐渐形成叠罗汉表演。\n\n表演时十余名身强力壮的青年演员配合默契，依次叠搭成塔状或多种造型，最高可叠人十余层，全凭肩、臂、腿功与彼此信任，配合锣鼓号子完成，惊险稳健，与“南洲罗汉拳”相伴而生。\n\n2023年1月，新昌叠罗汉列入第六批浙江省非物质文化遗产名录。\n\n当前传承人胡炎彬为第十六代传人，带领南洲村罗汉队活跃于庙会、节庆与校园展演，让这一山村绝技薪火相传。',703,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(32,2,NULL,'嵊州根雕','浙江省级非物质文化遗产','绍兴市嵊州市','/uploads/heritage/heritage_gendiao.jpg',NULL,'以天然树根为材，依形就势随材施艺，题材有人物、动物、山水，古沉木根雕尤具特色。列入浙江省级非遗名录。','嵊州根雕是嵊州传统美术工艺，以自然树根、枯木为原料，依形就势、随材施艺，经立意构思、选材、去皮、雕刻、打磨、上漆等工序，将树根天然疤结与纹理雕琢成人物、动物、摆件等艺术形象。\n\n嵊州根雕起源于民间艺人雕刻佛像、摆件的传统，20世纪80年代以来逐渐形成规模，题材涵盖古代传说、历史人物与现实生活。近年来艺人开发出古沉木根雕，以炭化数千年的古沉木为材，色泽深沉古朴，独具韵味。\n\n嵊州根雕列入浙江省级非物质文化遗产名录，本地拥有众多根雕艺人工坊与作品展馆，带动了文化创意产业发展。\n\n代表性传承人吴筱阳等的作品多次在国内外展会获奖，嵊州根雕成为越乡民间美术的一张名片。',612,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(33,1,NULL,'绍兴酱油传统酿造技艺','浙江省级非物质文化遗产','绍兴市柯桥区','/uploads/heritage/heritage_jiangyou.jpg',NULL,'柯桥安昌仁昌酱园传承的古法酱油，立冬投料、伏酱日晒夜露，以陶缸天然发酵，酱香醇厚。列入浙江省级非遗名录。','绍兴酱油传统酿造技艺主要在柯桥区安昌镇传承，仁昌酱园始创于清光绪十八年（1892年），是越地延续古法酿酱的代表性酱坊。\n\n技艺以黄豆、小麦、食盐为原料，经蒸煮制曲、入缸作酱、日晒夜露发酵、翻酱、压榨取汁、蒸煮灭菌等工序完成。每年立冬后投料，伏天开酿，陶缸在庭院中有序排开，依靠气候与阳光自然酿晒六个月以上。成品色泽红褐透亮、酱香浓郁、咸鲜回甘。\n\n仁昌酱园以母子酱油最为著名：以首次压榨的酱油作“母”，加入面粉、豆麦二次发酵而成“子”，久酿而成，浓稠鲜香。\n\n绍兴酱油传统酿造技艺已被列入浙江省级非物质文化遗产名录，酱园老作坊与成排酱缸成为安昌古镇的地标。',821,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(34,1,NULL,'上虞特色豆制品制作技艺','浙江省级非物质文化遗产','绍兴市上虞区','/uploads/heritage/heritage_douzipin.jpg',NULL,'上虞豆制品传统加工技艺，涵盖谢塘五香干与崧厦霉千张，卤香入味、风味独特。列入浙江省级非遗名录。','上虞特色豆制品制作技艺是上虞区传统豆制品加工技艺的统称，以谢塘五香干制作技艺与霉千张制作技艺为代表，二者合称上虞特色豆制品制作技艺。\n\n谢塘五香干选用优质黄豆，经磨浆、煮浆、点卤、制坯、包压、卤煮等工序，加入八角、桂皮等五香料卤煮入味，色黄味香、嚼劲十足，是当地人佐茶下酒的常备小吃。崧厦霉千张以千张为坯，经发酵长出细密霉毛，蒸熟后气味独特、鲜香绵软，是上虞传统名菜“霉千张蒸肉”的灵魂。\n\n该技艺已列入浙江省级非物质文化遗产名录。\n\n今天上虞豆腐作坊仍沿用传统工艺生产，五香干、霉千张畅销周边，成为市民餐桌上最亲切的乡味记忆。',576,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(35,1,NULL,'枫桥香榧采制技艺','浙江省级非物质文化遗产','绍兴市诸暨市','/uploads/heritage/heritage_xiangfei.jpg',NULL,'诸暨枫桥千年香榧老林代代相守，采摘、脱壳、堆沤、炒制皆凭经验，香榧酥脆甘醇。2012年列入第四批浙江省级非遗名录。','枫桥香榧采制技艺是诸暨市枫桥、东白湖一带世代相传的香榧采摘与加工技艺。诸暨是香榧原产地与主产区，境内古香榧群树龄逾千年，是重要的农业文化遗产。\n\n香榧每年白露前后成熟，民间有“三日两头采”之说，须待果实假种皮开裂后分批采摘；采下后经脱皮、堆沤、清洗、晾晒、脱涩、炒制等工序。炒制讲究“炒盐拌榧、文火慢焙”，火候由老师傅凭手感把握，成品酥脆甘香、回味悠长。\n\n2012年，枫桥香榧采制技艺列入第四批浙江省非物质文化遗产名录。\n\n如今诸暨以“枫桥香榧”品牌推动产业兴农，古榧树认养、香榧文化旅游节等活动让千年榧林焕发新生。',958,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(36,1,NULL,'同山烧酒传统酿造技艺','浙江省级非物质文化遗产','绍兴市诸暨市','/uploads/heritage/heritage_tongshan.jpg',NULL,'诸暨同山一带以高粱土法酿制的白酒，小曲固态发酵、陶缸陈贮，酒色清亮、入口甘冽。2009年列入第三批浙江省级非遗名录。','同山烧酒传统酿造技艺是诸暨市同山镇一带世代相传的高粱白酒酿造技艺。同山地处丘陵，盛产糯高粱，当地农家素有酿制土烧酒的传统。\n\n技艺以本地优质高粱为主料，精选小曲作糖化发酵剂，经蒸粮、摊凉、拌曲、固态发酵、蒸馏、贮存等工序酿成。发酵器多为陶缸，成酒酒色清澈微红，香气清雅，入口甘烈爽净，余味绵长，素有“南方小茅台”之誉。\n\n2009年，同山烧酒传统酿造技艺列入第三批浙江省非物质文化遗产名录。\n\n近年来同山烧走上品牌化道路，酒企与农家作坊并举，举办同山烧酒文化节，产品销往长三角地区。',689,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(37,7,NULL,'谢安故事','浙江省级非物质文化遗产','绍兴市上虞区','/uploads/heritage/heritage_xiean.jpg',NULL,'以上虞东山为主要流传地的东晋名相谢安传说群，涵盖东山再起、淝水之战等故事，彰显从容担当的名士风骨。2023年列入第六批浙江省级非遗名录。','谢安故事是以东晋名相谢安为对象的民间传说群，主要流传于谢安隐居之地上虞东山一带。谢安少负盛名，隐居会稽东山二十余年，后应召出仕，官至宰相，留下“东山再起”的千古佳话。\n\n传说内容主要包括谢安隐居东山、临危受命、淝水之战运筹帷幄等，展现了他从容镇定、儒雅风流、以天下为己任的名士风度，也寄托着百姓对贤相良将的敬仰之情。上虞东山至今留有谢安墓、谢公祠等遗迹。\n\n2023年1月，谢安故事列入第六批浙江省非物质文化遗产名录。\n\n上虞持续挖掘东山文化，举办谢安文化主题活动，让“东山再起”的精神意象代代流传。',534,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(38,8,NULL,'草塔抖狮子','国家级非物质文化遗产','绍兴市诸暨市','/uploads/heritage/heritage_caota_shizi.jpg',NULL,'诸暨草塔“线狮”绝技，舞狮人以纤绳操纵五色狮子跃动翻腾，融体育、杂技与木偶技巧于一体。2014年列入第四批国家级非遗名录。','草塔抖狮子又称诸暨线狮，流传于诸暨市草塔镇一带，是集体育、杂技与木偶技巧于一体的传统表演艺术，源于清代。\n\n表演时，巨大的五色狮子置于高耸的狮笼之中，笼内关节骨架结构精巧，舞狮艺人在笼下拉动纤绳，操纵狮子的眼、耳、口、爪与身段，使其在数米高处跳跃、翻滚、腾挪、抖毛、攀柱，姿态惟妙惟肖，动静之间尽显功力。表演常配以锣鼓与彩旗，场面热闹喜庆。\n\n2014年11月，草塔抖狮子列入第四批国家级非物质文化遗产名录。\n\n如今诸暨在草塔镇成立传承基地，老艺人带徒授艺，抖狮子频繁亮相非遗展演与民俗节庆，成为诸暨独具特色的文化名片。',1146,1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0);
/*!40000 ALTER TABLE `heritage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inheritor`
--

DROP TABLE IF EXISTS `inheritor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inheritor` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(50) NOT NULL COMMENT '姓名',
  `gender` tinyint DEFAULT '1' COMMENT '性别 1男 2女',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像',
  `heritage_id` bigint unsigned DEFAULT NULL COMMENT '代表项目id',
  `level` varchar(50) DEFAULT NULL COMMENT '传承级别',
  `region` varchar(100) DEFAULT NULL COMMENT '所在地区',
  `intro` varchar(500) DEFAULT NULL COMMENT '简介',
  `content` text COMMENT '富文本详情',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_heritage` (`heritage_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='传承人';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inheritor`
--

LOCK TABLES `inheritor` WRITE;
/*!40000 ALTER TABLE `inheritor` DISABLE KEYS */;
INSERT INTO `inheritor` VALUES (1,'潘兴祥',1,'/uploads/inheritor/inheritor_1.jpg',1,'国家级代表性传承人','浙江绍兴','绍兴黄酒酿制技艺国家级代表性传承人，长期主持传统冬酿生产，精通酒药制作、开耙与坛陈管理。','潘兴祥，绍兴黄酒酿制技艺国家级代表性传承人，长期在绍兴黄酒生产企业从事传统工艺生产与技术管理。\n\n他熟悉从制酒药、制麦曲到落缸发酵、开耙、榨酒、煎酒、坛陈的全套工序，尤擅开耙时机的判断。开耙需依据缸内温度、发酵状态与当日气温决定，早则发酵不足、迟则酸败，全凭经验与手感。\n\n在技艺传承方面，他参与黄酒酿造工的技能培训与带徒工作，推动传统冬酿工艺在现代生产条件下保持原有风味。','2026-11-28 14:03:34','2026-12-15 22:29:43',0),(2,'郑关富',1,'/uploads/inheritor/inheritor_2.jpg',4,'国家级代表性传承人','浙江绍兴','绍兴平湖调国家级代表性传承人，工三弦自弹自唱，擅演《曾记梨花》《单刀赴会》等节诗。','郑关富，绍兴平湖调国家级代表性传承人，是当代绍兴平湖调最具代表性的演唱者之一。\n\n他工三弦自弹自唱，唱腔字正腔圆、一唱三叹，擅演《曾记梨花细雨天》《单刀赴会》等传统节诗，也参与《兰亭别序》《鉴湖春晓》等新编节目的演出。\n\n近年来他常与王玉英等艺人合作，在绍兴市文化馆、沈园、越韵雅集等场合开展专场演出与传习教学，致力于这一“曲艺中的阳春白雪”的活态传承。','2026-11-28 14:03:34','2026-12-15 22:29:43',0),(3,'王玉英',2,'/uploads/inheritor/inheritor_3.jpg',4,'国家级代表性传承人','浙江绍兴','绍兴平湖调国家级代表性传承人，1961年入绍兴曲艺训练班，说唱字正腔圆，代表作《曾记梨花》《白蛇传》。','王玉英，1945年生，浙江绍兴人，绍兴平湖调国家级代表性传承人。\n\n1961年考入绍兴曲艺训练班，师从胡绍祖、钱大可学习平湖调；1966年进入绍兴县曲艺团任主要演员；1981年调入绍兴县文化馆任曲艺干部。2004年起致力于绍兴平湖调的传承教育工作。\n\n她的说唱字正腔圆，一唱三叹，意境深远，代表作品有《曾记梨花》《白蛇传》等。近年多次参与平湖调专场展演与培训，培养青年演员。','2026-11-28 14:03:34','2026-12-15 22:29:43',0),(4,'徐复沛',1,'/uploads/inheritor/inheritor_4.jpg',8,'省级代表性传承人','浙江绍兴','绍兴花雕制作工艺省级代表性传承人，擅长沥粉堆塑与彩绘，作品多取材戏曲故事与吉祥纹样。','徐复沛，绍兴花雕制作工艺省级代表性传承人，长期从事花雕酒坛的设计与制作。\n\n他精通沥粉、油泥堆塑、彩绘三道核心工序，作品题材多取自戏曲故事与吉祥纹样，人物开脸、衣纹处理与敷彩层次是其长项。\n\n在传承方面，他参与花雕工艺的技能培训，带徒授艺，并推动花雕从婚嫁陪嫁用品转向文创产品与陈列艺术品。','2026-12-15 22:25:31','2026-12-15 22:29:43',0),(5,'蒋阿谦',1,'/uploads/inheritor/inheritor_5.jpg',9,'省级代表性传承人','浙江绍兴','乌篷船制作技艺省级代表性传承人，掌握选料、拼板、捻缝、编篷等全套船作工序。','蒋阿谦，乌篷船制作技艺省级代表性传承人，是绍兴仍坚持手工造船的老船匠之一。\n\n他掌握选料、放样、拼板、捻缝、上油、编篷、装配的全套工序。船身取杉木，轻而韧；捻缝以桐油灰填塞，防水耐久；船篷用竹篾编成后反复涂刷桐油，呈乌黑色，既遮雨又透气。\n\n随着木船被水泥船、钢质船取代，乌篷船制作需求大幅减少。他仍坚持带徒传艺，并为东湖、安昌等景区制作游览用船。','2026-12-15 22:25:31','2026-12-15 22:29:43',0),(6,'朱建芬',2,'/uploads/inheritor/inheritor_6.jpg',5,'市级代表性传承人','浙江绍兴','绍兴宣卷市级代表性传承人，师承叶传友，擅唱《三包龙图宝卷》《天缘宝卷》，组建钱清江墅宣卷班。','朱建芬，绍兴宣卷市级代表性传承人，师承已故省级代表性传承人叶传友。\n\n她自幼喜爱宣卷，擅唱《三包龙图宝卷》《天缘宝卷》《贤孝宝卷》《吉祥宝卷》《宝莲灯宝卷》等，宣唱声音洪亮、咬字清晰、声情并茂。“唱奏并咏”是其重要特色，她继承了绍兴宣卷“花口”技艺，并掌握多个濒临失传的宣卷调。\n\n她组建钱清江墅宣卷班，手抄整理宝卷五十余集一百余本，每年宣卷两百余场，活动范围覆盖绍兴、宁波、杭州等地。','2026-12-15 22:25:31','2026-12-15 22:29:43',0),(7,'吴凤花',2,'/uploads/inheritor/inheritor_wufenghua.jpg',2,'国家级代表性传承人','浙江绍兴','越剧范派小生，师承范瑞娟，绍兴小百花越剧团一级演员，文武兼备被誉为“花帅”，曾获中国戏剧梅花奖。','吴凤花，越剧范派小生，绍兴小百花越剧团一级演员，师承越剧表演艺术家范瑞娟。\n\n她扮相俊朗、嗓音清亮，戏路宽博，巾生、官生、武生兼擅，《三看御妹》《陆文龙》《狸猫换太子》等代表剧目久演不衰，以文武兼备被誉为越剧“花帅”。在继承范派质朴典雅的基础上，她融入武戏功底与个人声腔特色，形成爽利刚健的表演风格。\n\n她曾获中国戏剧梅花奖等多项荣誉，长期扎根绍兴小百花越剧团，带徒传艺、送戏下乡。2025年3月，吴凤花入选第六批国家级非物质文化遗产代表性传承人名单（越剧）。','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(8,'茅威涛',2,'/uploads/inheritor/inheritor_maoweitao.jpg',2,'国家级代表性传承人','浙江绍兴','越剧尹派小生表演艺术家，浙江小百花越剧团原团长，三度梅花奖得主，《西厢记》《陆游与唐琬》等享誉全国。','茅威涛，越剧尹派小生，浙江小百花越剧团原团长，一级演员。1962年生于浙江桐乡，1979年考入桐乡县越剧团，1982年选入新建的浙江小百花越剧团，得尹桂芳、尹小芳等亲授。\n\n她功底扎实、气质儒雅，在《西厢记》《陆游与唐琬》《藏书之家》《寇流兰与杜丽娘》等剧中塑造了张生、陆游等众多舞台形象，三度荣获中国戏剧梅花奖，是越剧“五朵金花”之首。她主张越剧走入现代剧场，推动“小百花”品牌走向海内外。\n\n茅威涛是第二批国家级非物质文化遗产代表性传承人（越剧），并曾担任中国戏剧家协会副主席，在剧目创新、青年演员培养、越剧对外交流等方面贡献卓著。','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(9,'施洁净',2,'/uploads/inheritor/inheritor_shijiejing.jpg',10,'国家级代表性传承人','浙江绍兴','浙江绍剧艺术研究院一级演员，工老旦，师承绍剧名家钱慧韵，曾获中国戏剧梅花奖、上海白玉兰戏剧主角奖。','施洁净，浙江绍剧艺术研究院一级演员，工老旦，师承绍剧名家钱慧韵，为绍剧“钱派”艺术的优秀传人。\n\n她从艺三十余年，唱腔苍劲醇厚、表演大气沉稳，在绍剧《佘太君》中成功塑造佘太君一角，先后荣获浙江省戏剧金桂表演奖、第25届上海白玉兰戏剧表演艺术奖主角奖、第27届中国戏剧梅花奖；代表剧目还有《杨门女将》《龙凤呈祥》等。\n\n她坚持随团送戏下乡、进校园演出，承担青年演员培养任务。2025年3月，施洁净入选第六批国家级非物质文化遗产代表性传承人名单（绍剧）。','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(10,'王莺',2,'/uploads/inheritor/inheritor_wangying.jpg',11,'国家级代表性传承人','浙江绍兴','新昌调腔第四代传人，唯一女老生，一级演员，新昌县调腔保护传承发展中心主任，被誉为“天下第一团看家人”。','王莺，新昌调腔第四代传人，工老生，一级演员，新昌县调腔保护传承发展中心主任。1987年进入新昌调腔第六批训练班，师从调腔表演艺术家张英正，是剧团唯一的女老生。\n\n她嗓音高亢清亮、表演沉稳大气，代表剧目有《铁冠图·煤山》《闹九江》《封神榜》《八义图》《甄清官》等，曾获浙江省小百花会演优秀小百花奖、省戏剧节优秀表演奖等，2017年获评省级非遗代表性传承人。\n\n面对调腔剧团“天下第一团”的传承困境，她坚守三十余年，带领剧团排演古戏与新编戏，推动调腔进校园、进乡村。2025年3月，王莺入选第六批国家级非物质文化遗产代表性传承人名单。','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(11,'田敏',1,'/uploads/inheritor/inheritor_tianmin.jpg',12,'国家级代表性传承人','浙江绍兴','绍兴目连戏“白神”扮演者，新昌调腔剧团主要演员，从艺近四十年，曾主持复排全本《目连救母》。','田敏，绍兴目连戏国家级代表性传承人，长期担任新昌调腔剧团主要演员，从艺近四十年。\n\n他工丑行，尤擅目连戏中“白神”“跳无常”等角色，表演诙谐生动。为学艺他主动走访新昌、嵊州、上虞、绍兴等地目连戏老艺人，搜集整理史料、拜师学艺，逐渐形成自己的表演风格，曾赴美国洛杉矶、香港、台湾等地参加展演交流。\n\n他曾获浙江省小百花奖、浙江省戏剧节优秀表演奖等；2017年以导演身份主持复排全本《目连救母》，2023年该剧参加全国高腔优秀剧目展演并获“优秀剧目”奖。2025年3月，入选第六批国家级非物质文化遗产代表性传承人名单。','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(12,'陈华春',1,'/uploads/inheritor/inheritor_chenhuachun.jpg',5,'国家级代表性传承人','浙江绍兴','绍兴宣卷国家级代表性传承人，柯桥区人，收藏宝卷数百本，自组宣卷班社并带徒十余人，编演新宝卷贴近生活。','陈华春，绍兴宣卷国家级代表性传承人，长期活跃于绍兴柯桥等地。\n\n他在演出实践中整理收藏大量传统宝卷，自组宣卷班社，班社成员有丁国昌、汪柏兴、徐秋华、叶美娟、金美丽等，配备锣鼓、二胡等伴奏，演唱活动遍及绍兴、萧山、余杭等地，带徒授艺十余人。他还自编自演《五水共治》《颂建党一百周年》《十大劝》《垃圾分类》《敬老宝卷》等新曲目，以宣卷形式唱身边事、传新风尚。\n\n2025年3月，陈华春入选第六批国家级非物质文化遗产代表性传承人名单（绍兴宣卷）。','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(13,'金光侠',1,'/uploads/inheritor/inheritor_jinguangxia.jpg',26,'省级代表性传承人','浙江绍兴','绍兴金氏调吊世家第四代传人，自幼随父金寿昌苦练基本功，擅长“双线一字”等悬吊绝技。','金光侠，1962年12月生，绍兴金氏调吊世家第四代传人，浙江省级非物质文化遗产调吊代表性传承人。\n\n他6岁起在父亲金寿昌的训导下每天早晚练习下腰、倒立等基本功，10余岁已掌握独轮车、翻跟斗等技艺，随后在屋梁吊布上练习调吊；历经十年磨砺，15岁时全面掌握调吊核心技艺。此后数十年，他不断丰富和创新调吊动作，使其更趋惊险、更具美感。\n\n他长期坚持授徒传艺，积极推动调吊进校园、进景区展演，协助整理调吊历史渊源与传承谱系，让这一绍兴民间绝技被更多人认识。','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(14,'金寿昌',1,'/uploads/inheritor/inheritor_jinshouchang.jpg',26,'国家级代表性传承人','浙江绍兴','绍兴金氏调吊世家第三代传人，2009年被授予国家级非物质文化遗产调吊代表性传承人，毕生钻研调吊技艺。','金寿昌，绍兴金氏调吊世家第三代传人，毕生从事调吊技艺的表演与研究。\n\n他在继承父辈技艺的基础上，将调吊动作归纳发展为“十八吊”“三十六吊”“七十二吊”等成套技法，动作造型优美、难度极高，常于庙会与喜庆场合登台献艺，被誉为绍兴调吊的代表人物。他倾心传艺，将一身绝技悉心传授给儿子金光侠等后辈。\n\n2009年6月，金寿昌被授予国家级非物质文化遗产代表性项目调吊代表性传承人。','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(15,'吕成',1,'/uploads/inheritor/inheritor_lvcheng.jpg',17,'国家级代表性传承人','浙江绍兴','嵊州竹编国家级代表性传承人，浙江省工艺美术大师，黄泽镇前良村人，嵊州市大志然工艺竹编厂创办人。','吕成，1972年2月生，嵊州市黄泽镇前良村人，嵊州竹编国家级代表性传承人、浙江省工艺美术大师，嵊州市大志然工艺竹编厂厂长。\n\n他自幼酷爱竹编，17岁随父吕香海学艺，又师承国家级工艺美术大师俞樟根。其作品《东方醒狮》《宫廷御膳篮》《盛世食篮》等屡获国家级、省级工艺美术博览会金奖，《龙舟》被清华大学美术学院博物馆收藏；2024年作品《青铜》获工艺美术“百鹤杯”金鼎奖。\n\n他创办的嵊州竹编非遗工坊入选2022年全国“非遗工坊典型案例”。2025年3月，吕成入选第六批国家级非物质文化遗产代表性传承人名单（嵊州竹编）。','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(16,'胡志明',1,'/uploads/inheritor/inheritor_huzhiming.jpg',1,'国家级代表性传承人','浙江绍兴','绍兴黄酒酿制技艺国家级代表性传承人，轻工大国工匠，中国黄酒行业首位“中国酿酒大师”，现任绍兴女儿红酿酒有限公司党委书记、董事长。','胡志明，1963年5月生，绍兴黄酒酿制技艺国家级代表性传承人，轻工大国工匠，中国黄酒行业首位“中国酿酒大师”。1981年，18岁的他进入绍兴市酿酒总厂（古越龙山前身）当学徒，先后师从李家寿、沈锡荣、王阿牛等黄酒名家。\n\n四十余年间，他从学徒成长为技术骨干和企业管理者，参与万吨机械化黄酒车间等历次技改项目，在工艺设计、技术改进、标准制定等方面贡献突出，曾获中国食品工业协会科学技术奖一等奖、浙江省科学技术奖三等奖等，并设立省级技能大师工作室，累计培养徒弟数十名。\n\n2025年3月，胡志明入选第六批国家级非物质文化遗产代表性传承人名单（绍兴黄酒酿制技艺）。','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(17,'张月来',1,'/uploads/inheritor/inheritor_zhangyuelai.jpg',7,'国家级代表性传承人','浙江绍兴','绍兴“桥王”，出身石桥匠世家，五十余年参与营造约160座石桥，2011年获评市级代表性传承人。','张月来，绍兴市越城区东湖街道柏舍村人，石桥营造技艺国家级代表性传承人。他出身石桥匠世家，少年时便跟随舅舅学习造桥。\n\n他掌握绍兴传统石桥营造的全套工艺，从选址、桥型设计、打桩、砌桥基、砌墩、架拱到装饰落成，并擅长不围堰、带水操作打桩等传统技法。五十余年间，他先后参与营造约160座石桥，所砌石桥牢固耐久、古韵犹存，被乡人称为“桥王”。同时，他通过书面、口头传承和制作桥模等形式义务传授绍兴石桥营造技艺。\n\n2011年12月，张月来被评定为市级非物质文化遗产（石桥营造技艺）代表性传承人；2025年3月，入选第六批国家级非物质文化遗产代表性传承人名单。','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(18,'陈鹏飞',1,'/uploads/inheritor/inheritor_chenpengfei.jpg',18,'国家级代表性传承人','浙江绍兴','上虞越窑青瓷烧制技艺国家级代表性传承人，1963年生于“瓷之源”上虞，推动越窑青瓷古法恢复与艺术陶瓷生活化。','陈鹏飞，1963年生于被称为“瓷之源”的绍兴上虞，越窑青瓷烧制技艺国家级代表性传承人，中国陶瓷工艺美术大师。17岁进厂当学徒，从瓷土粉碎、釉料配制到拉坯、施釉、烧窑，掌握了越窑青瓷全套工序。\n\n2009年，他成为越窑青瓷非遗项目代表性传承人；2013年主导的“越窑青瓷工艺恢复和新产品开发”项目通过省级技术鉴定并获浙江省科学技术奖二等奖。他提出“艺术陶瓷生活化”理念，将传统纹样与立体造型技法用于青瓷酒瓶、茶器等，作品曾于2024年被卡特中心收藏。\n\n2025年3月，陈鹏飞入选第六批国家级非物质文化遗产代表性传承人名单（越窑青瓷烧制技艺）。','2026-12-21 14:56:26','2026-12-21 14:56:26',0);
/*!40000 ALTER TABLE `inheritor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notice`
--

DROP TABLE IF EXISTS `notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notice` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title` varchar(100) NOT NULL COMMENT '公告标题',
  `content` text COMMENT '公告内容',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态 1发布 0草稿',
  `publish_time` datetime DEFAULT NULL COMMENT '发布时间',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统公告';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notice`
--

LOCK TABLES `notice` WRITE;
/*!40000 ALTER TABLE `notice` DISABLE KEYS */;
INSERT INTO `notice` VALUES (1,'绍兴非遗数字展示平台正式上线','绍兴非遗文化数字展示及资源管理平台今日正式上线。\n\n平台汇集非遗项目、代表性传承人、文化活动、非遗影像与文创商品五大板块，支持管理后台、Web 门户与微信小程序三端访问。公众可在线浏览项目详情、观看技艺影像、报名参与体验活动，并通过智能问答了解绍兴非遗的门类、技艺与传承现状。\n\n平台由网络传播学院数字媒体技术专业毕业设计项目组开发，数据来源于绍兴市文化广电旅游局、中国非物质文化遗产网等公开资料。',1,'2026-11-28 09:00:00','2026-11-28 14:03:34','2026-12-15 22:25:31',0),(2,'2026 绍兴非遗冬酿季活动公告','2026 年绍兴非遗冬酿季于 12 月启动，围绕绍兴黄酒酿制技艺开展系列体验活动。\n\n主要安排：12 月 20 日在中国黄酒博物馆举办冬酿体验营；12 月 28 日在柯岩鲁镇水上戏台演出社戏；2027 年 1 月 10 日在绍兴大剧院举办越剧折子戏专场。\n\n各项活动均需提前在平台报名，名额有限，报满即止。',1,'2026-12-01 10:30:00','2026-11-28 14:03:34','2026-12-15 22:25:31',0),(3,'“绍兴黄酒酿制技艺”专题影像上线','平台影像专区新增《绍兴黄酒冬酿：从浸米到封坛》，以纪录片镜头完整记录冬酿工序。\n\n影片时长近两分钟，涵盖浸米、蒸饭、摊凉、落曲、开耙、封坛等环节，可与“非遗项目—绍兴黄酒酿制技艺”详情页对照观看。',1,'2026-12-10 15:20:00','2026-12-02 15:54:34','2026-12-15 22:25:31',0),(4,'绍兴非遗数据库完成新一轮内容扩充','平台近日完成新一轮数据建设：新增绍剧、新昌调腔、越窑青瓷烧制技艺、安昌腊肠制作技艺等 29 个非遗项目，新增吴凤花、茅威涛、施洁净等 12 位代表性传承人，并补充 6 场非遗体验活动与 8 款非遗文创商品。\n\n非遗项目总数增至 38 项，覆盖传统技艺、传统美术、传统音乐、传统戏剧、曲艺、民俗、民间文学、传统体育游艺与杂技、传统医药九大门类；非遗数字地图已同步覆盖越城、柯桥、上虞、诸暨、嵊州、新昌六个区县。\n\n所有项目内容均参考中国非物质文化遗产网、浙江省非物质文化遗产网及绍兴市文化广电旅游局等公开资料整理。',1,'2026-12-21 10:00:00','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(5,'“安昌腊肠冬晒季·年味市集”报名开启','2026 年 12 月 27 日，“安昌腊肠冬晒季·年味市集”将在柯桥区安昌古镇廊棚老街举办。\n\n活动包含仁昌酱园老作坊参观、手工灌肠观摩、腊肠炒年糕教学与年味市集等环节，体验环节限额 40 人，请于 12 月 25 日 18:00 前在平台“非遗活动”栏目报名。\n\n冬酿季后续活动还有新昌调腔折子戏迎春专场、越窑青瓷拉坯体验课等，敬请关注。',1,'2026-12-16 09:30:00','2026-12-21 14:56:26','2026-12-21 14:56:26',0),(6,'“非遗项目”栏目新增级别筛选功能','为方便公众按级别浏览绍兴非遗资源，门户“非遗项目”页面新增级别筛选，可按“国家级 / 省级”快速查看项目，并可与分类、关键词、排序条件组合使用。\n\n目前平台收录国家级非遗项目 26 项、省级非遗项目 12 项，其中本轮新增国家级 19 项、省级 10 项，非遗项目总数达 38 项。',1,'2026-12-21 11:00:00','2026-12-21 14:56:26','2026-12-21 14:58:18',0);
/*!40000 ALTER TABLE `notice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item`
--

DROP TABLE IF EXISTS `order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_item` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_id` bigint unsigned NOT NULL COMMENT '订单id',
  `product_id` bigint unsigned NOT NULL COMMENT '商品id',
  `product_name` varchar(100) DEFAULT NULL COMMENT '商品名称快照',
  `product_image` varchar(255) DEFAULT NULL COMMENT '商品图片快照',
  `price` decimal(10,2) NOT NULL COMMENT '下单单价',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '数量',
  `total_amount` decimal(10,2) NOT NULL COMMENT '小计',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_order` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='订单明细';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item`
--

LOCK TABLES `order_item` WRITE;
/*!40000 ALTER TABLE `order_item` DISABLE KEYS */;
INSERT INTO `order_item` VALUES (1,1,1,'绍兴黄酒十年陈酿礼盒','https://picsum.photos/seed/p1/600/600',128.00,2,256.00,'2026-11-28 14:11:23'),(2,2,2,'越剧主题文创书签套装','https://picsum.photos/seed/p2/600/600',29.90,2,59.80,'2026-11-28 14:27:22'),(3,3,2,'越剧主题文创书签套装','https://picsum.photos/seed/p2/600/600',29.90,1,29.90,'2026-12-01 17:06:39'),(4,4,3,'兰亭序书法折扇','https://picsum.photos/seed/p3/600/600',45.00,2,90.00,'2026-12-02 15:52:31');
/*!40000 ALTER TABLE `order_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_no` varchar(32) NOT NULL COMMENT '订单编号',
  `user_id` bigint unsigned NOT NULL COMMENT '用户id',
  `total_amount` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '订单总额',
  `pay_amount` decimal(10,2) DEFAULT NULL COMMENT '实付金额',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0待付款 1待发货 2待收货 3已完成 4退款 5已取消',
  `pay_type` tinyint DEFAULT NULL COMMENT '支付方式 1支付宝',
  `pay_time` datetime DEFAULT NULL COMMENT '支付时间',
  `shipping_name` varchar(50) DEFAULT NULL COMMENT '收货人',
  `shipping_phone` varchar(20) DEFAULT NULL COMMENT '收货电话',
  `shipping_address` varchar(255) DEFAULT NULL COMMENT '收货地址',
  `logistics_company` varchar(50) DEFAULT NULL COMMENT '物流公司',
  `logistics_no` varchar(50) DEFAULT NULL COMMENT '物流单号',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_no` (`order_no`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'FY17958462830513192',1,256.00,256.00,5,NULL,NULL,'杨浩','13800001234','浙江省绍兴市越城区非遗路1号',NULL,NULL,NULL,'2026-11-28 14:11:23','2026-11-28 14:11:23',0),(2,'FY17958472429586716',1,59.80,59.80,5,NULL,NULL,'杨浩','19518570609','浙江越秀外国语学院',NULL,NULL,NULL,'2026-11-28 14:27:22','2026-11-28 14:27:22',0),(3,'FY17961159991557628',2,29.90,29.90,1,1,'2026-12-01 17:06:39','杨浩','13800000000','浙江省绍兴市越城区',NULL,NULL,'模拟支付测试','2026-12-01 17:06:39','2026-12-01 17:06:39',0),(4,'FY17961979517435810',2,90.00,90.00,3,1,'2026-12-02 15:52:32','杨浩','13800000000','绍兴越城区','顺丰速运','SF1234567890',NULL,'2026-12-02 15:52:31','2026-12-02 15:52:31',0);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `shop_id` bigint unsigned NOT NULL COMMENT '店铺id',
  `category_id` bigint unsigned NOT NULL COMMENT '分类id',
  `name` varchar(100) NOT NULL COMMENT '商品名称',
  `cover_image` varchar(255) DEFAULT NULL COMMENT '封面图',
  `images` text COMMENT '图片集合(JSON)',
  `price` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '售价',
  `original_price` decimal(10,2) DEFAULT NULL COMMENT '原价',
  `stock` int NOT NULL DEFAULT '0' COMMENT '库存',
  `sales` int NOT NULL DEFAULT '0' COMMENT '销量',
  `description` varchar(500) DEFAULT NULL COMMENT '简介',
  `content` text COMMENT '富文本详情',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态 1上架 0下架',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_shop` (`shop_id`),
  KEY `idx_category` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='文创商品';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,1,1,'绍兴手工冬酿陶坛黄酒 5L','/uploads/product/product_wine.jpg','[\"/uploads/product/product_wine.jpg\"]',599.00,699.00,60,23,'选用鉴湖水与传统麦曲冬酿，陶坛封存三年以上，酒体琥珀透亮、醇厚回甘，配手提礼箱。','原料：糯米、小麦、鉴湖水\n规格：5L 陶坛装\n酒精度：15.0%vol\n类型：半干型（加饭）\n陈贮：三年以上\n产地：浙江绍兴\n\n陶坛透气而不渗漏，酒液在坛中缓慢氧化老熟，香气层次较瓶装更为丰富。开坛后建议分装冷藏，两周内饮毕。',1,'2026-11-28 14:03:34','2026-12-15 22:25:31',0),(2,1,1,'兰亭序洒金宣纸折扇','/uploads/product/product_fan.jpg','[\"/uploads/product/product_fan.jpg\"]',68.00,88.00,200,156,'十寸竹骨折扇，扇面影印《兰亭集序》全文，洒金宣纸，附锦盒，可作陈设或纳凉。','扇骨：天然竹骨，十寸十八档\n扇面：洒金宣纸，双面印刷《兰亭集序》\n包装：锦盒装，附扇袋\n\n王羲之于永和九年（353年）三月三日与友人雅集兰亭，写下“天下第一行书”《兰亭集序》。扇面取冯承素摹本，行气连贯，可细观其笔势。',1,'2026-11-28 14:03:34','2026-12-15 22:25:31',0),(3,1,1,'绍兴花雕彩绘小坛摆件','/uploads/product/product_huadiao.jpg','[\"/uploads/product/product_huadiao.jpg\"]',128.00,158.00,80,41,'传统沥粉彩绘工艺制作的小型花雕坛，纹样取吉祥花鸟，可作茶席陈设与伴手礼。','工艺：沥粉勾线、油泥堆塑、彩绘描金\n尺寸：高约 18cm\n材质：陶坛\n纹样：吉祥花鸟（随机发花）\n\n花雕原为绍兴婚嫁“女儿酒”的酒坛装饰，旧时富家生女即酿数坛、请匠人彩绘，待出嫁时陪嫁。此款小坛沿用传统工序手工制作，坛口密封，可作摆件亦可贮酒。',1,'2026-11-28 14:03:34','2026-12-15 22:25:31',0),(4,1,2,'绍兴纯手工乌毡帽','/uploads/product/product_hat.jpg','[\"/uploads/product/product_hat.jpg\"]',89.00,108.00,150,68,'纯羊毛手工擀制，厚实挺括，防水保暖，是绍兴船老大与鲁迅笔下的经典形象。','材质：100% 羊毛\n工艺：手工擀毡、定型\n尺码：均码（可微调）\n颜色：乌黑\n\n乌毡帽是绍兴水乡男子的传统头饰，船老大摇橹时戴以遮阳挡雨，鲁迅笔下阿Q、孔乙己亦戴此帽。纯羊毛擀制，毡体紧密，冬季保暖、小雨不渗。',1,'2026-12-15 22:25:42','2026-12-15 22:25:42',0),(5,1,3,'越窑青瓷莲瓣品茗杯','/uploads/product/product_qingci_cup.jpg','[\"/uploads/product/product_qingci_cup.jpg\"]',128.00,168.00,120,36,'上虞青瓷工艺手工拉坯成型，釉色如湖水初青，杯壁刻莲瓣纹，杯沿微撇，握感温润，宜作主人杯。','品类：青瓷品茗杯（主人杯）\n材质：瓷土、石灰釉\n釉色：梅子青\n尺寸：口径约8cm，高约5.5cm\n容量：约90ml\n工艺：手工拉坯、修坯、刻花、施釉、高温烧制\n产地：浙江绍兴上虞\n\n越窑青瓷以“千峰翠色”著称，釉面温润似玉。杯壁刻莲瓣纹，线条舒展。手工制品个体略有差异，开片与色差属正常现象。可用洗碗机清洗，避免骤冷骤热。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(6,1,3,'嵊州竹编茶点提篮','/uploads/product/product_bamboo_tray.jpg','[\"/uploads/product/product_bamboo_tray.jpg\"]',158.00,198.00,80,27,'嵊州竹编手艺，选用三年以上毛竹，破篾抽丝手工编织茶点果盘、提篮，疏朗透气，可摆茶席亦可盛果点。','品类：竹编茶点提篮/果盘\n材质：毛竹\n工艺：破篾、刮青、抽丝、手工编织\n规格：茶盘、提篮多款可选\n产地：浙江绍兴嵊州\n\n嵊州竹编已列入国家级非遗名录。竹器初用可取淡盐水擦拭，通风晾干，避免暴晒与长时间浸泡。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(7,1,4,'安昌手工腊肠礼盒 500g×2','/uploads/product/product_sausage_gift.jpg','[\"/uploads/product/product_sausage_gift.jpg\"]',118.00,138.00,150,64,'安昌古镇冬晒腊肠，精选后腿精肉配古法酱油手工灌制，自然风干，咸中带甜、酱香浓郁，礼盒装。','配料：猪后腿精肉、肥膘、酱油、黄酒、白砂糖、食盐\n规格：500g×2袋（礼盒装）\n工艺：手工灌肠、冬日晾晒风干\n保质期：阴凉干燥处六个月\n产地：浙江绍兴柯桥\n\n食用方法：蒸二十分钟切片即食，或与年糕、米饭同蒸。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(8,1,4,'枫桥千年香榧礼盒','/uploads/product/product_xiangfei_gift.jpg','[\"/uploads/product/product_xiangfei_gift.jpg\"]',148.00,178.00,100,48,'诸暨枫桥老树香榧，古法炒制，壳薄仁满，酥脆甘香，礼盒罐装，送礼自享皆宜。','配料：香榧\n净含量：约500g（罐装礼盒）\n产地：浙江绍兴诸暨\n工艺：采摘脱皮、堆沤、炒制\n保质期：十二个月\n\n香榧是诸暨枫桥特产，古树香榧壳薄易剥、仁满香酥。食用时轻压香榧尖端即可脱壳，去黑衣更佳。开封后密封保存，防潮防氧化。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(9,1,4,'嵊州老面小笼包 速冻礼盒','/uploads/product/product_xiaolongbao.jpg','[\"/uploads/product/product_xiaolongbao.jpg\"]',49.90,59.90,200,88,'嵊州小笼制作技艺出品，老面发酵、鲜肉小葱作馅，现包速冻锁鲜，蒸十分钟即可享用古镇早点风味。','配料：小麦粉、猪肉、小葱、酱油、食用盐等\n规格：125g×8包（约40只）\n贮存条件：-18℃以下冷冻保存\n保质期：十二个月\n产地：浙江绍兴嵊州\n\n食用方法：无需解冻，水开后中火蒸约10分钟即可。搭配一碟鲜甜微辣的豆瓣酱风味更佳。',1,'2026-12-21 14:56:26','2026-12-21 15:00:30',0),(10,1,4,'仁昌母子酱油 330ml','/uploads/product/product_soy_sauce.jpg','[\"/uploads/product/product_soy_sauce.jpg\"]',45.00,52.00,180,53,'安昌仁昌酱园古法酿造，先后两次发酵、日晒夜露，酱香醇厚、咸鲜回甘，红烧蘸食皆宜。','配料：水、黄豆、小麦粉、食用盐\n净含量：330ml\n工艺：传统古法酿造（母子酱油）\n产地：浙江绍兴柯桥\n保质期：二十四个月\n\n仁昌酱园创于清光绪十八年（1892年），“母子酱油”以首次压榨之酱油为母、再经二次发酵而成。开封后请冷藏。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(11,1,2,'同山烧原浆小酒 500ml','/uploads/product/product_tongshan_bottle.jpg','[\"/uploads/product/product_tongshan_bottle.jpg\"]',89.00,108.00,120,39,'诸暨同山传统土法酿造，本地高粱配小曲固态发酵，酒色清亮、入口甘冽，粮食原浆香气纯正。','原料：高粱、水、小曲\n酒精度：52%vol\n净含量：500ml\n香型：清香型白酒\n产地：浙江绍兴诸暨\n\n同山烧为诸暨同山一带传统农家烧酒，酒体清亮微黄、入口甘爽。过量饮酒有害健康，未成年人请勿饮用。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(12,1,1,'梁祝化蝶真丝方巾','/uploads/product/product_silk_scarf.jpg','[\"/uploads/product/product_silk_scarf.jpg\"]',198.00,258.00,60,22,'取越剧《梁祝》化蝶意象，蝶影翩跹、墨彩氤氲，真丝触感柔滑，可作披肩，亦可作装饰。','材质：真丝\n尺寸：约68×68cm\n图案：梁祝化蝶\n包装：礼盒装\n产地：浙江绍兴\n\n梁祝传说列入第一批国家级非遗名录，越剧《梁山伯与祝英台》为经典保留剧目。建议干洗或冷水轻柔手洗，阴凉平铺晾干。',1,'2026-12-21 14:56:26','2026-12-21 14:56:26',0);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_category`
--

DROP TABLE IF EXISTS `product_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_category` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(50) NOT NULL COMMENT '分类名称',
  `parent_id` bigint unsigned DEFAULT '0' COMMENT '父级id',
  `sort` int DEFAULT '0' COMMENT '排序',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_parent` (`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_category`
--

LOCK TABLES `product_category` WRITE;
/*!40000 ALTER TABLE `product_category` DISABLE KEYS */;
INSERT INTO `product_category` VALUES (1,'非遗周边',0,1,'2026-11-28 12:48:24','2026-11-28 12:48:24',0),(2,'酒水茶饮',0,2,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(3,'手作器物',0,3,'2026-12-21 14:56:26','2026-12-21 14:56:26',0),(4,'风物特产',0,4,'2026-12-21 14:56:26','2026-12-21 14:56:26',0);
/*!40000 ALTER TABLE `product_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_comment`
--

DROP TABLE IF EXISTS `product_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_comment` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `product_id` bigint unsigned NOT NULL COMMENT '商品id',
  `user_id` bigint unsigned NOT NULL COMMENT '用户id',
  `order_id` bigint unsigned DEFAULT NULL COMMENT '订单id',
  `score` tinyint NOT NULL DEFAULT '5' COMMENT '评分1-5',
  `content` varchar(500) DEFAULT NULL COMMENT '评价内容',
  `images` text COMMENT '评价图片(JSON)',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_product` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品评价';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_comment`
--

LOCK TABLES `product_comment` WRITE;
/*!40000 ALTER TABLE `product_comment` DISABLE KEYS */;
INSERT INTO `product_comment` VALUES (1,1,2,NULL,5,'坛子很有质感，冬天温着喝很舒服，家里长辈都说正宗。','[]','2026-12-18 20:12:00'),(2,5,1,NULL,5,'杯子釉色很润，拿在手里沉甸甸的，朋友来了都问在哪买的。','[]','2026-12-15 18:40:00'),(3,5,2,NULL,5,'包装很用心，莲瓣刻花清晰，配我的岩茶刚刚好。','[]','2026-12-17 10:26:00'),(4,6,3,NULL,5,'竹编很细密，没有毛刺，放茶点拍照很出片。','[]','2026-12-18 15:02:00'),(5,7,1,NULL,5,'蒸着吃特别香，肥瘦刚好，家里老人很喜欢。','[]','2026-12-12 12:31:00'),(6,7,2,NULL,4,'味道不错，稍微偏咸一点，配米饭正好。','[]','2026-12-14 19:05:00'),(7,8,3,NULL,5,'壳薄好剥，颗粒饱满，越嚼越香。','[]','2026-12-13 21:15:00'),(8,9,2,NULL,5,'老面皮很松软，蒸十分钟跟现包的一样，小朋友很爱吃。','[]','2026-12-16 08:22:00'),(9,10,1,NULL,5,'红烧肉颜色特别亮，酱香味浓，会回购。','[]','2026-12-11 17:48:00'),(10,11,3,NULL,4,'入口有点冲，回甘明显，口粮酒可以。','[]','2026-12-15 22:08:00'),(11,12,2,NULL,5,'丝巾颜色很雅致，化蝶图案细腻，送妈妈很合适。','[]','2026-12-19 14:30:00');
/*!40000 ALTER TABLE `product_comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_favorite`
--

DROP TABLE IF EXISTS `product_favorite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_favorite` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint unsigned NOT NULL COMMENT '用户id',
  `product_id` bigint unsigned NOT NULL COMMENT '商品id',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`),
  KEY `idx_product` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_favorite`
--

LOCK TABLES `product_favorite` WRITE;
/*!40000 ALTER TABLE `product_favorite` DISABLE KEYS */;
INSERT INTO `product_favorite` VALUES (1,1,1,'2026-11-28 14:10:23');
/*!40000 ALTER TABLE `product_favorite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shop`
--

DROP TABLE IF EXISTS `shop`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shop` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '店铺名称',
  `logo` varchar(255) DEFAULT NULL COMMENT '店铺logo',
  `owner` varchar(50) DEFAULT NULL COMMENT '店主',
  `phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `description` varchar(500) DEFAULT NULL COMMENT '店铺简介',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态 1营业 0停业',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='店铺信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shop`
--

LOCK TABLES `shop` WRITE;
/*!40000 ALTER TABLE `shop` DISABLE KEYS */;
INSERT INTO `shop` VALUES (1,'绍兴非遗文创馆','/uploads/heritage/heritage_huadiao.jpg','文创馆运营组','0575-88888888','官方授权非遗文创店铺，汇集绍兴黄酒、越剧、花雕、乌毡帽等主题文创产品。',1,'2026-11-28 14:03:34','2026-12-15 22:25:31',0);
/*!40000 ALTER TABLE `shop` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(50) NOT NULL COMMENT '登录账号',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `nickname` varchar(50) DEFAULT NULL COMMENT '昵称',
  `real_name` varchar(50) DEFAULT NULL COMMENT '真实姓名',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像',
  `gender` tinyint DEFAULT '0' COMMENT '性别 0未知 1男 2女',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态 1正常 0禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='普通用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'user','6ad14ba9986e3615423dfca256d04e3f','测试用户',NULL,NULL,1,NULL,NULL,1,'2026-11-28 12:34:28','2026-11-28 12:34:28',0),(2,'haohao','e10adc3949ba59abbe56e057f20f883e','浩浩',NULL,NULL,0,NULL,NULL,1,'2026-11-28 12:35:14','2026-11-28 12:35:14',0),(3,'testuser01','47ec2dd791e31e2ef2076caf64ed9b3d','测试用户',NULL,NULL,0,'13900000001',NULL,1,'2026-11-28 14:16:59','2026-11-28 14:16:59',0);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `video`
--

DROP TABLE IF EXISTS `video`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `video` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `category_id` bigint unsigned NOT NULL COMMENT '分类id',
  `title` varchar(100) NOT NULL COMMENT '视频标题',
  `cover_image` varchar(255) DEFAULT NULL COMMENT '封面图',
  `video_url` varchar(255) NOT NULL COMMENT '视频地址',
  `duration` varchar(20) DEFAULT NULL COMMENT '时长',
  `view_count` bigint NOT NULL DEFAULT '0' COMMENT '浏览量',
  `content` varchar(500) DEFAULT NULL COMMENT '简介',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_category` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='视频展览';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `video`
--

LOCK TABLES `video` WRITE;
/*!40000 ALTER TABLE `video` DISABLE KEYS */;
INSERT INTO `video` VALUES (1,1,'绍兴黄酒冬酿：从浸米到封坛','/uploads/heritage/heritage_huangjiu.jpg','/uploads/video/huangjiu.mp4','01:52',1271,'纪录片镜头下的绍兴黄酒冬酿：浸米、蒸饭、摊凉、落缸、开耙、封坛陈贮，完整呈现传统工序。','2026-11-28 14:03:34','2026-12-15 22:52:57',0),(2,2,'越剧《游子吟》舞台选段','/uploads/heritage/heritage_yueju.jpg','/uploads/video/yueju.mp4','01:20',944,'绍兴大剧院演出现场，浙江越剧团演出《游子吟》片段，可见越剧水袖、台步与唱腔程式。','2026-11-28 14:03:34','2026-12-15 22:37:44',0);
/*!40000 ALTER TABLE `video` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `video_category`
--

DROP TABLE IF EXISTS `video_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `video_category` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(50) NOT NULL COMMENT '分类名称',
  `sort` int DEFAULT '0' COMMENT '排序',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='视频分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `video_category`
--

LOCK TABLES `video_category` WRITE;
/*!40000 ALTER TABLE `video_category` DISABLE KEYS */;
INSERT INTO `video_category` VALUES (1,'技艺展示',1,'2026-11-28 14:03:34','2026-11-28 14:03:34',0),(2,'戏曲欣赏',2,'2026-11-28 14:03:34','2026-11-28 14:03:34',0);
/*!40000 ALTER TABLE `video_category` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-21 15:00:30

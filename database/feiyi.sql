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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='非遗活动';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity`
--

LOCK TABLES `activity` WRITE;
/*!40000 ALTER TABLE `activity` DISABLE KEYS */;
INSERT INTO `activity` VALUES (1,'绍兴黄酒冬酿体验营','线下体验','/uploads/activity/activity_huangjiu.jpg','中国黄酒博物馆（绍兴市越城区光相桥）','2026-12-20 09:00:00','2026-12-20 16:30:00','2026-12-18 18:00:00',40,12,'走进中国黄酒博物馆，跟随酿酒师傅了解绍兴黄酒两千五百余年的酿造历史，并亲手体验冬酿工序。\n\n活动安排：\n1. 参观黄酒博物馆展厅，了解黄酒起源、品类与鉴湖水系\n2. 师傅讲解酒药、麦曲制作与开耙要领\n3. 亲手体验浸米、蒸饭、落缸拌曲\n4. 品鉴元红、加饭、善酿、香雪四类酒样\n5. 封坛留念，领取体验证书\n\n时长约六小时，含午餐。建议穿着便于活动的衣物，现场提供围裙与手套。',1,'2026-11-28 14:03:34','2026-12-15 22:25:31',0),(2,'越剧经典折子戏专场','文艺演出','/uploads/activity/activity_yueju.jpg','绍兴大剧院（越城区解放北路）','2027-01-10 19:30:00','2027-01-10 21:30:00','2027-01-08 20:00:00',300,87,'由绍兴本地院团联袂献演，选取越剧流传最广的经典折子，一晚看尽江南戏曲的婉转清丽。\n\n演出剧目：\n1.《梁山伯与祝英台·十八相送》\n2.《红楼梦·黛玉葬花》\n3.《西厢记·拷红》\n4.《祥林嫂·祝福》\n5.《五女拜寿·奉汤》\n\n演出时长约一百二十分钟，含中场休息十五分钟。凭电子票入场，提前三十分钟检票。',1,'2026-11-28 14:03:34','2026-12-15 22:25:31',0),(3,'水乡社戏·鲁镇夜戏台','民俗展演','/uploads/activity/activity_zhan.jpg','柯岩风景区鲁镇水上戏台','2026-12-28 18:30:00','2026-12-28 20:30:00','2026-12-26 18:00:00',120,46,'入夜后的鲁镇，水上戏台灯火通明，观众乘乌篷船围台而坐，看一场鲁迅笔下的社戏。\n\n演出内容：\n1. 社戏《祥林嫂》选段\n2. 绍兴莲花落《翠姐姐回娘家》选段\n3. 水上戏台民俗表演\n\n每船限乘四人，活动含乌篷船往返与热黄酒一盏。遇雨顺延，具体以短信通知为准。',1,'2026-12-15 22:25:42','2026-12-15 22:25:42',0);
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
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='浏览日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `browse_log`
--

LOCK TABLES `browse_log` WRITE;
/*!40000 ALTER TABLE `browse_log` DISABLE KEYS */;
INSERT INTO `browse_log` VALUES (1,NULL,1,1,'2026-11-28 14:04:19'),(2,NULL,3,1,'2026-11-28 14:09:50'),(3,NULL,2,1,'2026-11-28 14:13:17'),(4,NULL,3,2,'2026-11-28 14:26:18'),(5,NULL,1,2,'2026-12-01 15:44:29'),(6,NULL,1,2,'2026-12-15 22:08:37'),(7,NULL,1,3,'2026-12-15 22:10:23'),(8,NULL,1,1,'2026-12-15 22:26:54'),(9,NULL,1,2,'2026-12-15 22:27:11'),(10,NULL,2,1,'2026-12-15 22:27:34'),(11,NULL,3,1,'2026-12-15 22:27:35'),(12,NULL,3,1,'2026-12-15 22:28:10'),(13,NULL,2,2,'2026-12-15 22:28:14'),(14,NULL,1,1,'2026-12-15 22:37:18'),(15,NULL,3,1,'2026-12-15 22:37:59'),(16,NULL,1,3,'2026-12-15 22:51:46'),(17,NULL,2,1,'2026-12-15 22:52:57'),(18,NULL,3,2,'2026-12-15 22:53:55');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='购物车';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='非遗分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'传统技艺',0,1,NULL,'2026-11-28 12:39:56','2026-11-28 12:39:56',0),(2,'传统美术',0,2,NULL,'2026-11-28 12:39:56','2026-11-28 12:39:56',0),(3,'传统音乐',0,0,'','2026-11-28 13:02:33','2026-11-28 13:02:33',0),(4,'传统戏剧',0,4,NULL,'2026-12-15 22:25:30','2026-12-15 22:25:30',0),(5,'曲艺',0,5,NULL,'2026-12-15 22:25:30','2026-12-15 22:25:30',0),(6,'民俗',0,6,NULL,'2026-12-15 22:25:31','2026-12-15 22:25:31',0);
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
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='非遗项目';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `heritage`
--

LOCK TABLES `heritage` WRITE;
/*!40000 ALTER TABLE `heritage` DISABLE KEYS */;
INSERT INTO `heritage` VALUES (1,1,1,'绍兴黄酒酿制技艺','国家级非物质文化遗产','绍兴市（鉴湖水系）','/uploads/heritage/heritage_huangjiu.jpg','/uploads/video/huangjiu.mp4','以糯米、麦曲与鉴湖水冬酿而成，经浸米、蒸饭、开耙、榨酒、煎酒、坛陈等工序，发酵八十余天、陈贮三年以上，分为元红、加饭、善酿、香雪四类。2006年列入第一批国家级非遗名录。','绍兴黄酒以糯米、麦曲和鉴湖水为原料，是稻米黄酒的典型代表，也是中国黄酒中最具代表性的品类。\n\n传统酿制讲究“冬酿”。农历七月制酒药，九月制麦曲，十月制淋饭（俗称酒娘），大雪前后落缸开酿，至次年立春结束，主发酵与后酵合计长达八十余天。选择冬季酿造，一是气温低、杂菌不易繁殖，二是鉴湖冬季水质清冽，酿出的酒体更为纯净。\n\n主要工序依次为：筛米、浸米、蒸饭、摊冷、落作（加麦曲、淋饭与鉴湖水）、主发酵、开耙、灌坛后酵、榨酒、澄清、勾兑、煎酒、坛装陈酿。其中开耙是控制发酵温度与风味走向的关键环节，需酿酒师傅凭手感与经验判断何时开耙、开几次，被称为“黄酒之魂”。\n\n成品按糖度与工艺分为元红、加饭、善酿、香雪四大类型，坛装陈酿三年以上方可出厂。酒体呈琥珀色，香气醇厚，入口柔和。\n\n2006年5月，绍兴黄酒酿制技艺经国务院批准列入第一批国家级非物质文化遗产名录。',2867,1,'2026-11-28 14:03:34','2026-12-15 22:37:18',0),(2,4,NULL,'越剧','国家级非物质文化遗产','浙江嵊州','/uploads/heritage/heritage_yueju.jpg','/uploads/video/yueju.mp4','发源于嵊州，中国第二大戏曲剧种。唱腔以尺调、弦下调为主，长于抒情，表演细腻，代表剧目有《梁山伯与祝英台》《红楼梦》《西厢记》等。2006年列入第一批国家级非遗名录。','越剧发源于浙江嵊州一带，20世纪初由当地“落地唱书”吸收戏曲表演形式逐步形成。早期多为男班，后以女班兴盛，形成清丽婉转、细腻抒情的艺术风格，现为中国第二大戏曲剧种。\n\n唱腔以尺调、弦下调为主，辅以四工调等，旋律流畅、善于叙事抒情。表演讲究手眼身法步的细腻表达，水袖、台步、身段皆有程式。题材多取自民间故事与文学名著，语言以嵊州方言为基础，念白接近书面语，易于外地观众理解。\n\n代表剧目有《梁山伯与祝英台》《红楼梦》《西厢记》《祥林嫂》《五女拜寿》《陆游与唐琬》等。其中《梁山伯与祝英台》于1953年拍成新中国第一部彩色戏曲电影，使越剧影响扩及全国。\n\n绍兴是越剧的重要流布区域与演出中心，嵊州建有越剧博物馆与越剧艺术学校，绍兴小百花越剧团、绍兴市越剧团等院团长期活跃于舞台，并多次赴海外演出。\n\n2006年5月，越剧列入第一批国家级非物质文化遗产名录。',3413,1,'2026-11-28 14:03:34','2026-12-15 22:27:11',0),(3,5,NULL,'绍兴莲花落','国家级非物质文化遗产','绍兴市柯桥区','/uploads/heritage/heritage_lianhualuo.jpg',NULL,'绍兴流传最广的地方曲艺，一人多角、方言说唱，四胡与鼓板伴奏，语言诙谐、故事性强，代表曲目有《翠姐姐回娘家》《闹稽山》。2006年列入第一批国家级非遗名录。','绍兴莲花落是绍兴地区流传最广的地方曲艺之一，因主唱者手持串有铜钱的竹板击节、唱腔起落如莲花开合而得名。\n\n表演以一人多角的说唱为主，用绍兴方言演唱，说表与唱腔交替进行，辅以四胡、鼓板伴奏。语言诙谐生动，故事性强，多取材于民间生活与乡土人物，善于在叙事中穿插笑料，深受乡村观众喜爱。\n\n传统曲目既有《翠姐姐回娘家》《闹稽山》《何文秀》等长篇，也有大量即兴编唱的短段。演唱者需在生、旦、丑等角色间快速切换，靠声腔与身段区分人物，对说唱功底要求很高。\n\n绍兴莲花落由走街串巷的“落地唱”逐步发展为舞台艺术。柯桥区是其核心流布区域，建有莲花书场、钱清江墅等传承基地，常年开展周末剧场演出与传习活动。\n\n2006年5月，绍兴莲花落列入第一批国家级非物质文化遗产名录。',1874,1,'2026-11-28 14:03:34','2026-12-15 22:51:46',0),(4,5,2,'绍兴平湖调','国家级非物质文化遗产','绍兴市','/uploads/heritage/heritage_pinghu.jpg',NULL,'又称越郡南词，有曲艺中“阳春白雪”之誉。一人自弹三弦说唱，另设二至六人伴奏，文辞高雅、一唱三叹。2006年列入第一批国家级非遗名录。','绍兴平湖调又称“越郡南词”，简称“绍兴平调”，是流行于绍兴及周边地区的一种坐唱曲艺。相传初创于明代初期，成型于清代初期，向有“曲艺中的阳春白雪”之称。\n\n演唱由一人自弹三弦说唱，另设二至六人分持二胡、扬琴、琵琶、箫等乐器伴奏。按伴奏人数分为“三品”“五品”“七品”。文辞高雅，曲调以〔平湖调〕为主，含〔蓑衣谱〕〔细调〕等板式，唱腔一唱三叹，意境深远，对演唱者的文学修养与声腔控制要求极高。\n\n曲目分短篇“节诗”与中长篇“回书”两类。传统节目有《曾记梨花》《白蛇传》《甘罗记》《古玉杯》《双鱼坠》等，多改编自弹词与戏曲故事。\n\n因文辞古雅、传习不易，绍兴平湖调一度面临后继乏人的困境。近年来绍兴市文化馆（市非遗中心）持续举办专场展演与培训班，国家级代表性传承人郑关富、王玉英长期从事教学与演出。\n\n2006年5月，绍兴平湖调列入第一批国家级非物质文化遗产名录。',1206,1,'2026-12-15 22:25:31','2026-12-15 22:25:31',0),(5,5,6,'绍兴宣卷','国家级非物质文化遗产','绍兴市柯桥区','/uploads/heritage/heritage_xuanjuan.jpg',NULL,'带宗教色彩的说唱艺术，围桌而坐、照本宣唱“宝卷”，分任生旦净丑，多用于祀神祈福。2008年列入第二批国家级非遗名录。','绍兴宣卷是带有宗教色彩的说唱艺术，多用于祀神祈福、庙会还愿等民俗场合。它形成于清代后期，清末民初流布于上海、杭州、苏州、绍兴、宁波等地，至今已有一百五十余年历史。\n\n艺人演唱时围桌而坐，卷本置于桌上，照本宣唱，故称“宣卷”。唱本通称“宝卷”，总数约百部，内容或取材佛经故事，如《目连宝卷》《刘香女宝卷》；或与戏曲同目，如《琵琶记》《西厢记》《碧玉簪》。\n\n坐唱按方位分任角色：面南者为“禄位”（书位），负责翻卷本，多任旦角；东向者为“福位”（鱼位），击高音木鱼节拍，多任杂色；西向者为“寿位”（静位），击醒木助唱，多任生角。若四人演唱，另设“茶位”斟茶助唱。唱腔统称“宣卷调”，揉合绍剧五宫调、调腔佛莲花与民间小调，帮唱以“南无阿弥陀佛”作辞腔收束。\n\n宣卷无需搭建舞台，桌子一摆便可开唱，是绍兴民间最具生活气息的曲艺形式之一。柯桥区钱清一带至今活跃着多个宣卷班。\n\n2008年6月，绍兴宣卷列入第二批国家级非物质文化遗产名录。',968,1,'2026-12-15 22:25:31','2026-12-15 22:25:31',0),(6,6,NULL,'水乡社戏','国家级非物质文化遗产','绍兴市','/uploads/heritage/heritage_shexi.jpg',NULL,'绍兴水乡庙会年节演出的民俗戏剧。戏台多建于庙前河上，观众乘乌篷船看戏，鲁迅《社戏》所写即此景。2008年列入第二批国家级非遗名录。','社戏是绍兴水乡在庙会、年节、祭祀时演出的民俗戏剧活动。其源头可追溯至远古时期的祭祀歌舞，宋元时期完成祭祀活动与戏曲表演的结合，形成“社、祭、戏”相统一的格局。\n\n绍兴水乡的戏台多构筑在土地庙之类寺庙前的河上，故称“河台”“万年台”。台前水面即观众席，每逢社日，乌篷船、出畈船挤满河面，船上观戏，锣鼓声与橹声相和。鲁迅在《社戏》《女吊》《无常》等作品中反复描摹这一场景，使水乡社戏广为人知。\n\n演出内容以越剧、绍剧、绍兴大班及目连戏为主，兼有民间小调与杂耍。春祈秋报、节日盛典、迎神赛会是社戏最集中的时段，各乡镇群众云集，戏场锣鼓喧天。\n\n柯桥区鲁镇、安昌古镇、越城区东浦等地至今保留水上戏台，常年演出社戏，成为水乡文化旅游的重要内容。\n\n2008年6月，水乡社戏列入第二批国家级非物质文化遗产名录。',2140,1,'2026-12-15 22:25:31','2026-12-15 22:25:31',0),(7,1,NULL,'石桥营造技艺','国家级非物质文化遗产','绍兴市','/uploads/heritage/heritage_shiqiao.jpg',NULL,'绍兴“桥乡”的造桥技艺。条石错缝叠砌、榫卯咬合不用铁钉，南宋八字桥一桥跨三河、连通四向道路。2008年列入第二批国家级非遗名录。','绍兴素有“桥乡”之称，境内现存古桥数百座，自宋代以来形成成熟的石桥营造技艺，包括石梁桥、石拱桥、多跨组合桥等多种形制。\n\n营造技艺涵盖选址、奠基、砌墩、架梁、铺面、栏板雕饰等环节。桥墩以条石错缝叠砌，石缝间以榫卯咬合、不加铁钉，依靠石材自重与咬合力承重；桥面铺石板，两侧设栏板与望柱，雕刻纹样多为莲花、如意、云水。\n\n位于绍兴古城八字桥直街东端的八字桥，始建于南宋嘉泰年间，现存桥体为1256年重建。它建在三河交汇处，由主桥与辅桥组成，四组台阶分向东南西北，形似“八”字，实现陆路与水路各行其道，被称为古代的“水上立交桥”。\n\n当地工匠遵循“一桥一法”，因水势、河宽与两岸地形确定桥型与跨径。桥梁与河埠、台门、纤道共同构成水乡聚落的肌理。\n\n2008年6月，石桥营造技艺列入第二批国家级非物质文化遗产名录。',1522,1,'2026-12-15 22:25:31','2026-12-15 22:25:31',0),(8,2,4,'绍兴花雕制作工艺','浙江省级非物质文化遗产','绍兴市','/uploads/heritage/heritage_huadiao.jpg',NULL,'在陶坛上以沥粉、堆塑、彩绘装饰的传统美术工艺。旧时作女儿酒陪嫁，清代文献已有“花雕”之名。2007年列入第二批浙江省级非遗名录。','花雕是绍兴黄酒包装与传统美术相结合的产物，指在内装黄酒的陶坛外表或塑或画、施以五彩浮雕装饰的工艺，因坛身纹饰繁复如花而得名。\n\n制作以陶坛为载体，运用沥粉、油泥堆塑、彩绘三大工艺：先以沥粉勾出纹样轮廓，再堆塑人物、花鸟、亭台等浮雕，最后敷彩描金。题材多为吉祥图案与戏曲故事，如“八仙过海”“龙凤呈祥”“嫦娥奔月”，并配以“花好月圆”“状元及第”等彩头文字。\n\n旧时绍兴人家生女即酿数坛，请匠人在坛上彩绘，待女儿出嫁时以坛酒陪嫁，称为“女儿酒”。清代梁章钜《浪迹续谈》已有“其坛率以彩绘，名曰花雕”的记载。清光绪年间，“龙凤呈祥”花雕坛曾用作皇帝大婚用酒容器。\n\n2007年6月，绍兴花雕制作工艺列入第二批浙江省非物质文化遗产名录。中国黄酒博物馆藏有巨型花雕酒坛，绍兴本地仍有花雕工艺厂与传承人从事创作。',1105,1,'2026-12-15 22:25:31','2026-12-15 22:25:31',0),(9,1,5,'乌篷船制作技艺','浙江省级非物质文化遗产','绍兴市','/uploads/heritage/heritage_wupeng.jpg',NULL,'绍兴特有的水上交通工具。杉木船身、竹篾乌篷，船夫脚躅桨、手划楫，是旧时水乡出行与看社戏的主要工具。列入浙江省级非遗名录。','乌篷船是绍兴特有的水上交通工具，因船篷以竹篾编成、涂刷桐油呈黑色而得名。船体狭长轻巧，两端尖翘，适合在纵横交错的水巷中穿行。\n\n制作以杉木为船身，竹篾编篷，经选料、放样、拼板、捻缝、上油、编篷、装配等工序完成。船身以桐油灰捻缝防水，篷分前后两段，可推拉开合，既遮雨又通风。\n\n船夫行船时以脚躅桨为动力、手划楫控方向，可坐可卧，是旧时水乡出行、载货、看社戏的主要工具。鲁迅笔下多次出现乌篷船，成为绍兴水乡最鲜明的文化符号之一。\n\n乌篷船与石桥、台门、河埠共同构成绍兴水乡的生活图景。绍兴东湖、安昌古镇、仓桥直街等地至今保留乌篷船游览，船老大身着蓝布衫、头戴乌毡帽，仍是水乡一景。\n\n乌篷船制作技艺列入浙江省非物质文化遗产名录，绍兴市本级有省级代表性传承人从事船体制作与技艺传习。',1690,1,'2026-12-15 22:25:31','2026-12-15 22:25:31',0);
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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='传承人';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inheritor`
--

LOCK TABLES `inheritor` WRITE;
/*!40000 ALTER TABLE `inheritor` DISABLE KEYS */;
INSERT INTO `inheritor` VALUES (1,'潘兴祥',1,'/uploads/inheritor/inheritor_1.jpg',1,'国家级代表性传承人','浙江绍兴','绍兴黄酒酿制技艺国家级代表性传承人，长期主持传统冬酿生产，精通酒药制作、开耙与坛陈管理。','潘兴祥，绍兴黄酒酿制技艺国家级代表性传承人，长期在绍兴黄酒生产企业从事传统工艺生产与技术管理。\n\n他熟悉从制酒药、制麦曲到落缸发酵、开耙、榨酒、煎酒、坛陈的全套工序，尤擅开耙时机的判断。开耙需依据缸内温度、发酵状态与当日气温决定，早则发酵不足、迟则酸败，全凭经验与手感。\n\n在技艺传承方面，他参与黄酒酿造工的技能培训与带徒工作，推动传统冬酿工艺在现代生产条件下保持原有风味。','2026-11-28 14:03:34','2026-12-15 22:29:43',0),(2,'郑关富',1,'/uploads/inheritor/inheritor_2.jpg',4,'国家级代表性传承人','浙江绍兴','绍兴平湖调国家级代表性传承人，工三弦自弹自唱，擅演《曾记梨花》《单刀赴会》等节诗。','郑关富，绍兴平湖调国家级代表性传承人，是当代绍兴平湖调最具代表性的演唱者之一。\n\n他工三弦自弹自唱，唱腔字正腔圆、一唱三叹，擅演《曾记梨花细雨天》《单刀赴会》等传统节诗，也参与《兰亭别序》《鉴湖春晓》等新编节目的演出。\n\n近年来他常与王玉英等艺人合作，在绍兴市文化馆、沈园、越韵雅集等场合开展专场演出与传习教学，致力于这一“曲艺中的阳春白雪”的活态传承。','2026-11-28 14:03:34','2026-12-15 22:29:43',0),(3,'王玉英',2,'/uploads/inheritor/inheritor_3.jpg',4,'国家级代表性传承人','浙江绍兴','绍兴平湖调国家级代表性传承人，1961年入绍兴曲艺训练班，说唱字正腔圆，代表作《曾记梨花》《白蛇传》。','王玉英，1945年生，浙江绍兴人，绍兴平湖调国家级代表性传承人。\n\n1961年考入绍兴曲艺训练班，师从胡绍祖、钱大可学习平湖调；1966年进入绍兴县曲艺团任主要演员；1981年调入绍兴县文化馆任曲艺干部。2004年起致力于绍兴平湖调的传承教育工作。\n\n她的说唱字正腔圆，一唱三叹，意境深远，代表作品有《曾记梨花》《白蛇传》等。近年多次参与平湖调专场展演与培训，培养青年演员。','2026-11-28 14:03:34','2026-12-15 22:29:43',0),(4,'徐复沛',1,'/uploads/inheritor/inheritor_4.jpg',8,'省级代表性传承人','浙江绍兴','绍兴花雕制作工艺省级代表性传承人，擅长沥粉堆塑与彩绘，作品多取材戏曲故事与吉祥纹样。','徐复沛，绍兴花雕制作工艺省级代表性传承人，长期从事花雕酒坛的设计与制作。\n\n他精通沥粉、油泥堆塑、彩绘三道核心工序，作品题材多取自戏曲故事与吉祥纹样，人物开脸、衣纹处理与敷彩层次是其长项。\n\n在传承方面，他参与花雕工艺的技能培训，带徒授艺，并推动花雕从婚嫁陪嫁用品转向文创产品与陈列艺术品。','2026-12-15 22:25:31','2026-12-15 22:29:43',0),(5,'蒋阿谦',1,'/uploads/inheritor/inheritor_5.jpg',9,'省级代表性传承人','浙江绍兴','乌篷船制作技艺省级代表性传承人，掌握选料、拼板、捻缝、编篷等全套船作工序。','蒋阿谦，乌篷船制作技艺省级代表性传承人，是绍兴仍坚持手工造船的老船匠之一。\n\n他掌握选料、放样、拼板、捻缝、上油、编篷、装配的全套工序。船身取杉木，轻而韧；捻缝以桐油灰填塞，防水耐久；船篷用竹篾编成后反复涂刷桐油，呈乌黑色，既遮雨又透气。\n\n随着木船被水泥船、钢质船取代，乌篷船制作需求大幅减少。他仍坚持带徒传艺，并为东湖、安昌等景区制作游览用船。','2026-12-15 22:25:31','2026-12-15 22:29:43',0),(6,'朱建芬',2,'/uploads/inheritor/inheritor_6.jpg',5,'市级代表性传承人','浙江绍兴','绍兴宣卷市级代表性传承人，师承叶传友，擅唱《三包龙图宝卷》《天缘宝卷》，组建钱清江墅宣卷班。','朱建芬，绍兴宣卷市级代表性传承人，师承已故省级代表性传承人叶传友。\n\n她自幼喜爱宣卷，擅唱《三包龙图宝卷》《天缘宝卷》《贤孝宝卷》《吉祥宝卷》《宝莲灯宝卷》等，宣唱声音洪亮、咬字清晰、声情并茂。“唱奏并咏”是其重要特色，她继承了绍兴宣卷“花口”技艺，并掌握多个濒临失传的宣卷调。\n\n她组建钱清江墅宣卷班，手抄整理宝卷五十余集一百余本，每年宣卷两百余场，活动范围覆盖绍兴、宁波、杭州等地。','2026-12-15 22:25:31','2026-12-15 22:29:43',0);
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统公告';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notice`
--

LOCK TABLES `notice` WRITE;
/*!40000 ALTER TABLE `notice` DISABLE KEYS */;
INSERT INTO `notice` VALUES (1,'绍兴非遗数字展示平台正式上线','绍兴非遗文化数字展示及资源管理平台今日正式上线。\n\n平台汇集非遗项目、代表性传承人、文化活动、非遗影像与文创商品五大板块，支持管理后台、Web 门户与微信小程序三端访问。公众可在线浏览项目详情、观看技艺影像、报名参与体验活动，并通过智能问答了解绍兴非遗的门类、技艺与传承现状。\n\n平台由网络传播学院数字媒体技术专业毕业设计项目组开发，数据来源于绍兴市文化广电旅游局、中国非物质文化遗产网等公开资料。',1,'2026-11-28 09:00:00','2026-11-28 14:03:34','2026-12-15 22:25:31',0),(2,'2026 绍兴非遗冬酿季活动公告','2026 年绍兴非遗冬酿季于 12 月启动，围绕绍兴黄酒酿制技艺开展系列体验活动。\n\n主要安排：12 月 20 日在中国黄酒博物馆举办冬酿体验营；12 月 28 日在柯岩鲁镇水上戏台演出社戏；2027 年 1 月 10 日在绍兴大剧院举办越剧折子戏专场。\n\n各项活动均需提前在平台报名，名额有限，报满即止。',1,'2026-12-01 10:30:00','2026-11-28 14:03:34','2026-12-15 22:25:31',0),(3,'“绍兴黄酒酿制技艺”专题影像上线','平台影像专区新增《绍兴黄酒冬酿：从浸米到封坛》，以纪录片镜头完整记录冬酿工序。\n\n影片时长近两分钟，涵盖浸米、蒸饭、摊凉、落曲、开耙、封坛等环节，可与“非遗项目—绍兴黄酒酿制技艺”详情页对照观看。',1,'2026-12-10 15:20:00','2026-12-02 15:54:34','2026-12-15 22:25:31',0);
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='文创商品';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,1,1,'绍兴手工冬酿陶坛黄酒 5L','/uploads/product/product_wine.jpg','[\"/uploads/product/product_wine.jpg\"]',599.00,699.00,60,23,'选用鉴湖水与传统麦曲冬酿，陶坛封存三年以上，酒体琥珀透亮、醇厚回甘，配手提礼箱。','原料：糯米、小麦、鉴湖水\n规格：5L 陶坛装\n酒精度：15.0%vol\n类型：半干型（加饭）\n陈贮：三年以上\n产地：浙江绍兴\n\n陶坛透气而不渗漏，酒液在坛中缓慢氧化老熟，香气层次较瓶装更为丰富。开坛后建议分装冷藏，两周内饮毕。',1,'2026-11-28 14:03:34','2026-12-15 22:25:31',0),(2,1,1,'兰亭序洒金宣纸折扇','/uploads/product/product_fan.jpg','[\"/uploads/product/product_fan.jpg\"]',68.00,88.00,200,156,'十寸竹骨折扇，扇面影印《兰亭集序》全文，洒金宣纸，附锦盒，可作陈设或纳凉。','扇骨：天然竹骨，十寸十八档\n扇面：洒金宣纸，双面印刷《兰亭集序》\n包装：锦盒装，附扇袋\n\n王羲之于永和九年（353年）三月三日与友人雅集兰亭，写下“天下第一行书”《兰亭集序》。扇面取冯承素摹本，行气连贯，可细观其笔势。',1,'2026-11-28 14:03:34','2026-12-15 22:25:31',0),(3,1,1,'绍兴花雕彩绘小坛摆件','/uploads/product/product_huadiao.jpg','[\"/uploads/product/product_huadiao.jpg\"]',128.00,158.00,80,41,'传统沥粉彩绘工艺制作的小型花雕坛，纹样取吉祥花鸟，可作茶席陈设与伴手礼。','工艺：沥粉勾线、油泥堆塑、彩绘描金\n尺寸：高约 18cm\n材质：陶坛\n纹样：吉祥花鸟（随机发花）\n\n花雕原为绍兴婚嫁“女儿酒”的酒坛装饰，旧时富家生女即酿数坛、请匠人彩绘，待出嫁时陪嫁。此款小坛沿用传统工序手工制作，坛口密封，可作摆件亦可贮酒。',1,'2026-11-28 14:03:34','2026-12-15 22:25:31',0),(4,1,2,'绍兴纯手工乌毡帽','/uploads/product/product_hat.jpg','[\"/uploads/product/product_hat.jpg\"]',89.00,108.00,150,68,'纯羊毛手工擀制，厚实挺括，防水保暖，是绍兴船老大与鲁迅笔下的经典形象。','材质：100% 羊毛\n工艺：手工擀毡、定型\n尺码：均码（可微调）\n颜色：乌黑\n\n乌毡帽是绍兴水乡男子的传统头饰，船老大摇橹时戴以遮阳挡雨，鲁迅笔下阿Q、孔乙己亦戴此帽。纯羊毛擀制，毡体紧密，冬季保暖、小雨不渗。',1,'2026-12-15 22:25:42','2026-12-15 22:25:42',0);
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_category`
--

LOCK TABLES `product_category` WRITE;
/*!40000 ALTER TABLE `product_category` DISABLE KEYS */;
INSERT INTO `product_category` VALUES (1,'非遗周边',0,1,'2026-11-28 12:48:24','2026-11-28 12:48:24',0);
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品评价';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_comment`
--

LOCK TABLES `product_comment` WRITE;
/*!40000 ALTER TABLE `product_comment` DISABLE KEYS */;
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

-- Dump completed on 2026-12-18 13:08:29

-- ============================================================
-- AI 智能问答模块建表脚本（在原 20 张表基础上新增）
-- 21. AI 对话会话  22. AI 对话消息
-- ============================================================

-- 21. AI 对话会话
CREATE TABLE ai_chat_session (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  user_id     BIGINT UNSIGNED NOT NULL COMMENT '用户id',
  title       VARCHAR(100) NOT NULL DEFAULT '新对话' COMMENT '会话标题',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  KEY idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI对话会话';

-- 22. AI 对话消息
CREATE TABLE ai_chat_message (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  session_id  BIGINT UNSIGNED NOT NULL COMMENT '会话id',
  user_id     BIGINT UNSIGNED NOT NULL COMMENT '用户id',
  role        VARCHAR(20) NOT NULL COMMENT '角色：user用户 assistant AI',
  content     TEXT NOT NULL COMMENT '消息内容',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted     TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (id),
  KEY idx_session (session_id),
  KEY idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI对话消息';

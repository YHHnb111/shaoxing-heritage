-- ============================================================
-- 系统初始种子数据
-- ============================================================

-- 管理员: 账号 admin / 密码 admin123
INSERT INTO admin (username, password, real_name, status)
SELECT 'admin', MD5('admin123'), '系统管理员', 1
WHERE NOT EXISTS (SELECT 1 FROM admin WHERE username = 'admin');

-- 普通用户: 账号 user / 密码 user123
INSERT INTO user (username, password, nickname, gender, status)
SELECT 'user', MD5('user123'), '测试用户', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM user WHERE username = 'user');

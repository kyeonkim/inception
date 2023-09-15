USE wordpress;
INSERT INTO wp_users (user_login, user_pass, user_nicename, user_email, user_registered, user_status) VALUES
('user1', MD5('password1'), 'user1', 'user1@example.com', NOW(), 0),
('user2', MD5('password2'), 'user2', 'user2@example.com', NOW(), 0);

-- 사용자 1을 "administrator"로 설정
INSERT INTO wp_usermeta (user_id, meta_key, meta_value) VALUES
(LAST_INSERT_ID(), 'wp_capabilities', 'a:1:{s:13:"administrator";s:1:"1";}'),
(LAST_INSERT_ID(), 'wp_user_level', '10');

-- 사용자 2를 "subscriber"로 설정
INSERT INTO wp_usermeta (user_id, meta_key, meta_value) VALUES
(LAST_INSERT_ID(), 'wp_capabilities', 'a:1:{s:10:"subscriber";b:1;}'),
(LAST_INSERT_ID(), 'wp_user_level', '0');

COMMIT;
-- CREATE DATABASE wordpress;
-- CREATE USER 'wp_user'@'localhost' IDENTIFIED BY 'secure_password';
-- GRANT ALL ON wordpress.* TO 'wp_user'@'localhost' ;
-- FLUSH PRIVILEGES;
-- EXIT;
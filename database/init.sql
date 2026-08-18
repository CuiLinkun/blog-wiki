CREATE DATABASE IF NOT EXISTS weblog DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE weblog;

CREATE TABLE IF NOT EXISTS t_user (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(64) NOT NULL,
  password VARCHAR(128) NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  is_deleted TINYINT(1) NOT NULL DEFAULT 0,
  UNIQUE KEY uk_user_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS t_user_role (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(64) NOT NULL,
  role VARCHAR(64) NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uk_user_role (username, role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS t_article (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(255) NOT NULL,
  cover VARCHAR(1024) DEFAULT NULL,
  summary VARCHAR(1024) DEFAULT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  is_deleted TINYINT(1) NOT NULL DEFAULT 0,
  read_num BIGINT NOT NULL DEFAULT 0,
  KEY idx_article_create_time (create_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS t_article_content (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  article_id BIGINT NOT NULL,
  content LONGTEXT NOT NULL,
  UNIQUE KEY uk_article_content_article_id (article_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS t_category (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(128) NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  is_deleted TINYINT(1) NOT NULL DEFAULT 0,
  UNIQUE KEY uk_category_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS t_tag (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(128) NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  is_deleted TINYINT(1) NOT NULL DEFAULT 0,
  UNIQUE KEY uk_tag_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS t_article_category_rel (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  article_id BIGINT NOT NULL,
  category_id BIGINT NOT NULL,
  KEY idx_article_category_article_id (article_id),
  KEY idx_article_category_category_id (category_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS t_article_tag_rel (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  article_id BIGINT NOT NULL,
  tag_id BIGINT NOT NULL,
  KEY idx_article_tag_article_id (article_id),
  KEY idx_article_tag_tag_id (tag_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS t_blog_settings (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  logo VARCHAR(1024) DEFAULT NULL,
  name VARCHAR(128) DEFAULT NULL,
  author VARCHAR(128) DEFAULT NULL,
  introduction VARCHAR(1024) DEFAULT NULL,
  avatar VARCHAR(1024) DEFAULT NULL,
  github_homepage VARCHAR(1024) DEFAULT NULL,
  csdn_homepage VARCHAR(1024) DEFAULT NULL,
  gitee_homepage VARCHAR(1024) DEFAULT NULL,
  zhihu_homepage VARCHAR(1024) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS t_statistics_article_pv (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  pv_date DATE NOT NULL,
  pv_count BIGINT NOT NULL DEFAULT 0,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uk_statistics_pv_date (pv_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO t_user (username, password, create_time, update_time, is_deleted)
VALUES ('admin', '$2a$10$rn8w35faLc62CxeCbSIs3OMhxkJFy.ONal20x0Iw1JudDHicDc2R.', NOW(), NOW(), 0)
ON DUPLICATE KEY UPDATE password = VALUES(password), is_deleted = 0, update_time = NOW();

INSERT INTO t_user_role (username, role, create_time)
VALUES ('admin', 'ROLE_ADMIN', NOW())
ON DUPLICATE KEY UPDATE role = VALUES(role);

INSERT INTO t_blog_settings (id, logo, name, author, introduction, avatar, github_homepage, csdn_homepage, gitee_homepage, zhihu_homepage)
VALUES (1, '', 'Blog Wiki', '崔林坤', '一个用于 Java 后端学习和面试讲解的前后端分离博客系统。', '', 'https://github.com/linkuncui', '', '', '')
ON DUPLICATE KEY UPDATE name = VALUES(name), author = VALUES(author), introduction = VALUES(introduction), github_homepage = VALUES(github_homepage);

INSERT INTO t_category (id, name, create_time, update_time, is_deleted)
VALUES (1, 'Java 后端', NOW(), NOW(), 0)
ON DUPLICATE KEY UPDATE name = VALUES(name), is_deleted = 0, update_time = NOW();

INSERT INTO t_tag (id, name, create_time, update_time, is_deleted)
VALUES (1, 'Spring Boot', NOW(), NOW(), 0),
       (2, 'MyBatis-Plus', NOW(), NOW(), 0)
ON DUPLICATE KEY UPDATE name = VALUES(name), is_deleted = 0, update_time = NOW();

INSERT INTO t_article (id, title, cover, summary, create_time, update_time, is_deleted, read_num)
VALUES (1, '本地验收文章', '', '这是一篇用于验证文章列表、详情、分类和标签流程的种子文章。', NOW(), NOW(), 0, 0)
ON DUPLICATE KEY UPDATE title = VALUES(title), summary = VALUES(summary), is_deleted = 0, update_time = NOW();

INSERT INTO t_article_content (article_id, content)
VALUES (1, '# 本地验收文章\n\n这篇文章用于验证 Markdown 详情渲染、阅读量统计、分类和标签查询。')
ON DUPLICATE KEY UPDATE content = VALUES(content);

INSERT INTO t_article_category_rel (article_id, category_id)
SELECT 1, 1
WHERE NOT EXISTS (SELECT 1 FROM t_article_category_rel WHERE article_id = 1 AND category_id = 1);

INSERT INTO t_article_tag_rel (article_id, tag_id)
SELECT 1, 1
WHERE NOT EXISTS (SELECT 1 FROM t_article_tag_rel WHERE article_id = 1 AND tag_id = 1);

INSERT INTO t_article_tag_rel (article_id, tag_id)
SELECT 1, 2
WHERE NOT EXISTS (SELECT 1 FROM t_article_tag_rel WHERE article_id = 1 AND tag_id = 2);

INSERT INTO t_statistics_article_pv (pv_date, pv_count, create_time, update_time)
VALUES (CURDATE(), 0, NOW(), NOW())
ON DUPLICATE KEY UPDATE pv_count = pv_count;

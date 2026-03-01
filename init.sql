-- chat_db 데이터베이스 생성 및 선택
CREATE DATABASE IF NOT EXISTS chat_db CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE chat_db;

-- 마커 테이블
CREATE TABLE IF NOT EXISTS `markers` (
  `id` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `created_by` varchar(255) NOT NULL,
  `context` text NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `max_number` int NOT NULL,
  `type` varchar(255) NOT NULL,
  `image` char(80) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 메시지 테이블
CREATE TABLE IF NOT EXISTS `messages` (
  `id` char(40) NOT NULL,
  `username` char(20) NOT NULL,
  `text` varchar(200) NOT NULL,
  `roomId` char(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 유저 로그인 테이블
CREATE TABLE IF NOT EXISTS `user_login` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(30) NOT NULL,
  `is_admin` BOOLEAN DEFAULT FALSE,
  `status` tinyint NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 초기 관리자 계정 생성 (아이디: admin, 비밀번호: admin1234)
INSERT IGNORE INTO user_login (username, password, is_admin) VALUES ('admin', 'admin1234', TRUE);

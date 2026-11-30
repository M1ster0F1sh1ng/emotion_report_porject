/*
 Navicat Premium Dump SQL

 Source Server         : docker_emotion_project
 Source Server Type    : MySQL
 Source Server Version : 80046 (8.0.46)
 Source Host           : 127.0.0.1:3307
 Source Schema         : emotion_report_project

 Target Server Type    : MySQL
 Target Server Version : 80046 (8.0.46)
 File Encoding         : 65001

 Date: 30/11/2026 14:09:01
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for EMOTION_EVENT
-- ----------------------------
DROP TABLE IF EXISTS `EMOTION_EVENT`;
CREATE TABLE `EMOTION_EVENT`  (
  `emotion_event_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '索引id唯一值',
  `user_id` bigint UNSIGNED NOT NULL COMMENT '用户id,index',
  `value` decimal(5, 2) NOT NULL DEFAULT 0.00 COMMENT '情绪评分,-100.0~100.0',
  `comment` varchar(4095) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '事件描述或者评价',
  `create_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `type` int UNSIGNED NULL DEFAULT NULL COMMENT '事件标签',
  `tags_01` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '可复用标签,闲置',
  PRIMARY KEY (`emotion_event_id`, `user_id`) USING BTREE,
  INDEX `emotion_event_id`(`emotion_event_id` ASC) USING BTREE,
  INDEX `id_from`(`user_id` ASC) USING BTREE,
  INDEX `type_from`(`type` ASC) USING BTREE,
  CONSTRAINT `id_from` FOREIGN KEY (`user_id`) REFERENCES `USER` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `type_from` FOREIGN KEY (`type`) REFERENCES `EVENT_TAG_TABLE` (`type`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of EMOTION_EVENT
-- ----------------------------

-- ----------------------------
-- Table structure for EVENT_TAG_TABLE
-- ----------------------------
DROP TABLE IF EXISTS `EVENT_TAG_TABLE`;
CREATE TABLE `EVENT_TAG_TABLE`  (
  `type` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `type_name` varchar(127) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`type`, `type_name`) USING BTREE,
  INDEX `type`(`type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of EVENT_TAG_TABLE
-- ----------------------------

-- ----------------------------
-- Table structure for USER
-- ----------------------------
DROP TABLE IF EXISTS `USER`;
CREATE TABLE `USER`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户id索引',
  `user_name` varchar(31) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `psw` varchar(127) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of USER
-- ----------------------------
INSERT INTO `USER` VALUES (1, 'r00way', '$2b$argon2id$v=19$m=65536,t=3,p=4$AIdLFcteYSBN8JLXgB3V5w$mnD9YUWzlK6jFkSe7bQPU/NcYPWNkvi0UAjpHjHMMlY');

SET FOREIGN_KEY_CHECKS = 1;

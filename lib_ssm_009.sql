/*
 Navicat Premium Data Transfer

 Source Server         : myconnect
 Source Server Type    : MySQL
 Source Server Version : 80040 (8.0.40)
 Source Host           : localhost:3306
 Source Schema         : lib_ssm_009

 Target Server Type    : MySQL
 Target Server Version : 80040 (8.0.40)
 File Encoding         : 65001

 Date: 07/01/2026 20:05:35
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for book
-- ----------------------------
DROP TABLE IF EXISTS `book`;
CREATE TABLE `book`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '图书ID',
  `book_no` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '图书编号',
  `book_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '图书名称',
  `author` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '作者',
  `isbn` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'ISBN编号',
  `price` decimal(10, 2) NOT NULL COMMENT '价格',
  `stock` int NOT NULL DEFAULT 0 COMMENT '库存数量',
  `category` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '分类',
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '图书描述',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `book_no`(`book_no` ASC) USING BTREE,
  UNIQUE INDEX `isbn`(`isbn` ASC) USING BTREE,
  INDEX `idx_book_no`(`book_no` ASC) USING BTREE,
  INDEX `idx_isbn`(`isbn` ASC) USING BTREE,
  INDEX `idx_category`(`category` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '图书信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of book
-- ----------------------------
INSERT INTO `book` VALUES (1, 'BK001', 'Java核心技术', 'Cay S. Horstmann', '978-7-111-57794-8', 128.00, 15, '技术', 'Java编程经典教材', '2026-01-07 15:57:06', '2026-01-07 15:57:06');
INSERT INTO `book` VALUES (2, 'BK002', 'Spring实战', 'Craig Walls', '978-7-115-42812-3', 89.00, 8, '技术', 'Spring框架实战指南', '2026-01-07 15:57:06', '2026-01-07 15:57:06');
INSERT INTO `book` VALUES (3, 'BK003', '代码大全', 'Steve McConnell', '978-7-115-34575-6', 139.00, 5, '技术', '软件开发最佳实践', '2026-01-07 15:57:06', '2026-01-07 15:57:06');
INSERT INTO `book` VALUES (4, 'BK004', '红楼梦', '曹雪芹', '978-7-020-00211-8', 59.80, 20, '文学', '中国古典文学名著', '2026-01-07 15:57:06', '2026-01-07 15:57:06');
INSERT INTO `book` VALUES (5, 'BK005', '三体', '刘慈欣', '978-7-5366-9294-3', 89.00, 25, '小说', '科幻小说三部曲', '2026-01-07 15:57:06', '2026-01-07 15:57:06');
INSERT INTO `book` VALUES (6, 'BK006', '人类简史', '尤瓦尔·赫拉利', '978-7-5086-4279-8', 68.00, 12, '历史', '从石器时代到21世纪的人类历史', '2026-01-07 15:57:06', '2026-01-07 15:57:06');
INSERT INTO `book` VALUES (7, 'BK007', '时间简史', '史蒂芬·霍金', '978-7-5357-9344-5', 45.00, 18, '科学', '关于宇宙的科普经典', '2026-01-07 15:57:06', '2026-01-07 15:57:06');
INSERT INTO `book` VALUES (8, 'BK008', '设计模式', 'Erich Gamma', '978-7-111-07575-8', 79.00, 10, '技术', '可复用面向对象软件的基础', '2026-01-07 15:57:06', '2026-01-07 15:57:06');

SET FOREIGN_KEY_CHECKS = 1;

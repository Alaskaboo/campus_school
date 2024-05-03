/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80035 (8.0.35)
 Source Host           : localhost:3306
 Source Schema         : campus

 Target Server Type    : MySQL
 Target Server Version : 80035 (8.0.35)
 File Encoding         : 65001

 Date: 03/05/2024 11:45:14
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for account_map_openid
-- ----------------------------
DROP TABLE IF EXISTS `account_map_openid`;
CREATE TABLE `account_map_openid`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `account` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `openid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of account_map_openid
-- ----------------------------
INSERT INTO `account_map_openid` VALUES (1, '2020211891', 'oyQkF6UXm4PtTrLzDEPKPGq3KaO0');
INSERT INTO `account_map_openid` VALUES (2, '2020211896', 'oyQkF6SV0BiFsvD8zzEN5obwXX6Y');
INSERT INTO `account_map_openid` VALUES (3, '2020211932', 'oyQkF6TNvEoWG1tYGxSk5IxkNmIQ');
INSERT INTO `account_map_openid` VALUES (4, '2020211898', 'oyQkF6SKozK0ZE48Fzh_J_WX2uzU');
INSERT INTO `account_map_openid` VALUES (5, '2020212036', 'oyQkF6UXm4PtTrLzDEPKPGq3KaO01');
INSERT INTO `account_map_openid` VALUES (6, '2020213581', 'oyQkF6ZjNnwfccDfrnTVk1q9Gwwk');

-- ----------------------------
-- Table structure for building
-- ----------------------------
DROP TABLE IF EXISTS `building`;
CREATE TABLE `building`  (
  `building_no` int NOT NULL AUTO_INCREMENT COMMENT '宿舍号',
  `building_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '宿舍名字',
  `building_admin` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '宿管职工号',
  PRIMARY KEY (`building_no`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of building
-- ----------------------------
INSERT INTO `building` VALUES (1, '廊桥书院一号楼', '021101');
INSERT INTO `building` VALUES (2, '廊桥书院二号楼', '021102');
INSERT INTO `building` VALUES (3, '花果书院一号楼', '021103');
INSERT INTO `building` VALUES (4, '花果书院二号楼', '021104');
INSERT INTO `building` VALUES (5, '花果书院三号楼', '021105');
INSERT INTO `building` VALUES (6, '花果书院四号楼', '021106');

-- ----------------------------
-- Table structure for course
-- ----------------------------
DROP TABLE IF EXISTS `course`;
CREATE TABLE `course`  (
  `school_year` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `学期` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `account` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `elective` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `weekend` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `day` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `f7` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `site` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `employee_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `teacher_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `course_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `course_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `course_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of course
-- ----------------------------
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '5,6,7,8,9,10,11,12,13,14,15,16', '5', '1,2', 'S3402A', '0170217', '秦瑶', '020306', 'UML系统分析与设计', '星期五第1-2节{5-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '5,6,7,8,9,10,11,12,13,14,15,16', '2', '3,4', 'S3402A', '0170217', '秦瑶', '020306', 'UML系统分析与设计', '星期二第3-4节{5-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '5,6,7,8,9,10,11,12,13,14,15,16', '4', '11,12', 'T717', '0170078', '赵凤龙', '020306', 'UML系统分析与设计', '星期四第11-12节{5-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '5,6,7,8,9,10,11,12,13,14,15,16', '1', '7,8', 'S3304', '0170054', '陈艺', '020244', '软件质量保证与测试', '星期一第7-8节{5-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '2,3,4,5,6,7,8,9,10,11,12,13', '1', '5,6', 'T717', '0170218', '肖顺莉', '020230', '软件工程与软件设计模式', '星期一第5-6节{2-13周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '2,4,5,6,7,8,9,10,11,12,13', '2', '5,6', 'T710', '0170011', '伍育红', '020230', '软件工程与软件设计模式', '星期二第5-6节{2-4周(双),5-13周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '2,3,4,5,6,7,8,9,10,11,12,13', '2', '9,10', 'T604', '0300022', '栗强强', '020230', '软件工程与软件设计模式', '星期二第9-10节{2-13周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '5,6,7,8,9,10,11,12,13,14,15,16', '3', '1,2', 'T613', '0170210', '赵星月', '020244', '软件质量保证与测试', '星期三第1-2节{5-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '5,6,7,8,9,10,11,12,13,14,15,16', '4', '5,6', 'S3302A', '0170210', '赵星月', '020244', '软件质量保证与测试', '星期四第5-6节{5-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '3,4,5,6,7,8', '2', '7,8', 'T604', '0170103', '刘霞', '020301', '计算机组织与结构', '星期二第7-8节{3-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '3,4,5,6,7,8', '1', '3,4', 'T708', '0170076', '赵显敏', '020301', '计算机组织与结构', '星期一第3-4节{3-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '3,4,5,6,7,8', '2', '5,6', 'T612', '0170076', '赵显敏', '020301', '计算机组织与结构', '星期二第5-6节{3-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '5,6,7,8,9,10,11,12,13,14,15,16', '4', '3,4', 'T606', '0170154', '陈雯', '020247', '软件系统架构', '星期四第3-4节{5-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '5,6,7,8,9,10,11,12,13,14,15,16', '3', '1,2', 'T616', '0170154', '陈雯', '020247', '软件系统架构', '星期三第1-2节{5-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '5,6,7,8,9,10,11,12,13,14,15,16', '4', '9,10', 'T610', '0170154', '陈雯', '020247', '软件系统架构', '星期四第9-10节{5-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '2', '9,10', '1410', '0400097', '谢培莲', '470040', '生活中的经济学', '星期二第9-10节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '2', '9,10', '1410', '0400097', '谢培莲', '470040', '生活中的经济学', '星期二第9-10节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020213581', '0', '7,8,9,10,11,12,13,14', '2', '7,8', '天空110', '0130222', '李梦春', '610031', '大学生心理健康教育（2）', '星期二第7-8节{7-14周}');
INSERT INTO `course` VALUES ('2022', '12', '2020213581', '0', '4,5,6,7', '4', '9,10', '天空203', '0270078', '唐斌', '410028', '形势与政策（6）', '星期四第9-10节{4-7周}');
INSERT INTO `course` VALUES ('2022', '12', '2020213581', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '4', '1,2', '1405', '0400098', '王淼', '470008', '信息技术与社会', '星期四第1-2节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '1,2,3,4,5,6,7,8', '4', '1,2', '4404', '0170241', '舒玉红', '020245', '知识产权保护', '星期四第1-2节{1-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020213581', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '4', '7,8', '5405', '0190197', '雷瑞', '030151', '投资学', '星期四第7-8节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '1,2,3,4,5,6,7,8', '1', '1,2', '4301', '0170210', '赵星月', '020244', '软件质量保证与测试', '星期一第1-2节{1-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '1,2,3,4,5,6,7,8', '1', '1,2', '4301', '0170210', '赵星月', '020244', '软件质量保证与测试', '星期一第1-2节{1-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '3', '3,4', '4301', '0170103', '刘霞', '020301', '计算机组织与结构', '星期三第3-4节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '2', '1,2', '7402', '0400105', '何清芸', '470040', '生活中的经济学', '星期二第1-2节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '1,2,3,4,5,6,7,8', '5', '3,4', '4204', '0170241', '舒玉红', '020245', '知识产权保护', '星期五第3-4节{1-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '1,2,3,4,5,6,7,8', '5', '3,4', '4204', '0170241', '舒玉红', '020245', '知识产权保护', '星期五第3-4节{1-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020213581', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '4', '3,4', '5405', '0190174', '林芳华', '030169', '商务谈判与商务礼仪', '星期四第3-4节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '1,2,3,4', '4', '1,2', '4305', '0170217', '秦瑶', '020306', 'UML系统分析与设计', '星期四第1-2节{1-4周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '1,2,3,4', '4', '1,2', '4305', '0170217', '秦瑶', '020306', 'UML系统分析与设计', '星期四第1-2节{1-4周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '3', '3,4', '4202', '0170076', '赵显敏', '020301', '计算机组织与结构', '星期三第3-4节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '3', '3,4', '4202', '0170076', '赵显敏', '020301', '计算机组织与结构', '星期三第3-4节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '8,9,10,11,12,13,14,15', '4', '7,8', '天空203', '0170254', '郝俊俊', '610031', '大学生心理健康教育（2）', '星期四第7-8节{8-15周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '8,9,10,11,12,13,14,15', '4', '7,8', '天空203', '0170254', '郝俊俊', '610031', '大学生心理健康教育（2）', '星期四第7-8节{8-15周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '1,2,3,4', '4', '3,4', '1303', '0170252', '杨旭', '020306', 'UML系统分析与设计', '星期四第3-4节{1-4周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '5', '2', '11,12', '1203', '0190175', '贺静', '030156', '“互联网+”时代的企业战略管理', '星期二第7-8节{1-2周,4-16周};星期二第11-12节{5周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '5', '2', '11,12', '1203', '0190175', '贺静', '030156', '“互联网+”时代的企业战略管理', '星期二第7-8节{1-2周,4-16周};星期二第11-12节{5周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '1,2,4,5,6,7,8,9,10,11,12,13,14,15,16', '2', '7,8', '1210', '0190175', '贺静', '030156', '“互联网+”时代的企业战略管理', '星期二第7-8节{1-2周,4-16周};星期二第11-12节{5周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '1,2,4,5,6,7,8,9,10,11,12,13,14,15,16', '2', '7,8', '1210', '0190175', '贺静', '030156', '“互联网+”时代的企业战略管理', '星期二第7-8节{1-2周,4-16周};星期二第11-12节{5周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '4', '3,4', '5402', '0170218', '肖顺莉', '020230', '软件工程与软件设计模式', '星期四第3-4节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '1,2,4,5,6,7,8,9,10,11,12,13,14,15,16', '1', '5,6', '1402', '0170011', '伍育红', '020230', '软件工程与软件设计模式', '星期一第5-6节{1-2周,4-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '1,2,3,4,5,6,7,8', '1', '3,4', '7303', '0170219', '陈旭', '020247', '软件系统架构', '星期一第3-4节{1-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '1', '1,2,3,4,5,6,7,8', '4', '9,10,11,12', '天空206', '0490051', '段涵荠', '680003', '科幻小说', '星期四第9-12节{1-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020213581', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '3', '1,2', '5501', '0190214', '邹春锫', '030120', '人力资源管理', '星期三第1-2节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '4', '7,8', '1210', '0190175', '贺静', '030156', '“互联网+”时代的企业战略管理', '星期四第7-8节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020213581', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '1', '1,2', '5503', '0190016', '张丹丹', '030064', '财务报表分析', '星期一第1-2节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '1,2,3,4,5,6,7,8', '2', '1,2', '4304', '0170154', '陈雯', '020247', '软件系统架构', '星期二第1-2节{1-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '1,2,3,4,5,6,7,8', '2', '1,2', '4304', '0170154', '陈雯', '020247', '软件系统架构', '星期二第1-2节{1-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020213581', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '2', '3,4', '5303', '0190007', '任涛', '030065', '税法', '星期二第3-4节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '1,2,3,4,5,6,7,8', '2', '3,4', '1409', '0170054', '陈艺', '020244', '软件质量保证与测试', '星期二第3-4节{1-8周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '8,9,10,11,12,13,14,15', '5', '1,2', '1206', '0130218', '欧玲灵', '610031', '大学生心理健康教育（2）', '星期五第1-2节{8-15周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '4', '5,6', '1303', '0300022', '栗强强', '020230', '软件工程与软件设计模式', '星期四第5-6节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020213581', '1', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '2', '1,2', '7210', '0190010', '李海燕', '030153', '互联网金融', '星期二第1-2节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '1', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '1', '11,12', '7307', '0190097', '程佳妮', '030161', '网络广告学', '星期一第11-12节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211891', '0', '4,5,6,7', '4', '7,8', '7211', '0270086', '王佳丽', '410028', '形势与政策（6）', '星期四第7-8节{4-7周}');
INSERT INTO `course` VALUES ('2022', '12', '2020211932', '0', '4,5,6,7', '4', '7,8', '7211', '0270086', '王佳丽', '410028', '形势与政策（6）', '星期四第7-8节{4-7周}');
INSERT INTO `course` VALUES ('2022', '12', '2020213581', '0', '5,6', '7', '5,6,7,8,9,10,11,12', 'S3402A', '0190197', '雷瑞', '030092', '投资模拟实习', '星期日第5-12节{5-6周}');
INSERT INTO `course` VALUES ('2022', '12', '2020213581', '0', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16', '5', '1,2', '5403', '0190102', '蒋明迪', '030027', '战略管理', '星期五第1-2节{1-16周}');
INSERT INTO `course` VALUES ('2022', '12', '2020212037', '0', '4,5,6,7', '5', '1,2', '7213', '0270083', '周敏', '410028', '形势与政策（6）', '星期五第1-2节{4-7周}');

-- ----------------------------
-- Table structure for course_schedule
-- ----------------------------
DROP TABLE IF EXISTS `course_schedule`;
CREATE TABLE `course_schedule`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `class_id` int NOT NULL COMMENT '班级ID',
  `course_id` int NOT NULL COMMENT '课程ID',
  `teacher_account` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任课老师职工号',
  `day` int NOT NULL COMMENT '一周的第几天',
  `attend` int NOT NULL COMMENT '第几节课，以大课为单位',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of course_schedule
-- ----------------------------
INSERT INTO `course_schedule` VALUES (1, 1, 1, '2132009', 0, 1);

-- ----------------------------
-- Table structure for dormitory
-- ----------------------------
DROP TABLE IF EXISTS `dormitory`;
CREATE TABLE `dormitory`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `account` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `building_no` int NOT NULL,
  `floor` int NOT NULL,
  `doorplate` int NOT NULL,
  `bed_no` int NOT NULL,
  PRIMARY KEY (`id`, `account`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of dormitory
-- ----------------------------
INSERT INTO `dormitory` VALUES (4, '2020211844', 1, 4, 35, 1);
INSERT INTO `dormitory` VALUES (6, '2020211891', 1, 4, 35, 2);
INSERT INTO `dormitory` VALUES (7, '2020211932', 1, 4, 35, 3);
INSERT INTO `dormitory` VALUES (8, '2020211893', 1, 4, 35, 4);
INSERT INTO `dormitory` VALUES (9, '2020211894', 1, 4, 35, 5);
INSERT INTO `dormitory` VALUES (10, '2020211895', 1, 4, 35, 6);
INSERT INTO `dormitory` VALUES (11, '2020211896', 2, 4, 36, 1);
INSERT INTO `dormitory` VALUES (12, '2020211897', 2, 4, 36, 2);
INSERT INTO `dormitory` VALUES (13, '2020211899', 2, 4, 36, 3);
INSERT INTO `dormitory` VALUES (14, '2020211888', 2, 4, 36, 4);
INSERT INTO `dormitory` VALUES (16, '2020211831', 2, 4, 36, 5);
INSERT INTO `dormitory` VALUES (17, '2020211832', 3, 4, 36, 6);
INSERT INTO `dormitory` VALUES (18, '2020211830', 3, 4, 37, 1);
INSERT INTO `dormitory` VALUES (19, '2020211833', 3, 4, 37, 2);
INSERT INTO `dormitory` VALUES (20, '2020211834', 3, 4, 37, 3);
INSERT INTO `dormitory` VALUES (21, '2020211835', 3, 4, 37, 4);
INSERT INTO `dormitory` VALUES (22, '2020211836', 4, 4, 37, 5);
INSERT INTO `dormitory` VALUES (23, '2020211837', 4, 4, 37, 6);
INSERT INTO `dormitory` VALUES (24, '2020211838', 4, 4, 38, 1);
INSERT INTO `dormitory` VALUES (25, '2020211839', 4, 4, 38, 2);
INSERT INTO `dormitory` VALUES (26, '2020211840', 5, 4, 38, 3);
INSERT INTO `dormitory` VALUES (27, '2020211841', 5, 4, 38, 4);
INSERT INTO `dormitory` VALUES (28, '2020211842', 5, 4, 38, 5);
INSERT INTO `dormitory` VALUES (29, '2020211898', 5, 4, 38, 6);

-- ----------------------------
-- Table structure for library_seat
-- ----------------------------
DROP TABLE IF EXISTS `library_seat`;
CREATE TABLE `library_seat`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `floor` int NULL DEFAULT NULL COMMENT '座位楼层号',
  `lib_rows` int NULL DEFAULT NULL COMMENT '座位列号',
  `lib_cols` int NULL DEFAULT NULL COMMENT '座位行号',
  `end_time` datetime(1) NULL DEFAULT NULL COMMENT '1为正在使用中，0为未使用',
  `account` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '如果正在使用，正在使用的用户id',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a`(`floor` ASC, `lib_rows` ASC, `lib_cols` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of library_seat
-- ----------------------------
INSERT INTO `library_seat` VALUES (1, 12, 1, 1, NULL, NULL);

-- ----------------------------
-- Table structure for library_usage
-- ----------------------------
DROP TABLE IF EXISTS `library_usage`;
CREATE TABLE `library_usage`  (
  `account` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '使用者id',
  `floor` int NULL DEFAULT NULL,
  `lib_rows` int NULL DEFAULT NULL,
  `lib_cols` int NULL DEFAULT NULL,
  `begin_usage` date NULL DEFAULT NULL,
  `end_usage` date NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of library_usage
-- ----------------------------

-- ----------------------------
-- Table structure for note_for_leave
-- ----------------------------
DROP TABLE IF EXISTS `note_for_leave`;
CREATE TABLE `note_for_leave`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `class_id` int NOT NULL COMMENT '班级id',
  `account` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '请假学生account',
  `week` int NOT NULL COMMENT '请假周次',
  `day` int NOT NULL COMMENT '请假天次',
  `attend` int NOT NULL COMMENT '第几节课',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of note_for_leave
-- ----------------------------
INSERT INTO `note_for_leave` VALUES (1, 309, '2020212037', 4, 4, 1, '请假');
INSERT INTO `note_for_leave` VALUES (2, 309, '2020212038', 4, 4, 1, '请假');
INSERT INTO `note_for_leave` VALUES (3, 309, '2020211844', 4, 4, 1, '迟到');
INSERT INTO `note_for_leave` VALUES (4, 309, '2020211892', 4, 4, 1, '请假');
INSERT INTO `note_for_leave` VALUES (5, 309, '2020211896', 4, 4, 1, '旷课');
INSERT INTO `note_for_leave` VALUES (7, 309, '2020211888', 4, 4, 1, '请假');

-- ----------------------------
-- Table structure for schedule
-- ----------------------------
DROP TABLE IF EXISTS `schedule`;
CREATE TABLE `schedule`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `account` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `tips` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `begin_time` datetime NULL DEFAULT NULL,
  `end_time` datetime NULL DEFAULT NULL,
  `is_over` int NULL DEFAULT 0 COMMENT '是否完成（默认是0，删除是1）',
  `del_flag` int NULL DEFAULT 0 COMMENT '是否删除（默认是0，删除是1）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 110 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of schedule
-- ----------------------------
INSERT INTO `schedule` VALUES (1, '2228472062', '修改接口测试', '解放了', '2023-04-13 12:00:00', '2023-04-13 15:00:00', 0, 0);
INSERT INTO `schedule` VALUES (2, '2228472062', '接口测试', NULL, '2023-03-01 15:00:00', '2023-02-01 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (3, '2228472062', NULL, NULL, '2023-04-01 15:00:00', '2023-04-01 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (5, '2228472062', 'thing', '测试', '2023-04-01 15:00:00', '2023-04-02 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (6, '2228472062', 'thing', '测试', '2023-04-02 15:00:00', '2023-04-02 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (7, '2020211891', 'thing', '测试', '2023-04-02 15:00:00', '2023-04-02 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (10, '2020211891', '4.11测试12', '测试数据12', '2023-04-11 16:00:00', '2023-04-11 21:00:00', 1, 0);
INSERT INTO `schedule` VALUES (11, '2020211891', '4.11测试', '测试数据', '2023-04-11 16:00:00', '2023-04-11 17:00:00', 1, 0);
INSERT INTO `schedule` VALUES (12, '2020211891', '4.18测试', '测试数据', '2023-04-18 16:00:00', '2023-04-18 17:00:00', 0, 1);
INSERT INTO `schedule` VALUES (14, '2020211891', '4.18测试', '测试数据', '2023-04-18 15:00:00', '2023-04-18 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (15, '2020211891', '4.9测试', '测试数据', '2023-04-09 15:00:00', '2023-04-09 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (16, '2020211891', '4.9测试', '测试数据', '2023-04-09 15:00:00', '2023-04-09 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (17, '2020211891', '4.9测试', '测试数据', '2023-04-09 15:00:00', '2023-04-09 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (18, '2020211932', '4.9测试', '测试数据', '2023-04-09 15:00:00', '2023-04-09 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (19, '2020211932', '4.9测试', '测试数据', '2023-04-09 15:00:00', '2023-04-09 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (20, '2020211932', '4.10测试', '测试数据', '2023-04-10 12:00:00', '2023-04-10 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (21, '2020211932', '4.10测试', '测试数据', '2023-04-10 14:00:00', '2023-04-10 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (22, '2020211932', '4.10测试', '测试数据', '2023-04-10 14:00:00', '2023-04-10 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (23, '2020211932', '4.19测试', '测试数据', '2023-04-19 14:00:00', '2023-04-19 17:00:00', 0, 1);
INSERT INTO `schedule` VALUES (24, '2020211932', '4.19测试', '测试数据', '2023-04-19 14:00:00', '2023-04-19 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (25, '2020211932', '4.19测试', '测试数据', '2023-04-19 16:00:00', '2023-04-19 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (26, '2020211932', '4.19测试', '测试数据sss', '2023-04-19 16:00:00', '2023-04-19 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (27, '2228472062', '接口完成', '解放了', '2023-04-01 15:00:00', '2023-04-01 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (28, '2228472062', '接口完成', '解放了', '2023-04-01 15:00:00', NULL, 0, 0);
INSERT INTO `schedule` VALUES (29, '2228472062', '接口完成', '解放了', '2023-04-01 15:00:00', '2023-04-01 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (30, '2228472062', '接口完成', '解放了', '2023-04-01 15:00:00', NULL, 0, 0);
INSERT INTO `schedule` VALUES (32, '2020211891', '12', '32323', '2023-04-10 19:33:00', '2023-04-10 21:00:00', 0, 0);
INSERT INTO `schedule` VALUES (33, '2020211891', '32132131', '1212', '2023-04-10 19:35:00', '2023-04-10 21:00:00', 0, 0);
INSERT INTO `schedule` VALUES (39, '2020211891', 'nihao', '23', '2023-04-22 19:58:00', '2023-04-22 21:00:00', 0, 0);
INSERT INTO `schedule` VALUES (40, '2020211891', 'nihao', '12323232', '2023-04-28 21:48:00', '2023-04-29 02:48:00', 1, 0);
INSERT INTO `schedule` VALUES (41, '2020211891', 'ceshi', 'ceshi', '2023-04-21 20:07:00', '2023-04-21 21:22:00', 0, 1);
INSERT INTO `schedule` VALUES (42, '2020211891', 'ceshi', '12', '2023-04-21 20:08:00', '2023-04-21 21:00:00', 1, 0);
INSERT INTO `schedule` VALUES (43, '2020211891', 'ceshi', '1111', '2023-04-21 20:10:00', '2023-04-21 21:00:00', 0, 0);
INSERT INTO `schedule` VALUES (51, '2020211891', 'ceshi', '23232', '2023-04-24 20:43:00', '2023-04-24 22:00:00', 0, 0);
INSERT INTO `schedule` VALUES (52, '2020211891', 'ceshi', 'ceshi', '2023-04-17 20:49:00', '2023-04-17 21:00:00', 0, 0);
INSERT INTO `schedule` VALUES (53, '2020211891', 'ces', '2323', '2023-04-26 20:49:00', '2023-04-26 23:00:00', 1, 0);
INSERT INTO `schedule` VALUES (55, '2020211891', 'nihai', 'ceshi', '2023-04-28 20:52:00', '2023-04-28 23:00:00', 0, 1);
INSERT INTO `schedule` VALUES (56, '2020211891', 'nihao121212212', 'ceshi121', '2023-04-27 20:54:00', '2023-07-24 10:55:00', 0, 0);
INSERT INTO `schedule` VALUES (57, '2020211891', 'nihao', 'ceshi', '2023-05-01 20:58:00', '2023-05-01 23:00:00', 0, 0);
INSERT INTO `schedule` VALUES (58, '2020211891', 'nihao', 'w', '2023-05-01 21:08:00', '2023-05-01 23:00:00', 0, 0);
INSERT INTO `schedule` VALUES (59, '2020211891', 'ceshi', 'ceshi', '2023-05-01 21:11:00', '2023-05-01 23:00:00', 0, 0);
INSERT INTO `schedule` VALUES (73, '2228472061', '接口完成', '解放了', '2023-04-02 15:00:00', '2023-04-03 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (74, '', 'ces', '222', '2023-04-12 22:22:00', '2023-04-12 23:00:00', 0, 0);
INSERT INTO `schedule` VALUES (75, '2020211891', 'tit', '23232', '2023-04-12 22:23:00', '2023-04-12 23:00:00', 1, 0);
INSERT INTO `schedule` VALUES (76, '2020211891', 'ceshi', '21111111', '2023-04-13 10:23:00', '2023-04-13 12:32:00', 1, 1);
INSERT INTO `schedule` VALUES (77, '2020211891', 'ceshi12', 'ceshi', '2023-04-13 11:35:00', '2023-04-13 15:25:00', 0, 0);
INSERT INTO `schedule` VALUES (78, '2020211891', 'ceshi', 'is', '2023-04-11 11:50:00', '2023-04-11 23:00:00', 0, 1);
INSERT INTO `schedule` VALUES (79, '2020211891', '测试', '', '2023-04-13 13:56:00', '2023-04-13 14:00:00', 0, 0);
INSERT INTO `schedule` VALUES (80, '2020211891', 'ceshi', '123', '2023-04-13 14:42:00', '2023-04-13 12:00:00', 0, 0);
INSERT INTO `schedule` VALUES (81, '2020211932', '测试', '', '2023-04-13 15:22:00', '2023-04-13 15:30:00', 0, 0);
INSERT INTO `schedule` VALUES (82, '2020211932', '测试2', '111', '2023-04-13 15:24:00', '2023-04-13 16:00:00', 0, 1);
INSERT INTO `schedule` VALUES (83, '2020211932', '测试22', '11', '2023-04-13 15:33:00', '2023-04-13 16:00:00', 0, 0);
INSERT INTO `schedule` VALUES (84, '2132009', 'ceshi', 'cehis', '2023-04-11 20:33:00', '2023-04-11 23:00:00', 0, 0);
INSERT INTO `schedule` VALUES (85, '2132009', 'nihao', 'cehi', '2023-04-21 20:34:00', '2023-04-21 21:00:00', 0, 0);
INSERT INTO `schedule` VALUES (86, '2132009', 'ces', '23', '2023-04-29 20:34:00', '2023-04-29 23:00:00', 0, 0);
INSERT INTO `schedule` VALUES (87, '2132009', 'ceshi', '23', '2023-04-13 20:34:00', '2023-04-13 23:00:00', 0, 0);
INSERT INTO `schedule` VALUES (88, '2020211932', '运动会当观众', '', '2023-04-14 09:49:00', '2023-04-14 12:00:00', 0, 0);
INSERT INTO `schedule` VALUES (89, '2020211932', '名师讲坛', '', '2023-04-14 19:00:00', '2023-04-14 22:00:00', 0, 0);
INSERT INTO `schedule` VALUES (90, '021101', 'ces', 'haode ', '2023-04-13 14:46:00', '2023-04-13 23:00:00', 0, 0);
INSERT INTO `schedule` VALUES (91, '021101', 'nihao', '23', '2023-04-27 14:47:00', '2023-04-27 23:00:00', 0, 0);
INSERT INTO `schedule` VALUES (92, '2020211891', '121212', '32', '2023-04-14 15:28:00', '2023-04-14 23:02:00', 0, 1);
INSERT INTO `schedule` VALUES (93, '2020211891', '名师课堂11', '', '2023-04-14 16:24:00', '2023-04-14 22:01:00', 0, 0);
INSERT INTO `schedule` VALUES (94, '2020211891', 'nihao', '1', '2023-04-13 17:46:00', '2023-04-13 23:00:00', 0, 0);
INSERT INTO `schedule` VALUES (95, '2020211932', '录制项目演示视频11', '', '2023-04-15 16:22:00', '2023-04-15 19:14:00', 1, 0);
INSERT INTO `schedule` VALUES (96, '2020211932', '修改开发文档', '', '2023-04-15 15:00:00', '2023-04-15 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (97, '021101', '做好周末查寝工作', '', '2023-04-15 22:30:00', '2023-04-15 23:30:00', 0, 0);
INSERT INTO `schedule` VALUES (98, '2020211891', '收取作业', '', '2023-04-15 16:28:00', '2023-04-15 17:13:00', 0, 1);
INSERT INTO `schedule` VALUES (99, '021101', '打扫卫生', '', '2023-04-15 16:04:00', '2023-04-15 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (100, '021101', '收拾', '', '2023-04-15 16:07:00', '2023-04-15 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (101, '2020211891', '清点归寝人数', '', '2023-04-15 22:30:00', '2023-04-15 23:30:00', 0, 0);
INSERT INTO `schedule` VALUES (102, '2132009', '通知学生假期注意安全', '', '2023-04-15 09:00:00', '2023-04-15 20:00:00', 1, 1);
INSERT INTO `schedule` VALUES (103, '2132009', '制定下周教学计划', '', '2023-04-15 17:00:00', '2023-04-15 19:00:00', 0, 0);
INSERT INTO `schedule` VALUES (104, '2020211932', '修改项目开发文档', '', '2023-04-16 12:19:00', '2023-04-16 14:00:00', 0, 0);
INSERT INTO `schedule` VALUES (105, '2020211932', '剪辑视频', '', '2023-04-16 15:00:00', '2023-04-16 17:00:00', 0, 0);
INSERT INTO `schedule` VALUES (106, '2132009', '制定下周教学计划', '', '2023-04-16 14:00:00', '2023-04-16 15:30:00', 0, 0);
INSERT INTO `schedule` VALUES (107, '2132009', '批改作业', '', '2023-04-16 19:00:00', '2023-04-16 20:00:00', 0, 0);
INSERT INTO `schedule` VALUES (108, '021101', '做好周末查寝工作', '', '2023-04-16 22:30:00', '2023-04-16 23:30:00', 0, 0);
INSERT INTO `schedule` VALUES (109, '021101', '寝室安全管理', '', '2023-04-16 15:00:00', '2023-04-16 17:00:00', 0, 0);

-- ----------------------------
-- Table structure for sign_in
-- ----------------------------
DROP TABLE IF EXISTS `sign_in`;
CREATE TABLE `sign_in`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `account` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `building_no` int NOT NULL COMMENT '宿舍编号',
  `floor` int NOT NULL COMMENT '楼层数',
  `doorplate` int NOT NULL COMMENT '门牌号',
  `bednumber` int NOT NULL COMMENT '床位号',
  `date` datetime NOT NULL COMMENT '打开日期',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sign_in
-- ----------------------------
INSERT INTO `sign_in` VALUES (1, '2020212037', 2, 4, 32, 5, '2022-10-29 11:32:40');
INSERT INTO `sign_in` VALUES (2, '2020212039', 2, 4, 32, 4, '2022-10-29 12:02:16');
INSERT INTO `sign_in` VALUES (3, '2020211844', 2, 4, 32, 6, '2022-11-04 15:03:00');
INSERT INTO `sign_in` VALUES (4, '2020211844', 2, 4, 32, 6, '2022-11-13 21:58:41');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'NULL' COMMENT '菜单名',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT NULL COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件路径',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '菜单状态（1显示 0隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '菜单状态（1正常 0停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `update_time` datetime NULL DEFAULT NULL,
  `del_flag` int NULL DEFAULT 0 COMMENT '是否删除（0代表未删除，1代表已删除）',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 'system', 0, 1, '/sys', '', 'M', '1', '1', '', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (2, '业务管理', 'monitor', 0, 2, '/bsns', '', 'M', '0', '1', '', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (3, '用户管理', 'user', 1, 1, '/sys/user', 'sys/user/index', 'C', '0', '1', 'system:user:list', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (4, '角色管理', 'peoples', 1, 2, '/sys/role', 'sys/role/index', 'C', '1', '1', 'system:role:list', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (5, '菜单管理', 'tree-table', 1, 3, '/sys/menu', 'sys/menu/index', 'C', '1', '1', 'system:menu:list', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (6, '部门管理', 'tree', 2, 1, '/bsns/department', 'bsns/Department', 'C', '1', '1', '', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (7, '岗位管理', 'post', 2, 2, '/bsns/post', 'bsns/Post', 'C', '1', '1', '', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (8, '用户新增', '#', 3, 2, '', '', 'F', '1', '1', 'system:user:add', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (9, '用户修改', '#', 3, 3, '', '', 'F', '1', '1', 'system:user:edit', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (10, '用户删除', '#', 3, 4, '', '', 'F', '1', '1', 'system:user:delete', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (11, '分配角色', '#', 3, 5, '', '', 'F', '1', '1', 'system:user:role', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (12, '重置密码', '#', 3, 6, '', '', 'F', '1', '1', 'system:user:resetPwd', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (13, '角色新增', '#', 4, 2, '', '', 'F', '1', '1', 'system:role:add', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (14, '角色修改', '#', 4, 3, '', '', 'F', '1', '1', 'system:role:edit', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (15, '角色删除', '#', 4, 4, '', NULL, 'F', '1', '1', 'system:role:delete', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (16, '分配权限', '#', 4, 5, '', '', 'F', '1', '1', 'system:role:menu', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (17, '菜单新增', '#', 5, 2, '', NULL, 'F', '1', '1', 'system:menu:add', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (18, '菜单修改', '#', 5, 3, '', NULL, 'F', '1', '1', 'system:menu:edit', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (19, '菜单删除', '#', 5, 4, '', NULL, 'F', '1', '1', 'system:menu:delete', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (20, '用户查询', '#', 3, 1, '', NULL, 'F', '1', '1', 'system:user:query', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (21, '角色查询', '#', 4, 1, '', NULL, 'F', '1', '1', 'system:role:query', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (22, '菜单查询', '#', 5, 1, '', NULL, 'F', '1', '1', 'system:menu:query', NULL, NULL, NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (23, '班级学生管理', '#', 0, 1, NULL, NULL, 'F', '1', '1', 'system:clazz:edit', NULL, NULL, NULL, NULL, 0, NULL);

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '角色权限字符串',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '角色状态（1正常 0停用）',
  `del_flag` int NULL DEFAULT 0 COMMENT 'del_flag',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `update_time` datetime NULL DEFAULT NULL,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '管理员', 'admin', '1', 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_role` VALUES (2, '辅导老师', 'teacher', '1', 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_role` VALUES (3, '宿管老师', 'room_manager', '1', 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_role` VALUES (4, '学生', 'student', '1', 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_role` VALUES (5, '学生班委', 'student_manager', '1', 0, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色菜单主键ID',
  `role_id` bigint NULL DEFAULT NULL COMMENT '角色ID',
  `menu_id` bigint NULL DEFAULT NULL COMMENT '菜单ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 296 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (15, 3, 2);
INSERT INTO `sys_role_menu` VALUES (16, 3, 6);
INSERT INTO `sys_role_menu` VALUES (17, 3, 7);
INSERT INTO `sys_role_menu` VALUES (21, 7, 1);
INSERT INTO `sys_role_menu` VALUES (22, 7, 2);
INSERT INTO `sys_role_menu` VALUES (23, 7, 6);
INSERT INTO `sys_role_menu` VALUES (24, 7, 7);
INSERT INTO `sys_role_menu` VALUES (25, 6, 1);
INSERT INTO `sys_role_menu` VALUES (26, 6, 3);
INSERT INTO `sys_role_menu` VALUES (27, 6, 9);
INSERT INTO `sys_role_menu` VALUES (28, 6, 10);
INSERT INTO `sys_role_menu` VALUES (29, 19, 1);
INSERT INTO `sys_role_menu` VALUES (30, 19, 3);
INSERT INTO `sys_role_menu` VALUES (31, 19, 2);
INSERT INTO `sys_role_menu` VALUES (32, 19, 6);
INSERT INTO `sys_role_menu` VALUES (208, 20, 1);
INSERT INTO `sys_role_menu` VALUES (209, 20, 3);
INSERT INTO `sys_role_menu` VALUES (210, 20, 20);
INSERT INTO `sys_role_menu` VALUES (211, 20, 8);
INSERT INTO `sys_role_menu` VALUES (212, 20, 9);
INSERT INTO `sys_role_menu` VALUES (213, 20, 33);
INSERT INTO `sys_role_menu` VALUES (214, 20, 10);
INSERT INTO `sys_role_menu` VALUES (215, 20, 11);
INSERT INTO `sys_role_menu` VALUES (216, 20, 4);
INSERT INTO `sys_role_menu` VALUES (217, 20, 21);
INSERT INTO `sys_role_menu` VALUES (218, 20, 13);
INSERT INTO `sys_role_menu` VALUES (219, 20, 5);
INSERT INTO `sys_role_menu` VALUES (220, 20, 22);
INSERT INTO `sys_role_menu` VALUES (221, 20, 17);
INSERT INTO `sys_role_menu` VALUES (222, 20, 18);
INSERT INTO `sys_role_menu` VALUES (223, 20, 2);
INSERT INTO `sys_role_menu` VALUES (224, 20, 6);
INSERT INTO `sys_role_menu` VALUES (225, 20, 7);
INSERT INTO `sys_role_menu` VALUES (232, 21, 1);
INSERT INTO `sys_role_menu` VALUES (233, 21, 9);
INSERT INTO `sys_role_menu` VALUES (234, 21, 4);
INSERT INTO `sys_role_menu` VALUES (235, 21, 21);
INSERT INTO `sys_role_menu` VALUES (236, 21, 2);
INSERT INTO `sys_role_menu` VALUES (237, 21, 6);
INSERT INTO `sys_role_menu` VALUES (238, 21, 7);
INSERT INTO `sys_role_menu` VALUES (260, 1, 3);
INSERT INTO `sys_role_menu` VALUES (261, 1, 20);
INSERT INTO `sys_role_menu` VALUES (262, 1, 8);
INSERT INTO `sys_role_menu` VALUES (263, 1, 9);
INSERT INTO `sys_role_menu` VALUES (264, 1, 10);
INSERT INTO `sys_role_menu` VALUES (265, 1, 11);
INSERT INTO `sys_role_menu` VALUES (266, 1, 12);
INSERT INTO `sys_role_menu` VALUES (267, 1, 4);
INSERT INTO `sys_role_menu` VALUES (268, 1, 21);
INSERT INTO `sys_role_menu` VALUES (269, 1, 13);
INSERT INTO `sys_role_menu` VALUES (270, 1, 14);
INSERT INTO `sys_role_menu` VALUES (271, 1, 15);
INSERT INTO `sys_role_menu` VALUES (272, 1, 16);
INSERT INTO `sys_role_menu` VALUES (273, 1, 5);
INSERT INTO `sys_role_menu` VALUES (274, 1, 22);
INSERT INTO `sys_role_menu` VALUES (275, 1, 17);
INSERT INTO `sys_role_menu` VALUES (276, 1, 18);
INSERT INTO `sys_role_menu` VALUES (277, 1, 19);
INSERT INTO `sys_role_menu` VALUES (286, 2, 1);
INSERT INTO `sys_role_menu` VALUES (287, 2, 3);
INSERT INTO `sys_role_menu` VALUES (288, 2, 9);
INSERT INTO `sys_role_menu` VALUES (289, 2, 10);
INSERT INTO `sys_role_menu` VALUES (290, 2, 4);
INSERT INTO `sys_role_menu` VALUES (291, 2, 5);
INSERT INTO `sys_role_menu` VALUES (292, 2, 2);
INSERT INTO `sys_role_menu` VALUES (293, 2, 6);
INSERT INTO `sys_role_menu` VALUES (294, 2, 7);
INSERT INTO `sys_role_menu` VALUES (295, 1, 23);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `account` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'NULL' COMMENT '学号或者工号',
  `nick_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '昵称',
  `password` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '账号状态（1正常 0停用）',
  `user_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '4' COMMENT '用户类型（0管理员，1普通用户）',
  `login_time` datetime NULL DEFAULT NULL COMMENT '登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人的用户id',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新人',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` int NULL DEFAULT 0 COMMENT '删除标志（0代表未删除，1代表已删除）',
  PRIMARY KEY (`id`, `user_type`) USING BTREE,
  INDEX `account`(`account` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 667 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, '2020211932', '2', '$2a$10$QG79e5TyT5OVH3WDP0aQueMhZ6IVHQ6erI9l1XQzcIoEakJCg2smu', '6', '4', NULL, '1', '2022-10-07 16:26:34', '1', '2023-04-02 18:34:23', 0);
INSERT INTO `sys_user` VALUES (2, '2020211891', '2', '$2a$10$lQLmpc7KffBGOnt815WslOnvRoI6oc1NReXHgP9Ez.lpqhoHABV0K', '1', '5', NULL, '1', '2022-10-07 16:28:22', '1', '2023-04-09 18:17:01', 0);
INSERT INTO `sys_user` VALUES (3, '2132009', '2', '$2a$10$QG79e5TyT5OVH3WDP0aQueMhZ6IVHQ6erI9l1XQzcIoEakJCg2smu', '1', '2', NULL, '1', '2022-10-12 14:44:20', '1', '2022-11-20 14:15:29', 0);
INSERT INTO `sys_user` VALUES (4, '2020211898', '2', '$2a$10$QG79e5TyT5OVH3WDP0aQueMhZ6IVHQ6erI9l1XQzcIoEakJCg2smu', '1', '5', NULL, '4', '2022-10-09 14:44:17', '1', '2022-11-20 14:15:21', 0);
INSERT INTO `sys_user` VALUES (5, 'admin', 'admin', '$2a$10$QG79e5TyT5OVH3WDP0aQueMhZ6IVHQ6erI9l1XQzcIoEakJCg2smu', '1', '1', '2022-10-23 14:42:37', NULL, '2022-10-20 16:00:00', '2020211891', NULL, 0);
INSERT INTO `sys_user` VALUES (6, '021101', '2', '$2a$10$3HU4X0QDS6qExija.vQWo.mtyqyvhmg1sPmks6CM0nDnrKOsAyF1S', '1', '3', NULL, NULL, NULL, NULL, '2023-04-09 18:05:32', 0);
INSERT INTO `sys_user` VALUES (7, '2020213581', '不讲道李女士', '$2a$10$QG79e5TyT5OVH3WDP0aQueMhZ6IVHQ6erI9l1XQzcIoEakJCg2smu', '1', '4', NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `sys_user` VALUES (8, '2020211940', '1', '1', '1', '2', NULL, NULL, NULL, NULL, NULL, 0);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL COMMENT '用户id',
  `role_id` bigint NOT NULL COMMENT '角色id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1, 1);
INSERT INTO `sys_user_role` VALUES (2, 1, 3);
INSERT INTO `sys_user_role` VALUES (3, 1, 4);
INSERT INTO `sys_user_role` VALUES (4, 2, 1);
INSERT INTO `sys_user_role` VALUES (5, 2, 3);
INSERT INTO `sys_user_role` VALUES (6, 3, 2);
INSERT INTO `sys_user_role` VALUES (7, 3, 1);

-- ----------------------------
-- Table structure for t_clazz
-- ----------------------------
DROP TABLE IF EXISTS `t_clazz`;
CREATE TABLE `t_clazz`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `school` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '所属学校',
  `college` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '所属学院',
  `major` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '专业',
  `class_num` bigint NULL DEFAULT NULL COMMENT '班级代号',
  `classes` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '班级',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人的用户id',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `del_flag` int NULL DEFAULT 0 COMMENT '删除标志（0代表未删除，1代表已删除）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 783 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '班级表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_clazz
-- ----------------------------
INSERT INTO `t_clazz` VALUES (1, '重庆移通学院', '通信与信息工程学院', '通信工程', 41645, '2020级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (2, '重庆移通学院', '通信与信息工程学院', '通信工程', 41646, '2020级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (3, '重庆移通学院', '通信与信息工程学院', '通信工程', 41647, '2020级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (4, '重庆移通学院', '通信与信息工程学院', '通信工程', 41648, '2020级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (5, '重庆移通学院', '通信与信息工程学院', '通信工程', 41649, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (6, '重庆移通学院', '通信与信息工程学院', '通信工程', 41650, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (7, '重庆移通学院', '通信与信息工程学院', '通信工程', 41651, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (8, '重庆移通学院', '通信与信息工程学院', '通信工程', 41652, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (9, '重庆移通学院', '通信与信息工程学院', '通信工程', 41653, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (10, '重庆移通学院', '通信与信息工程学院', '通信工程', 41654, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (11, '重庆移通学院', '通信与信息工程学院', '通信工程', 41655, '2019级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (12, '重庆移通学院', '通信与信息工程学院', '通信工程', 41656, '2019级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (13, '重庆移通学院', '通信与信息工程学院', '通信工程', 41657, '2019级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (14, '重庆移通学院', '通信与信息工程学院', '通信工程', 41658, '2019级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (15, '重庆移通学院', '通信与信息工程学院', '通信工程', 41659, '2019级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (16, '重庆移通学院', '通信与信息工程学院', '通信工程', 41660, '2019级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (17, '重庆移通学院', '通信与信息工程学院', '通信工程', 41661, '2019级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (18, '重庆移通学院', '通信与信息工程学院', '通信工程', 41662, '2019级14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (19, '重庆移通学院', '通信与信息工程学院', '通信工程', 41663, '2019级15班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (20, '重庆移通学院', '通信与信息工程学院', '通信工程', 41664, '2019级16班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (21, '重庆移通学院', '通信与信息工程学院', '通信工程', 41665, '2019级17班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (22, '重庆移通学院', '通信与信息工程学院', '通信工程', 41667, '2019级19班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (23, '重庆移通学院', '通信与信息工程学院', '通信工程', 41668, '2019级20班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (24, '重庆移通学院', '通信与信息工程学院', '通信工程', 41669, '2019级21班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (25, '重庆移通学院', '通信与信息工程学院', '通信工程', 41670, '2019级22班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (26, '重庆移通学院', '通信与信息工程学院', '通信工程', 41671, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (27, '重庆移通学院', '通信与信息工程学院', '通信工程', 41672, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (28, '重庆移通学院', '通信与信息工程学院', '通信工程', 41673, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (29, '重庆移通学院', '通信与信息工程学院', '通信工程', 41674, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (30, '重庆移通学院', '通信与信息工程学院', '通信工程', 41675, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (31, '重庆移通学院', '通信与信息工程学院', '通信工程', 41676, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (32, '重庆移通学院', '通信与信息工程学院', '通信工程', 41677, '2020级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (33, '重庆移通学院', '通信与信息工程学院', '通信工程', 41678, '2020级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (34, '重庆移通学院', '通信与信息工程学院', '通信工程', 41679, '2020级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (35, '重庆移通学院', '通信与信息工程学院', '通信工程', 41680, '2020级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (36, '重庆移通学院', '通信与信息工程学院', '通信工程', 41681, '2020级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (37, '重庆移通学院', '通信与信息工程学院', '通信工程', 41683, '2020级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (38, '重庆移通学院', '通信与信息工程学院', '通信工程', 41684, '2020级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (39, '重庆移通学院', '通信与信息工程学院', '通信工程', 41685, '2020级14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (40, '重庆移通学院', '通信与信息工程学院', '通信工程', 41686, '2020级15班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (41, '重庆移通学院', '通信与信息工程学院', '通信工程', 41687, '2020级16班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (42, '重庆移通学院', '通信与信息工程学院', '通信工程', 41688, '2020级17班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (43, '重庆移通学院', '通信与信息工程学院', '通信工程', 41689, '2020级18班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (44, '重庆移通学院', '通信与信息工程学院', '通信工程', 41690, '2020级19班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (45, '重庆移通学院', '通信与信息工程学院', '通信工程', 41691, '2020级20班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (46, '重庆移通学院', '通信与信息工程学院', '通信工程', 41692, '2020级21班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (47, '重庆移通学院', '通信与信息工程学院', '通信工程', 42212, '2019级18班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (48, '重庆移通学院', '通信与信息工程学院', '通信工程', 97173, '2021级高本28班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (49, '重庆移通学院', '通信与信息工程学院', '通信工程', 97174, '2021级高本29班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (50, '重庆移通学院', '通信与信息工程学院', '通信工程', 97175, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (51, '重庆移通学院', '通信与信息工程学院', '通信工程', 97176, '2021级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (52, '重庆移通学院', '通信与信息工程学院', '通信工程', 97177, '2021级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (53, '重庆移通学院', '通信与信息工程学院', '通信工程', 97178, '2021级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (54, '重庆移通学院', '通信与信息工程学院', '通信工程', 97179, '2021级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (55, '重庆移通学院', '通信与信息工程学院', '通信工程', 97180, '2021级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (56, '重庆移通学院', '通信与信息工程学院', '通信工程', 105724, '2022级23班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (57, '重庆移通学院', '通信与信息工程学院', '通信工程', 108272, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (58, '重庆移通学院', '通信与信息工程学院', '通信工程', 108278, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (59, '重庆移通学院', '通信与信息工程学院', '通信工程', 108282, '2022级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (60, '重庆移通学院', '通信与信息工程学院', '通信工程', 108283, '2022级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (61, '重庆移通学院', '通信与信息工程学院', '通信工程', 108284, '2022级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (62, '重庆移通学院', '通信与信息工程学院', '通信工程', 108289, '2022级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (63, '重庆移通学院', '通信与信息工程学院', '通信工程', 108291, '2022级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (64, '重庆移通学院', '通信与信息工程学院', '通信工程', 108292, '2022级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (65, '重庆移通学院', '通信与信息工程学院', '通信工程', 108293, '2022级专升本9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (66, '重庆移通学院', '通信与信息工程学院', '通信工程', 108294, '2022级专升本10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (67, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 41697, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (68, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 41698, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (69, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 41699, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (70, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 41700, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (71, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 41701, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (72, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 41702, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (73, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 41703, '2020级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (74, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 97189, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (75, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 97190, '2021级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (76, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 108309, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (77, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 108310, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (78, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 108311, '2022级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (79, '重庆移通学院', '通信与信息工程学院', '电子信息工程', 108312, '2022级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (80, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 41708, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (81, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 41709, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (82, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 41710, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (83, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 41711, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (84, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 41712, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (85, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 41713, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (86, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 41714, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (87, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 41715, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (88, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 41716, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (89, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 41717, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (90, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 41718, '2020级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (91, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 97191, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (92, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 108315, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (93, '重庆移通学院', '通信与信息工程学院', '电信工程及管理', 108316, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (94, '重庆移通学院', '通信与信息工程学院', '物联网工程', 41724, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (95, '重庆移通学院', '通信与信息工程学院', '物联网工程', 41725, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (96, '重庆移通学院', '通信与信息工程学院', '物联网工程', 41726, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (97, '重庆移通学院', '通信与信息工程学院', '物联网工程', 41727, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (98, '重庆移通学院', '通信与信息工程学院', '物联网工程', 41728, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (99, '重庆移通学院', '通信与信息工程学院', '物联网工程', 41729, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (100, '重庆移通学院', '通信与信息工程学院', '物联网工程', 41730, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (101, '重庆移通学院', '通信与信息工程学院', '物联网工程', 41731, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (102, '重庆移通学院', '通信与信息工程学院', '物联网工程', 41732, '2020级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (103, '重庆移通学院', '通信与信息工程学院', '物联网工程', 41733, '2020级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (104, '重庆移通学院', '通信与信息工程学院', '物联网工程', 42213, '2020级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (105, '重庆移通学院', '通信与信息工程学院', '物联网工程', 97181, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (106, '重庆移通学院', '通信与信息工程学院', '物联网工程', 97182, '2021级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (107, '重庆移通学院', '通信与信息工程学院', '物联网工程', 97183, '2021级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (108, '重庆移通学院', '通信与信息工程学院', '物联网工程', 97184, '2021级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (109, '重庆移通学院', '通信与信息工程学院', '物联网工程', 97185, '2021级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (110, '重庆移通学院', '通信与信息工程学院', '物联网工程', 97186, '2021级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (111, '重庆移通学院', '通信与信息工程学院', '物联网工程', 97187, '2021级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (112, '重庆移通学院', '通信与信息工程学院', '物联网工程', 97188, '2021级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (113, '重庆移通学院', '通信与信息工程学院', '物联网工程', 108317, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (114, '重庆移通学院', '通信与信息工程学院', '物联网工程', 108318, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (115, '重庆移通学院', '通信与信息工程学院', '物联网工程', 108319, '2022级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (116, '重庆移通学院', '通信与信息工程学院', '物联网工程', 108320, '2022级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (117, '重庆移通学院', '通信与信息工程学院', '物联网工程', 108321, '2022级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (118, '重庆移通学院', '通信与信息工程学院', '物联网工程', 108322, '2022级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (119, '重庆移通学院', '通信与信息工程学院', '物联网工程', 108323, '2022级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (120, '重庆移通学院', '通信与信息工程学院', '物联网工程', 108324, '2022级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (121, '重庆移通学院', '通信与信息工程学院', '物联网工程', 108325, '2022级专升本9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (122, '重庆移通学院', '通信与信息工程学院', '物联网工程', 108326, '2022级专升本10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (123, '重庆移通学院', '通信与信息工程学院', '人工智能', 41737, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (124, '重庆移通学院', '通信与信息工程学院', '人工智能', 41738, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (125, '重庆移通学院', '通信与信息工程学院', '人工智能', 41739, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (126, '重庆移通学院', '通信与信息工程学院', '人工智能', 41740, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (127, '重庆移通学院', '通信与信息工程学院', '人工智能', 41741, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (128, '重庆移通学院', '通信与信息工程学院', '人工智能', 41743, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (129, '重庆移通学院', '通信与信息工程学院', '人工智能', 41744, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (130, '重庆移通学院', '通信与信息工程学院', '人工智能', 41745, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (131, '重庆移通学院', '通信与信息工程学院', '人工智能', 41746, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (132, '重庆移通学院', '通信与信息工程学院', '人工智能', 108327, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (133, '重庆移通学院', '通信与信息工程学院', '人工智能', 108328, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (134, '重庆移通学院', '通信与信息工程学院', '人工智能', 108329, '2022级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (135, '重庆移通学院', '通信与信息工程学院', '人工智能', 108330, '2022级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (136, '重庆移通学院', '通信与信息工程学院', '人工智能', 108331, '2022级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (137, '重庆移通学院', '通信与信息工程学院', '人工智能', 108332, '2022级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (138, '重庆移通学院', '通信与信息工程学院', '人工智能', 108333, '2022级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (139, '重庆移通学院', '通信与信息工程学院', '人工智能', 108334, '2022级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (140, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94937, '2021级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (141, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94938, '2021级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (142, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94939, '2021级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (143, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94940, '2021级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (144, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94941, '2021级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (145, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94942, '2021级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (146, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94943, '2021级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (147, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94944, '2021级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (148, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94946, '2021级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (149, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94947, '2021级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (150, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94948, '2021级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (151, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94949, '2021级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (152, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94950, '2021级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (153, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94951, '2021级14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (154, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94952, '2021级15班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (155, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94953, '2021级16班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (156, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94954, '2021级17班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (157, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94955, '2021级18班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (158, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94956, '2021级19班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (159, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94957, '2021级20班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (160, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94958, '2021级21班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (161, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94959, '2021级22班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (162, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94960, '2021级23班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (163, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94961, '2021级24班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (164, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94962, '2021级25班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (165, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94963, '2021级26班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (166, '重庆移通学院', '通信与信息工程学院', '电子信息类', 94964, '2021级27班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (167, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105699, '2022级志向1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (168, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105701, '2022级志向2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (169, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105702, '2022级志向3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (170, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105703, '2022级卓越4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (171, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105704, '2022级卓越5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (172, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105705, '2022级卓越6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (173, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105706, '2022级卓越7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (174, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105707, '2022级卓越8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (175, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105708, '2022级卓越9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (176, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105709, '2022级卓越10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (177, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105710, '2022级卓越11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (178, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105712, '2022级卓越12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (179, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105713, '2022级卓越13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (180, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105714, '2022级卓越14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (181, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105715, '2022级卓越15班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (182, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105716, '2022级卓越16班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (183, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105717, '2022级卓越17班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (184, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105718, '2022级卓越18班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (185, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105719, '2022级卓越19班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (186, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105720, '2022级卓越20班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (187, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105721, '2022级卓越21班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (188, '重庆移通学院', '通信与信息工程学院', '电子信息类', 105722, '2022级卓越22班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (189, '重庆移通学院', '艺术传媒学院', '动画', 41752, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (190, '重庆移通学院', '艺术传媒学院', '动画', 41753, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (191, '重庆移通学院', '艺术传媒学院', '动画', 41754, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (192, '重庆移通学院', '艺术传媒学院', '动画', 41755, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (193, '重庆移通学院', '艺术传媒学院', '动画', 41756, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (194, '重庆移通学院', '艺术传媒学院', '动画', 41757, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (195, '重庆移通学院', '艺术传媒学院', '动画', 41758, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (196, '重庆移通学院', '艺术传媒学院', '动画', 41759, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (197, '重庆移通学院', '艺术传媒学院', '动画', 41760, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (198, '重庆移通学院', '艺术传媒学院', '动画', 41761, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (199, '重庆移通学院', '艺术传媒学院', '动画', 41762, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (200, '重庆移通学院', '艺术传媒学院', '动画', 41763, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (201, '重庆移通学院', '艺术传媒学院', '广播电视编导', 95138, '2021级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (202, '重庆移通学院', '艺术传媒学院', '广播电视编导', 95139, '2021级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (203, '重庆移通学院', '艺术传媒学院', '广播电视编导', 95140, '2021级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (204, '重庆移通学院', '艺术传媒学院', '广播电视编导', 95141, '2021级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (205, '重庆移通学院', '艺术传媒学院', '广播电视编导', 95142, '2021级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (206, '重庆移通学院', '艺术传媒学院', '广播电视编导', 95143, '2021级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (207, '重庆移通学院', '艺术传媒学院', '广播电视编导', 95144, '2021级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (208, '重庆移通学院', '艺术传媒学院', '广播电视编导', 98822, '2021级动画专升本', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (209, '重庆移通学院', '艺术传媒学院', '广播电视编导', 98824, '2020级动画专升本', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (210, '重庆移通学院', '艺术传媒学院', '广播电视编导', 108683, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (211, '重庆移通学院', '艺术传媒学院', '广播电视编导', 108684, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (212, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41773, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (213, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41774, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (214, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41775, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (215, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41776, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (216, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41777, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (217, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41778, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (218, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41779, '2019级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (219, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41780, '2019级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (220, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41781, '2019级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (221, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41782, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (222, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41783, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (223, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41784, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (224, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41785, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (225, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41786, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (226, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41787, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (227, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41788, '2020级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (228, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41789, '2020级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (229, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41790, '2020级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (230, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41791, '2020级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (231, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95121, '2021级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (232, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95122, '2021级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (233, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95123, '2021级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (234, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95124, '2021级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (235, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95125, '2021级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (236, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95126, '2021级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (237, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95127, '2021级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (238, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95128, '2021级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (239, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95145, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (240, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 98825, '2020级广播电视编导专升本', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (241, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 107018, '2022级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (242, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 107020, '2022级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (243, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 107022, '2022级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (244, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 107023, '2022级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (245, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 107036, '2022级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (246, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 107038, '2022级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (247, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108685, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (248, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41798, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (249, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41799, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (250, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41800, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (251, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41801, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (252, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41802, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (253, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41803, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (254, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41804, '2019级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (255, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41805, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (256, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41806, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (257, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41807, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (258, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41808, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (259, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41809, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (260, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41810, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (261, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41811, '2020级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (262, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 41812, '2020级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (263, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95129, '2021级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (264, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95130, '2021级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (265, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95131, '2021级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (266, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95132, '2021级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (267, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95133, '2021级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (268, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95134, '2021级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (269, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95135, '2021级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (270, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95136, '2021级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (271, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95137, '2021级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (272, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 95146, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (273, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 98823, '2020级数媒专升本', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (274, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108248, '2022级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (275, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108249, '2022级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (276, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108250, '2022级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (277, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108251, '2022级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (278, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108252, '2022级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (279, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108253, '2022级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (280, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108254, '2022级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (281, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108255, '2022级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (282, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108256, '2022级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (283, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108257, '2022级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (284, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108686, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (285, '重庆移通学院', '艺术传媒学院', '数字媒体艺术', 108687, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (286, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41978, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (287, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41979, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (288, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41980, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (289, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41981, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (290, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41982, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (291, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41983, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (292, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41984, '2019级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (293, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41985, '2019级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (294, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41986, '2019级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (295, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41987, '2019级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (296, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41988, '2019级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (297, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41989, '2019级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (298, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41990, '2019级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (299, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41991, '2019级14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (300, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41992, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (301, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41993, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (302, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41994, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (303, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41995, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (304, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41996, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (305, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41997, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (306, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41998, '2020级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (307, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 41999, '2020级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (308, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 42000, '2020级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (309, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 42001, '2020级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (310, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 42002, '2020级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (311, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 42003, '2020级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (312, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 42004, '2020级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (313, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 42005, '2020级14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (314, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 42202, '2020级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (315, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 42203, '2020级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (316, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 97154, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (317, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 97155, '2021级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (318, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 97156, '2021级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (319, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 97157, '2021级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (320, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 97158, '2021级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (321, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 97159, '2021级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (322, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 97160, '2021级高本13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (323, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 97161, '2021级高本14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (324, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 97437, '2021', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (325, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 108373, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (326, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 108377, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (327, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 108388, '2022级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (328, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 108389, '2022级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (329, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 108390, '2022级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (330, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 108391, '2022级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (331, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 108392, '2022级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (332, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 108393, '2022级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (333, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 108394, '2022级专升本9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (334, '重庆移通学院', '大数据与计算机科学学院', '软件工程', 108395, '2022级专升本10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (335, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42012, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (336, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42013, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (337, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42014, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (338, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42015, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (339, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42016, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (340, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42017, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (341, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42018, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (342, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42019, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (343, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42020, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (344, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42021, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (345, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42022, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (346, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42023, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (347, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42204, '2020级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (348, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42205, '2020级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (349, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 42206, '2020级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (350, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 94930, '2021级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (351, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 94931, '2021级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (352, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 94932, '2021级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (353, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 94933, '2021级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (354, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 94934, '2021级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (355, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 94935, '2021级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (356, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 97128, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (357, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 97129, '2021级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (358, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 97150, '2021级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (359, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 97151, '2021级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (360, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 97152, '2021级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (361, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 97153, '2021级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (362, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 105892, '2022级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (363, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 105938, '2022级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (364, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 105944, '2022级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (365, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 105948, '2022级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (366, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 105951, '2022级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (367, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 105959, '2022级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (368, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 105960, '2022级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (369, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 105962, '2022级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (370, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 105963, '2022级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (371, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108396, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (372, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108397, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (373, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108398, '2022级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (374, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108399, '2022级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (375, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108400, '2022级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (376, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108401, '2022级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (377, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108402, '2022级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (378, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108405, '2022级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (379, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108408, '2022级专升本9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (380, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108410, '2022级专升本10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (381, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108413, '2022级专升本11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (382, '重庆移通学院', '大数据与计算机科学学院', '数字媒体技术', 108416, '2022级专升本12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (383, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42034, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (384, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42035, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (385, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42036, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (386, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42037, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (387, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42038, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (388, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42039, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (389, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42040, '2019级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (390, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42041, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (391, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42042, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (392, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42043, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (393, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42044, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (394, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42045, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (395, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42046, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (396, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42047, '2020级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (397, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42048, '2020级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (398, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42049, '2020级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (399, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42050, '2020级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (400, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42207, '2020级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (401, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42208, '2020级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (402, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 42209, '2020级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (403, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 94899, '2021级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (404, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 94900, '2021级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (405, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 94901, '2021级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (406, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 94902, '2021级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (407, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 94903, '2021级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (408, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 94904, '2021级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (409, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 94905, '2021级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (410, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 94906, '2021级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (411, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 94907, '2021级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (412, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 94908, '2021级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (413, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 97162, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (414, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 97164, '2021级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (415, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 97165, '2021级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (416, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 97167, '2021级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (417, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 97168, '2021级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (418, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 97169, '2021级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (419, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 97170, '2021级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (420, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 97171, '2021级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (421, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105726, '2022级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (422, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105735, '2022级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (423, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105736, '2022级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (424, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105737, '2022级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (425, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105738, '2022级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (426, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105741, '2022级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (427, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105742, '2022级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (428, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105743, '2022级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (429, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105744, '2022级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (430, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105745, '2022级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (431, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105746, '2022级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (432, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105747, '2022级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (433, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105862, '2022级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (434, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 105863, '2022级14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (435, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108335, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (436, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108336, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (437, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108337, '2022级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (438, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108338, '2022级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (439, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108340, '2022级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (440, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108342, '2022级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (441, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108343, '2022级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (442, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108344, '2022级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (443, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108345, '2022级专升本9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (444, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108348, '2022级专升本10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (445, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108354, '2022级专升本11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (446, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108355, '2022级专升本12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (447, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108360, '2022级专升本13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (448, '重庆移通学院', '大数据与计算机科学学院', '计算机科学与技术', 108365, '2022级专升本14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (449, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42061, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (450, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42062, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (451, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42063, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (452, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42064, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (453, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42065, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (454, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42066, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (455, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42067, '2019级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (456, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42068, '2019级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (457, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42071, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (458, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42072, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (459, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42073, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (460, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42074, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (461, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42075, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (462, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42076, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (463, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42077, '2020级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (464, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42078, '2020级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (465, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42210, '2020级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (466, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 42211, '2020级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (467, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 94922, '2021级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (468, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 94923, '2021级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (469, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 94924, '2021级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (470, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 94925, '2021级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (471, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 94926, '2021级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (472, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 94927, '2021级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (473, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 94928, '2021级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (474, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 94929, '2021级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (475, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 97124, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (476, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 97125, '2021级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (477, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 97126, '2021级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (478, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 97127, '2021级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (479, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 105875, '2022级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (480, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 105876, '2022级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (481, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 105877, '2022级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (482, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 105888, '2022级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (483, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 105889, '2022级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (484, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 105890, '2022级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (485, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 105891, '2022级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (486, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 108426, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (487, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 108531, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (488, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 108532, '2022级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (489, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 108533, '2022级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (490, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 108534, '2022级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (491, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 108535, '2022级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (492, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 108536, '2022级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (493, '重庆移通学院', '大数据与计算机科学学院', '数据科学与大数据技术', 108537, '2022级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (494, '重庆移通学院', '大数据与计算机科学学院', '虚拟现实技术', 105965, '2022级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (495, '重庆移通学院', '大数据与计算机科学学院', '虚拟现实技术', 105966, '2022级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (496, '重庆移通学院', '大数据与计算机科学学院', '虚拟现实技术', 105967, '2022级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (497, '重庆移通学院', '淬炼商学院', '财务管理', 41834, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (498, '重庆移通学院', '淬炼商学院', '财务管理', 41835, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (499, '重庆移通学院', '淬炼商学院', '财务管理', 41836, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (500, '重庆移通学院', '淬炼商学院', '财务管理', 41837, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (501, '重庆移通学院', '淬炼商学院', '财务管理', 41838, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (502, '重庆移通学院', '淬炼商学院', '财务管理', 41839, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (503, '重庆移通学院', '淬炼商学院', '财务管理', 41840, '2019级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (504, '重庆移通学院', '淬炼商学院', '财务管理', 41841, '2019级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (505, '重庆移通学院', '淬炼商学院', '财务管理', 41842, '2019级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (506, '重庆移通学院', '淬炼商学院', '财务管理', 41843, '2019级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (507, '重庆移通学院', '淬炼商学院', '财务管理', 41844, '2019级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (508, '重庆移通学院', '淬炼商学院', '财务管理', 41845, '2019级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (509, '重庆移通学院', '淬炼商学院', '财务管理', 41846, '2019级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (510, '重庆移通学院', '淬炼商学院', '财务管理', 41847, '2019级14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (511, '重庆移通学院', '淬炼商学院', '财务管理', 41848, '2019级15班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (512, '重庆移通学院', '淬炼商学院', '财务管理', 41849, '2019级16班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (513, '重庆移通学院', '淬炼商学院', '财务管理', 41850, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (514, '重庆移通学院', '淬炼商学院', '财务管理', 41851, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (515, '重庆移通学院', '淬炼商学院', '财务管理', 41852, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (516, '重庆移通学院', '淬炼商学院', '财务管理', 41853, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (517, '重庆移通学院', '淬炼商学院', '财务管理', 41854, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (518, '重庆移通学院', '淬炼商学院', '财务管理', 41855, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (519, '重庆移通学院', '淬炼商学院', '财务管理', 41856, '2020级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (520, '重庆移通学院', '淬炼商学院', '财务管理', 41857, '2020级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (521, '重庆移通学院', '淬炼商学院', '财务管理', 41858, '2020级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (522, '重庆移通学院', '淬炼商学院', '财务管理', 41859, '2020级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (523, '重庆移通学院', '淬炼商学院', '财务管理', 41860, '2020级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (524, '重庆移通学院', '淬炼商学院', '财务管理', 41861, '2020级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (525, '重庆移通学院', '淬炼商学院', '财务管理', 41862, '2020级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (526, '重庆移通学院', '淬炼商学院', '财务管理', 41863, '2020级14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (527, '重庆移通学院', '淬炼商学院', '财务管理', 41864, '2020级两年制1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (528, '重庆移通学院', '淬炼商学院', '财务管理', 41865, '2020级两年制2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (529, '重庆移通学院', '淬炼商学院', '财务管理', 41866, '2020级两年制3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (530, '重庆移通学院', '淬炼商学院', '财务管理', 41867, '2020级两年制4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (531, '重庆移通学院', '淬炼商学院', '财务管理', 41868, '2020级两年制5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (532, '重庆移通学院', '淬炼商学院', '财务管理', 41869, '2020级两年制6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (533, '重庆移通学院', '淬炼商学院', '财务管理', 41870, '2020级两年制7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (534, '重庆移通学院', '淬炼商学院', '财务管理', 41871, '2020级两年制8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (535, '重庆移通学院', '淬炼商学院', '财务管理', 41872, '2020级两年制9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (536, '重庆移通学院', '淬炼商学院', '财务管理', 45802, '2020级国际班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (537, '重庆移通学院', '淬炼商学院', '财务管理', 46651, '2019级国际班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (538, '重庆移通学院', '淬炼商学院', '财务管理', 97130, '2021级两年制1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (539, '重庆移通学院', '淬炼商学院', '财务管理', 97131, '2021级两年制2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (540, '重庆移通学院', '淬炼商学院', '财务管理', 97132, '2021级两年制3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (541, '重庆移通学院', '淬炼商学院', '财务管理', 97133, '2021级两年制4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (542, '重庆移通学院', '淬炼商学院', '财务管理', 97134, '2021级两年制5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (543, '重庆移通学院', '淬炼商学院', '财务管理', 97135, '2021级两年制6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (544, '重庆移通学院', '淬炼商学院', '财务管理', 97136, '2021级两年制7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (545, '重庆移通学院', '淬炼商学院', '财务管理', 97137, '2021级两年制8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (546, '重庆移通学院', '淬炼商学院', '财务管理', 97138, '2021级两年制9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (547, '重庆移通学院', '淬炼商学院', '财务管理', 97139, '2021级两年制10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (548, '重庆移通学院', '淬炼商学院', '财务管理', 97148, '2021级33班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (549, '重庆移通学院', '淬炼商学院', '财务管理', 97149, '2021级34班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (550, '重庆移通学院', '淬炼商学院', '财务管理', 106910, '2022级高本27班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (551, '重庆移通学院', '淬炼商学院', '财务管理', 106913, '2022级高本28班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (552, '重庆移通学院', '淬炼商学院', '财务管理', 106917, '2022级中本29班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (553, '重庆移通学院', '淬炼商学院', '财务管理', 108569, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (554, '重庆移通学院', '淬炼商学院', '财务管理', 108570, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (555, '重庆移通学院', '淬炼商学院', '财务管理', 108571, '2022级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (556, '重庆移通学院', '淬炼商学院', '财务管理', 108572, '2022级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (557, '重庆移通学院', '淬炼商学院', '财务管理', 108573, '2022级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (558, '重庆移通学院', '淬炼商学院', '财务管理', 108574, '2022级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (559, '重庆移通学院', '淬炼商学院', '财务管理', 108575, '2022级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (560, '重庆移通学院', '淬炼商学院', '财务管理', 108576, '2022级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (561, '重庆移通学院', '淬炼商学院', '财务管理', 108577, '2022级专升本9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (562, '重庆移通学院', '淬炼商学院', '财务管理', 108578, '2022级专升本10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (563, '重庆移通学院', '淬炼商学院', '财务管理', 108579, '2022级专升本11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (564, '重庆移通学院', '淬炼商学院', '财务管理', 108580, '2022级专升本12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (565, '重庆移通学院', '淬炼商学院', '财务管理', 108581, '2022级专升本13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (566, '重庆移通学院', '淬炼商学院', '财务管理', 108582, '2022级专升本14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (567, '重庆移通学院', '淬炼商学院', '工商管理', 41931, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (568, '重庆移通学院', '淬炼商学院', '工商管理', 41932, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (569, '重庆移通学院', '淬炼商学院', '工商管理', 41933, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (570, '重庆移通学院', '淬炼商学院', '工商管理', 41934, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (571, '重庆移通学院', '淬炼商学院', '工商管理', 41935, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (572, '重庆移通学院', '淬炼商学院', '工商管理', 41936, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (573, '重庆移通学院', '淬炼商学院', '工商管理', 41937, '2019级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (574, '重庆移通学院', '淬炼商学院', '工商管理', 41938, '2019级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (575, '重庆移通学院', '淬炼商学院', '工商管理', 41939, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (576, '重庆移通学院', '淬炼商学院', '工商管理', 41940, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (577, '重庆移通学院', '淬炼商学院', '工商管理', 41941, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (578, '重庆移通学院', '淬炼商学院', '工商管理', 41942, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (579, '重庆移通学院', '淬炼商学院', '工商管理', 41943, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (580, '重庆移通学院', '淬炼商学院', '工商管理', 41944, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (581, '重庆移通学院', '淬炼商学院', '工商管理', 41945, '2020级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (582, '重庆移通学院', '淬炼商学院', '工商管理', 41946, '2020级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (583, '重庆移通学院', '淬炼商学院', '工商管理', 41947, '2020级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (584, '重庆移通学院', '淬炼商学院', '工商管理', 41948, '2020级两年制1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (585, '重庆移通学院', '淬炼商学院', '工商管理', 41949, '2020级两年制2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (586, '重庆移通学院', '淬炼商学院', '工商管理', 41950, '2020级两年制3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (587, '重庆移通学院', '淬炼商学院', '工商管理', 45801, '2019级国际班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (588, '重庆移通学院', '淬炼商学院', '工商管理', 94860, '2021级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (589, '重庆移通学院', '淬炼商学院', '工商管理', 94861, '2021级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (590, '重庆移通学院', '淬炼商学院', '工商管理', 94862, '2021级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (591, '重庆移通学院', '淬炼商学院', '工商管理', 94863, '2021级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (592, '重庆移通学院', '淬炼商学院', '工商管理', 94864, '2021级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (593, '重庆移通学院', '淬炼商学院', '工商管理', 94865, '2021级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (594, '重庆移通学院', '淬炼商学院', '工商管理', 94866, '2021级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (595, '重庆移通学院', '淬炼商学院', '工商管理', 94867, '2021级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (596, '重庆移通学院', '淬炼商学院', '工商管理', 94868, '2021级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (597, '重庆移通学院', '淬炼商学院', '工商管理', 94869, '2021级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (598, '重庆移通学院', '淬炼商学院', '工商管理', 94870, '2021级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (599, '重庆移通学院', '淬炼商学院', '工商管理', 94871, '2021级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (600, '重庆移通学院', '淬炼商学院', '工商管理', 94872, '2021级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (601, '重庆移通学院', '淬炼商学院', '工商管理', 94873, '2021级14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (602, '重庆移通学院', '淬炼商学院', '工商管理', 94875, '2021级15班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (603, '重庆移通学院', '淬炼商学院', '工商管理', 94877, '2021级16班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (604, '重庆移通学院', '淬炼商学院', '工商管理', 94878, '2021级17班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (605, '重庆移通学院', '淬炼商学院', '工商管理', 94879, '2021级18班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (606, '重庆移通学院', '淬炼商学院', '工商管理', 94880, '2021级19班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (607, '重庆移通学院', '淬炼商学院', '工商管理', 94882, '2021级20班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (608, '重庆移通学院', '淬炼商学院', '工商管理', 94884, '2021级21班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (609, '重庆移通学院', '淬炼商学院', '工商管理', 94885, '2021级22班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (610, '重庆移通学院', '淬炼商学院', '工商管理', 94886, '2021级23班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (611, '重庆移通学院', '淬炼商学院', '工商管理', 94887, '2021级24班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (612, '重庆移通学院', '淬炼商学院', '工商管理', 94889, '2021级25班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (613, '重庆移通学院', '淬炼商学院', '工商管理', 94890, '2021级26班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (614, '重庆移通学院', '淬炼商学院', '工商管理', 94891, '2021级27班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (615, '重庆移通学院', '淬炼商学院', '工商管理', 94892, '2021级28班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (616, '重庆移通学院', '淬炼商学院', '工商管理', 94893, '2021级29班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (617, '重庆移通学院', '淬炼商学院', '工商管理', 94894, '2021级30班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (618, '重庆移通学院', '淬炼商学院', '工商管理', 94898, '2021级32班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (619, '重庆移通学院', '淬炼商学院', '工商管理', 95087, '2021级本硕连读1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (620, '重庆移通学院', '淬炼商学院', '工商管理', 97140, '2021级两年制1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (621, '重庆移通学院', '淬炼商学院', '工商管理', 97141, '2021级两年制2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (622, '重庆移通学院', '淬炼商学院', '工商管理', 97142, '2021级两年制3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (623, '重庆移通学院', '淬炼商学院', '工商管理', 97143, '2021级两年制4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (624, '重庆移通学院', '淬炼商学院', '工商管理', 97144, '2021级两年制5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (625, '重庆移通学院', '淬炼商学院', '工商管理', 97145, '2021级两年制6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (626, '重庆移通学院', '淬炼商学院', '工商管理', 106857, '2022级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (627, '重庆移通学院', '淬炼商学院', '工商管理', 106858, '2022级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (628, '重庆移通学院', '淬炼商学院', '工商管理', 106859, '2022级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (629, '重庆移通学院', '淬炼商学院', '工商管理', 106860, '2022级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (630, '重庆移通学院', '淬炼商学院', '工商管理', 106861, '2022级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (631, '重庆移通学院', '淬炼商学院', '工商管理', 106862, '2022级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (632, '重庆移通学院', '淬炼商学院', '工商管理', 106863, '2022级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (633, '重庆移通学院', '淬炼商学院', '工商管理', 106864, '2022级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (634, '重庆移通学院', '淬炼商学院', '工商管理', 106865, '2022级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (635, '重庆移通学院', '淬炼商学院', '工商管理', 106866, '2022级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (636, '重庆移通学院', '淬炼商学院', '工商管理', 106867, '2022级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (637, '重庆移通学院', '淬炼商学院', '工商管理', 106868, '2022级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (638, '重庆移通学院', '淬炼商学院', '工商管理', 106869, '2022级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (639, '重庆移通学院', '淬炼商学院', '工商管理', 106870, '2022级14班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (640, '重庆移通学院', '淬炼商学院', '工商管理', 106871, '2022级15班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (641, '重庆移通学院', '淬炼商学院', '工商管理', 106872, '2022级16班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (642, '重庆移通学院', '淬炼商学院', '工商管理', 106874, '2022级17班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (643, '重庆移通学院', '淬炼商学院', '工商管理', 106875, '2022级18班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (644, '重庆移通学院', '淬炼商学院', '工商管理', 106878, '2022级19班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (645, '重庆移通学院', '淬炼商学院', '工商管理', 106880, '2022级20班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (646, '重庆移通学院', '淬炼商学院', '工商管理', 106884, '2022级21班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (647, '重庆移通学院', '淬炼商学院', '工商管理', 106885, '2022级22班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (648, '重庆移通学院', '淬炼商学院', '工商管理', 106886, '2022级23班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (649, '重庆移通学院', '淬炼商学院', '工商管理', 106892, '2022级24班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (650, '重庆移通学院', '淬炼商学院', '工商管理', 106897, '2022级25班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (651, '重庆移通学院', '淬炼商学院', '工商管理', 106899, '2022级26班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (652, '重庆移通学院', '淬炼商学院', '工商管理', 108538, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (653, '重庆移通学院', '淬炼商学院', '工商管理', 108539, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (654, '重庆移通学院', '淬炼商学院', '工商管理', 108540, '2022级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (655, '重庆移通学院', '淬炼商学院', '工商管理', 108541, '2022级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (656, '重庆移通学院', '淬炼商学院', '工商管理', 108542, '2022级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (657, '重庆移通学院', '淬炼商学院', '工商管理', 108543, '2022级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (658, '重庆移通学院', '淬炼商学院', '工商管理', 108544, '2022级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (659, '重庆移通学院', '淬炼商学院', '工商管理', 108545, '2022级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (660, '重庆移通学院', '淬炼商学院', '工商管理', 108547, '2022级专升本9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (661, '重庆移通学院', '淬炼商学院', '工商管理', 108548, '2022级专升本10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (662, '重庆移通学院', '淬炼商学院', '工商管理', 116424, '2022级国际班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (663, '重庆移通学院', '淬炼商学院', '工商管理', 94895, '2021级31班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (664, '重庆移通学院', '淬炼商学院', '市场营销', 41954, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (665, '重庆移通学院', '淬炼商学院', '市场营销', 41955, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (666, '重庆移通学院', '淬炼商学院', '市场营销', 41956, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (667, '重庆移通学院', '淬炼商学院', '市场营销', 41957, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (668, '重庆移通学院', '淬炼商学院', '市场营销', 41958, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (669, '重庆移通学院', '淬炼商学院', '市场营销', 41959, '2020级两年制1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (670, '重庆移通学院', '淬炼商学院', '市场营销', 41960, '2020级两年制2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (671, '重庆移通学院', '淬炼商学院', '市场营销', 97146, '2021级两年制1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (672, '重庆移通学院', '淬炼商学院', '市场营销', 97147, '2021级两年制2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (673, '重庆移通学院', '淬炼商学院', '市场营销', 108549, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (674, '重庆移通学院', '淬炼商学院', '市场营销', 108550, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (675, '重庆移通学院', '淬炼商学院', '市场营销', 108551, '2022级专升本3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (676, '重庆移通学院', '淬炼商学院', '市场营销', 108552, '2022级专升本4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (677, '重庆移通学院', '淬炼商学院', '市场营销', 108553, '2022级专升本5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (678, '重庆移通学院', '淬炼商学院', '市场营销', 108554, '2022级专升本6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (679, '重庆移通学院', '淬炼商学院', '市场营销', 108555, '2022级专升本7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (680, '重庆移通学院', '淬炼商学院', '市场营销', 108556, '2022级专升本8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (681, '重庆移通学院', '淬炼商学院', '市场营销', 108557, '2022级专升本9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (682, '重庆移通学院', '淬炼商学院', '市场营销', 108558, '2022级专升本10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (683, '重庆移通学院', '淬炼商学院', '广播电视编导', 45805, '2020级国际班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (684, '重庆移通学院', '淬炼商学院', '广播电视编导', 46596, '2019级国际班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (685, '重庆移通学院', '淬炼商学院', '数字媒体艺术', 45806, '2020级国际班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (686, '重庆移通学院', '淬炼商学院', '数字媒体艺术', 46606, '2019级国际班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (687, '重庆移通学院', '淬炼商学院', '国际部', 97166, '2021级国际班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (688, '重庆移通学院', '外国语学院', '英语', 42090, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (689, '重庆移通学院', '外国语学院', '英语', 42091, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (690, '重庆移通学院', '外国语学院', '英语', 42092, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (691, '重庆移通学院', '外国语学院', '英语', 42093, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (692, '重庆移通学院', '外国语学院', '英语', 42094, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (693, '重庆移通学院', '外国语学院', '英语', 42095, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (694, '重庆移通学院', '外国语学院', '英语', 42096, '2019级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (695, '重庆移通学院', '外国语学院', '英语', 42097, '2019级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (696, '重庆移通学院', '外国语学院', '英语', 42098, '2019级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (697, '重庆移通学院', '外国语学院', '英语', 42099, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (698, '重庆移通学院', '外国语学院', '英语', 42100, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (699, '重庆移通学院', '外国语学院', '英语', 42101, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (700, '重庆移通学院', '外国语学院', '英语', 42102, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (701, '重庆移通学院', '外国语学院', '英语', 42103, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (702, '重庆移通学院', '外国语学院', '英语', 42104, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (703, '重庆移通学院', '外国语学院', '英语', 42105, '2020级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (704, '重庆移通学院', '外国语学院', '英语', 42106, '2020级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (705, '重庆移通学院', '外国语学院', '英语', 42107, '2020级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (706, '重庆移通学院', '外国语学院', '英语', 42108, '2020级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (707, '重庆移通学院', '外国语学院', '英语', 48288, '2020级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (708, '重庆移通学院', '外国语学院', '英语', 95073, '2021级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (709, '重庆移通学院', '外国语学院', '英语', 95074, '2021级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (710, '重庆移通学院', '外国语学院', '英语', 95075, '2021级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (711, '重庆移通学院', '外国语学院', '英语', 95076, '2021级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (712, '重庆移通学院', '外国语学院', '英语', 95077, '2021级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (713, '重庆移通学院', '外国语学院', '英语', 95078, '2021级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (714, '重庆移通学院', '外国语学院', '英语', 95079, '2021级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (715, '重庆移通学院', '外国语学院', '英语', 95080, '2021级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (716, '重庆移通学院', '外国语学院', '英语', 95081, '2021级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (717, '重庆移通学院', '外国语学院', '英语', 95083, '2021级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (718, '重庆移通学院', '外国语学院', '英语', 95084, '2021级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (719, '重庆移通学院', '外国语学院', '英语', 95086, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (720, '重庆移通学院', '外国语学院', '英语', 108622, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (721, '重庆移通学院', '外国语学院', '英语', 108623, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (722, '重庆移通学院', '外国语学院', '英语', 111169, '2022级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (723, '重庆移通学院', '外国语学院', '英语', 111170, '2022级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (724, '重庆移通学院', '外国语学院', '英语', 111171, '2022级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (725, '重庆移通学院', '外国语学院', '英语', 111172, '2022级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (726, '重庆移通学院', '外国语学院', '英语', 111173, '2022级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (727, '重庆移通学院', '外国语学院', '英语', 111174, '2022级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (728, '重庆移通学院', '外国语学院', '英语', 111175, '2022级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (729, '重庆移通学院', '外国语学院', '英语', 111176, '2022级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (730, '重庆移通学院', '外国语学院', '英语', 111177, '2022级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (731, '重庆移通学院', '外国语学院', '英语', 111178, '2022级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (732, '重庆移通学院', '外国语学院', '英语', 111179, '2022级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (733, '重庆移通学院', '外国语学院', '英语', 111180, '2022级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (734, '重庆移通学院', '外国语学院', '英语', 111181, '2022级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (735, '重庆移通学院', '外国语学院', '德语', 42090, '2019级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (736, '重庆移通学院', '外国语学院', '德语', 42091, '2019级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (737, '重庆移通学院', '外国语学院', '德语', 42092, '2019级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (738, '重庆移通学院', '外国语学院', '德语', 42093, '2019级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (739, '重庆移通学院', '外国语学院', '德语', 42094, '2019级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (740, '重庆移通学院', '外国语学院', '德语', 42095, '2019级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (741, '重庆移通学院', '外国语学院', '德语', 42096, '2019级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (742, '重庆移通学院', '外国语学院', '德语', 42097, '2019级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (743, '重庆移通学院', '外国语学院', '德语', 42098, '2019级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (744, '重庆移通学院', '外国语学院', '德语', 42099, '2020级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (745, '重庆移通学院', '外国语学院', '德语', 42100, '2020级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (746, '重庆移通学院', '外国语学院', '德语', 42101, '2020级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (747, '重庆移通学院', '外国语学院', '德语', 42102, '2020级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (748, '重庆移通学院', '外国语学院', '德语', 42103, '2020级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (749, '重庆移通学院', '外国语学院', '德语', 42104, '2020级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (750, '重庆移通学院', '外国语学院', '德语', 42105, '2020级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (751, '重庆移通学院', '外国语学院', '德语', 42106, '2020级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (752, '重庆移通学院', '外国语学院', '德语', 42107, '2020级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (753, '重庆移通学院', '外国语学院', '德语', 42108, '2020级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (754, '重庆移通学院', '外国语学院', '德语', 48288, '2020级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (755, '重庆移通学院', '外国语学院', '德语', 95073, '2021级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (756, '重庆移通学院', '外国语学院', '德语', 95074, '2021级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (757, '重庆移通学院', '外国语学院', '德语', 95075, '2021级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (758, '重庆移通学院', '外国语学院', '德语', 95076, '2021级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (759, '重庆移通学院', '外国语学院', '德语', 95077, '2021级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (760, '重庆移通学院', '外国语学院', '德语', 95078, '2021级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (761, '重庆移通学院', '外国语学院', '德语', 95079, '2021级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (762, '重庆移通学院', '外国语学院', '德语', 95080, '2021级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (763, '重庆移通学院', '外国语学院', '德语', 95081, '2021级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (764, '重庆移通学院', '外国语学院', '德语', 95083, '2021级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (765, '重庆移通学院', '外国语学院', '德语', 95084, '2021级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (766, '重庆移通学院', '外国语学院', '德语', 95086, '2021级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (767, '重庆移通学院', '外国语学院', '德语', 108622, '2022级专升本1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (768, '重庆移通学院', '外国语学院', '德语', 108623, '2022级专升本2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (769, '重庆移通学院', '外国语学院', '德语', 111169, '2022级1班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (770, '重庆移通学院', '外国语学院', '德语', 111170, '2022级2班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (771, '重庆移通学院', '外国语学院', '德语', 111171, '2022级3班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (772, '重庆移通学院', '外国语学院', '德语', 111172, '2022级4班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (773, '重庆移通学院', '外国语学院', '德语', 111173, '2022级5班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (774, '重庆移通学院', '外国语学院', '德语', 111174, '2022级6班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (775, '重庆移通学院', '外国语学院', '德语', 111175, '2022级7班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (776, '重庆移通学院', '外国语学院', '德语', 111176, '2022级8班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (777, '重庆移通学院', '外国语学院', '德语', 111177, '2022级9班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (778, '重庆移通学院', '外国语学院', '德语', 111178, '2022级10班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (779, '重庆移通学院', '外国语学院', '德语', 111179, '2022级11班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (780, '重庆移通学院', '外国语学院', '德语', 111180, '2022级12班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (781, '重庆移通学院', '外国语学院', '德语', 111181, '2022级13班', 'Alaskaboo', '2022-11-17 21:58:55', 0);
INSERT INTO `t_clazz` VALUES (782, NULL, NULL, NULL, NULL, NULL, NULL, '2022-11-17 21:58:55', 0);

-- ----------------------------
-- Table structure for t_clazz_student
-- ----------------------------
DROP TABLE IF EXISTS `t_clazz_student`;
CREATE TABLE `t_clazz_student`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `class_id` bigint NOT NULL COMMENT '班级id',
  `student_id` bigint NOT NULL COMMENT '学号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 106 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_clazz_student
-- ----------------------------
INSERT INTO `t_clazz_student` VALUES (92, 309, 1);
INSERT INTO `t_clazz_student` VALUES (93, 309, 2);
INSERT INTO `t_clazz_student` VALUES (94, 309, 3);
INSERT INTO `t_clazz_student` VALUES (95, 309, 4);
INSERT INTO `t_clazz_student` VALUES (96, 309, 5);
INSERT INTO `t_clazz_student` VALUES (97, 309, 6);
INSERT INTO `t_clazz_student` VALUES (98, 309, 7);
INSERT INTO `t_clazz_student` VALUES (99, 309, 8);
INSERT INTO `t_clazz_student` VALUES (100, 309, 10);
INSERT INTO `t_clazz_student` VALUES (101, 309, 11);
INSERT INTO `t_clazz_student` VALUES (102, 309, 9);
INSERT INTO `t_clazz_student` VALUES (103, 309, 12);
INSERT INTO `t_clazz_student` VALUES (104, 309, 13);
INSERT INTO `t_clazz_student` VALUES (105, 309, 27);

-- ----------------------------
-- Table structure for t_clazz_teacher
-- ----------------------------
DROP TABLE IF EXISTS `t_clazz_teacher`;
CREATE TABLE `t_clazz_teacher`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `teacher_id` bigint NOT NULL COMMENT '教师id',
  `class_id` bigint NOT NULL COMMENT '班级id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '教师班级中间表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_clazz_teacher
-- ----------------------------
INSERT INTO `t_clazz_teacher` VALUES (5, 1, 309);
INSERT INTO `t_clazz_teacher` VALUES (12, 1, 312);
INSERT INTO `t_clazz_teacher` VALUES (13, 1, 313);
INSERT INTO `t_clazz_teacher` VALUES (14, 1, 314);
INSERT INTO `t_clazz_teacher` VALUES (15, 1, 311);
INSERT INTO `t_clazz_teacher` VALUES (16, 2, 308);
INSERT INTO `t_clazz_teacher` VALUES (17, 2, 307);
INSERT INTO `t_clazz_teacher` VALUES (18, 2, 306);

-- ----------------------------
-- Table structure for t_file
-- ----------------------------
DROP TABLE IF EXISTS `t_file`;
CREATE TABLE `t_file`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `uuid_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件uuid名字',
  `old_filename` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '真实老文件名',
  `new_filename` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '新文件名',
  `size` bigint NULL DEFAULT NULL COMMENT '文件大小',
  `type` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件类型',
  `path` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路径',
  `is_show` int NULL DEFAULT 0 COMMENT '是否可见',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '上传备注',
  `upload_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `del_flag` int NULL DEFAULT 0 COMMENT '删除标志（0代表未删除，1代表已删除）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_file
-- ----------------------------
INSERT INTO `t_file` VALUES (1, '0a57e3df-9613-4b0b-8db7-0b3e16cbeb28', 'mmexport1639122861713.jpg', '0a57e3df-9613-4b0b-8db7-0b3e16cbeb28.jpg', 306608, 'jpg', 'https://qny.alaskaboo.cn/0a57e3df-9613-4b0b-8db7-0b3e16cbeb28.jpg', 0, '', '2022-11-20 13:37:02', 0);
INSERT INTO `t_file` VALUES (2, '5404f12f-52ed-4ace-9bc3-ba2ae70bee01', '697cf6ded188b936.jpg', '5404f12f-52ed-4ace-9bc3-ba2ae70bee01.jpg', 969295, 'jpg', 'https://qny.alaskaboo.cn/5404f12f-52ed-4ace-9bc3-ba2ae70bee01.jpg', 0, '', '2022-11-20 13:38:13', 0);

-- ----------------------------
-- Table structure for t_file_upload
-- ----------------------------
DROP TABLE IF EXISTS `t_file_upload`;
CREATE TABLE `t_file_upload`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `clazz_name` int NULL DEFAULT NULL COMMENT '上传班级名',
  `uuid_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件uuid名字',
  `file_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件分类',
  `old_filename` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '真实老文件名',
  `size` bigint NULL DEFAULT NULL COMMENT '文件大小',
  `type` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件类型',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路径',
  `is_show` int NULL DEFAULT 0 COMMENT '是否可见',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '上传备注',
  `upload_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `del_flag` int NULL DEFAULT 0 COMMENT '删除标志（0代表未删除，1代表已删除）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '班级普通文件上传' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_file_upload
-- ----------------------------
INSERT INTO `t_file_upload` VALUES (1, 42000, '09946237-11f4-4dfe-b41d-61a8cbce2828.jpg', '证书', '三创赛.jpg', 969295, 'jpg', 'https://qny.alaskaboo.cn/09946237-11f4-4dfe-b41d-61a8cbce2820.jpg', 0, '2020211899+蔡奎先+证书', '2023-04-14 16:00:03', 0);
INSERT INTO `t_file_upload` VALUES (2, 42000, '17afd768-ba64-414d-9d1f-53903b91b88b.jpg', '青年大学习', '8729F0391A78BBA081D526FA50D5A5F1.jpg', 275221, 'jpg', 'https://qny.alaskaboo.cn/17afd768-ba64-414d-9d1f-53903b91b88b.jpg', 0, '2020211932+黎鑫+青年大学习', '2023-04-14 16:02:35', 0);
INSERT INTO `t_file_upload` VALUES (3, 42000, '8a270d6b-f82d-4ae6-be8d-f8ed6cb83c13.jpg', '寝室签到', 'DEAA636748DAB8AEBF47FB14CBEBC98C.jpg', 252470, 'jpg', 'https://qny.alaskaboo.cn/8a270d6b-f82d-4ae6-be8d-f8ed6cb83c13.jpg', 0, '2020211940+雷荣科+寝室签到', '2023-04-14 16:05:48', 0);
INSERT INTO `t_file_upload` VALUES (4, 42000, '09946237-11f4-4dfe-b41d-61a8cbce2821.jpg', '证书', '三创赛.jpg', 969295, 'jpg', 'https://qny.alaskaboo.cn/09946237-11f4-4dfe-b41d-61a8cbce2820.jpg', 0, '2020211892+蔡奎先+证书', '2023-04-14 16:00:03', 0);
INSERT INTO `t_file_upload` VALUES (5, 42000, '17afd768-ba64-414d-9d1f-53903b91b89b.jpg', '青年大学习', '8729F0391A78BBA081D526FA50D5A5F2.jpg', 275221, 'jpg', 'https://qny.alaskaboo.cn/17afd768-ba64-414d-9d1f-53903b91b88b.jpg', 0, '2020211933+黎鑫+青年大学习', '2023-04-14 16:02:35', 0);
INSERT INTO `t_file_upload` VALUES (6, 42000, '8a270d6b-f82d-4ae6-be8d-f8ed6cb83c14.jpg', '寝室签到', 'DEAA636748DAB8AEBF47FB14CBEBC99C.jpg', 252470, 'jpg', 'https://qny.alaskaboo.cn/8a270d6b-f82d-4ae6-be8d-f8ed6cb83c13.jpg', 0, '2020211941+雷荣科+寝室签到', '2023-04-14 16:05:48', 0);
INSERT INTO `t_file_upload` VALUES (7, 42000, '09946237-11f4-4dfe-b41d-61a8cbce2822.jpg', '证书', '三创赛.jpg', 969295, 'jpg', 'https://qny.alaskaboo.cn/09946237-11f4-4dfe-b41d-61a8cbce2820.jpg', 0, '2020211893+蔡奎先+证书', '2023-04-14 16:00:03', 0);
INSERT INTO `t_file_upload` VALUES (8, 42000, '17afd768-ba64-414d-9d1f-53903b91b90b.jpg', '青年大学习', '8729F0391A78BBA081D526FA50D5A5F3.jpg', 275221, 'jpg', 'https://qny.alaskaboo.cn/17afd768-ba64-414d-9d1f-53903b91b88b.jpg', 0, '2020211934+黎鑫+青年大学习', '2023-04-14 16:02:35', 0);
INSERT INTO `t_file_upload` VALUES (9, 42000, '8a270d6b-f82d-4ae6-be8d-f8ed6cb83c15.jpg', '寝室签到', 'DEAA636748DAB8AEBF47FB14CBEBC100C.jpg', 252470, 'jpg', 'https://qny.alaskaboo.cn/8a270d6b-f82d-4ae6-be8d-f8ed6cb83c13.jpg', 0, '2020211942+雷荣科+寝室签到', '2023-04-14 16:05:48', 0);
INSERT INTO `t_file_upload` VALUES (10, 42000, '09946237-11f4-4dfe-b41d-61a8cbce2823.jpg', '证书', '三创赛.jpg', 969295, 'jpg', 'https://qny.alaskaboo.cn/09946237-11f4-4dfe-b41d-61a8cbce2820.jpg', 0, '2020211894+蔡奎先+证书', '2023-04-14 16:00:03', 0);
INSERT INTO `t_file_upload` VALUES (11, 42000, '17afd768-ba64-414d-9d1f-53903b91b91b.jpg', '青年大学习', '8729F0391A78BBA081D526FA50D5A5F4.jpg', 275221, 'jpg', 'https://qny.alaskaboo.cn/17afd768-ba64-414d-9d1f-53903b91b88b.jpg', 0, '2020211935+黎鑫+青年大学习', '2023-04-14 16:02:35', 0);
INSERT INTO `t_file_upload` VALUES (12, 42000, '8a270d6b-f82d-4ae6-be8d-f8ed6cb83c16.jpg', '寝室签到', 'DEAA636748DAB8AEBF47FB14CBEBC101C.jpg', 252470, 'jpg', 'https://qny.alaskaboo.cn/8a270d6b-f82d-4ae6-be8d-f8ed6cb83c13.jpg', 0, '2020211943+雷荣科+寝室签到', '2023-04-14 16:05:48', 0);
INSERT INTO `t_file_upload` VALUES (13, 42000, '09946237-11f4-4dfe-b41d-61a8cbce2824.jpg', '证书', '三创赛.jpg', 969295, 'jpg', 'https://qny.alaskaboo.cn/09946237-11f4-4dfe-b41d-61a8cbce2820.jpg', 0, '2020211895+蔡奎先+证书', '2023-04-14 16:00:03', 0);
INSERT INTO `t_file_upload` VALUES (14, 42000, '17afd768-ba64-414d-9d1f-53903b91b92b.jpg', '青年大学习', '8729F0391A78BBA081D526FA50D5A5F5.jpg', 275221, 'jpg', 'https://qny.alaskaboo.cn/17afd768-ba64-414d-9d1f-53903b91b88b.jpg', 0, '2020211936+黎鑫+青年大学习', '2023-04-14 16:02:35', 0);
INSERT INTO `t_file_upload` VALUES (15, 42000, '8a270d6b-f82d-4ae6-be8d-f8ed6cb83c17.jpg', '寝室签到', 'DEAA636748DAB8AEBF47FB14CBEBC102C.jpg', 252470, 'jpg', 'https://qny.alaskaboo.cn/8a270d6b-f82d-4ae6-be8d-f8ed6cb83c13.jpg', 0, '2020211944+雷荣科+寝室签到', '2023-04-14 16:05:48', 0);
INSERT INTO `t_file_upload` VALUES (16, 42000, '09946237-11f4-4dfe-b41d-61a8cbce2825.jpg', '证书', '三创赛.jpg', 969295, 'jpg', 'https://qny.alaskaboo.cn/09946237-11f4-4dfe-b41d-61a8cbce2820.jpg', 0, '2020211896+蔡奎先+证书', '2023-04-14 16:00:03', 0);
INSERT INTO `t_file_upload` VALUES (17, 42000, '17afd768-ba64-414d-9d1f-53903b91b93b.jpg', '青年大学习', '8729F0391A78BBA081D526FA50D5A5F6.jpg', 275221, 'jpg', 'https://qny.alaskaboo.cn/17afd768-ba64-414d-9d1f-53903b91b88b.jpg', 0, '2020211937+黎鑫+青年大学习', '2023-04-14 16:02:35', 0);
INSERT INTO `t_file_upload` VALUES (18, 42000, '8a270d6b-f82d-4ae6-be8d-f8ed6cb83c18.jpg', '寝室签到', 'DEAA636748DAB8AEBF47FB14CBEBC103C.jpg', 252470, 'jpg', 'https://qny.alaskaboo.cn/8a270d6b-f82d-4ae6-be8d-f8ed6cb83c13.jpg', 0, '2020211945+雷荣科+寝室签到', '2023-04-14 16:05:48', 0);
INSERT INTO `t_file_upload` VALUES (19, 42000, '09946237-11f4-4dfe-b41d-61a8cbce2826.jpg', '证书', '三创赛.jpg', 969295, 'jpg', 'https://qny.alaskaboo.cn/09946237-11f4-4dfe-b41d-61a8cbce2820.jpg', 0, '2020211897+蔡奎先+证书', '2023-04-14 16:00:03', 0);
INSERT INTO `t_file_upload` VALUES (20, 42000, '17afd768-ba64-414d-9d1f-53903b91b94b.jpg', '青年大学习', '8729F0391A78BBA081D526FA50D5A5F7.jpg', 275221, 'jpg', 'https://qny.alaskaboo.cn/17afd768-ba64-414d-9d1f-53903b91b88b.jpg', 0, '2020211938+黎鑫+青年大学习', '2023-04-14 16:02:35', 0);
INSERT INTO `t_file_upload` VALUES (21, 42000, '8a270d6b-f82d-4ae6-be8d-f8ed6cb83c19.jpg', '寝室签到', 'DEAA636748DAB8AEBF47FB14CBEBC104C.jpg', 252470, 'jpg', 'https://qny.alaskaboo.cn/8a270d6b-f82d-4ae6-be8d-f8ed6cb83c13.jpg', 0, '2020211946+雷荣科+寝室签到', '2023-04-14 16:05:48', 0);
INSERT INTO `t_file_upload` VALUES (22, 42000, '09946237-11f4-4dfe-b41d-61a8cbce2827.jpg', '证书', '三创赛.jpg', 969295, 'jpg', 'https://qny.alaskaboo.cn/09946237-11f4-4dfe-b41d-61a8cbce2820.jpg', 0, '2020211898+蔡奎先+证书', '2023-04-14 16:00:03', 0);
INSERT INTO `t_file_upload` VALUES (23, 42000, '17afd768-ba64-414d-9d1f-53903b91b95b.jpg', '青年大学习', '8729F0391A78BBA081D526FA50D5A5F8.jpg', 275221, 'jpg', 'https://qny.alaskaboo.cn/17afd768-ba64-414d-9d1f-53903b91b88b.jpg', 0, '2020211939+黎鑫+青年大学习', '2023-04-14 16:02:35', 0);
INSERT INTO `t_file_upload` VALUES (24, 42000, '8a270d6b-f82d-4ae6-be8d-f8ed6cb83c20.jpg', '寝室签到', 'DEAA636748DAB8AEBF47FB14CBEBC105C.jpg', 252470, 'jpg', 'https://qny.alaskaboo.cn/8a270d6b-f82d-4ae6-be8d-f8ed6cb83c13.jpg', 0, '2020211947+雷荣科+寝室签到', '2023-04-14 16:05:48', 0);
INSERT INTO `t_file_upload` VALUES (25, 42000, '09946237-11f4-4dfe-b41d-61a8cbce2828.jpg', '证书', '三创赛.jpg', 969295, 'jpg', 'https://qny.alaskaboo.cn/09946237-11f4-4dfe-b41d-61a8cbce2820.jpg', 0, '2020211899+蔡奎先+证书', '2023-04-14 16:00:03', 0);
INSERT INTO `t_file_upload` VALUES (26, 42000, '17afd768-ba64-414d-9d1f-53903b91b96b.jpg', '青年大学习', '8729F0391A78BBA081D526FA50D5A5F9.jpg', 275221, 'jpg', 'https://qny.alaskaboo.cn/17afd768-ba64-414d-9d1f-53903b91b88b.jpg', 0, '2020211940+黎鑫+青年大学习', '2023-04-14 16:02:35', 0);
INSERT INTO `t_file_upload` VALUES (27, 42000, '8a270d6b-f82d-4ae6-be8d-f8ed6cb83c21.jpg', '寝室签到', 'DEAA636748DAB8AEBF47FB14CBEBC106C.jpg', 252470, 'jpg', 'https://qny.alaskaboo.cn/8a270d6b-f82d-4ae6-be8d-f8ed6cb83c13.jpg', 0, '2020211948+雷荣科+寝室签到', '2023-04-14 16:05:48', 0);

-- ----------------------------
-- Table structure for t_honor
-- ----------------------------
DROP TABLE IF EXISTS `t_honor`;
CREATE TABLE `t_honor`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `award` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '奖项名',
  `award_category` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '获奖类别',
  `award_level` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '获奖等级',
  `award_score` double NULL DEFAULT NULL COMMENT '获奖分值',
  `award_time` date NULL DEFAULT NULL COMMENT '获奖时间',
  `upload_time` datetime NULL DEFAULT NULL COMMENT '上传时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '是否删除',
  `is_show` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '是否审核',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_honor
-- ----------------------------
INSERT INTO `t_honor` VALUES (1, '辩论赛', '校级', '一等奖', 5, '2021-08-27', '2022-11-20 13:35:56', '2022-12-15 10:17:18', '0', '0');
INSERT INTO `t_honor` VALUES (2, '三创赛', '校级', '三等奖', 3, '2022-06-01', '2022-11-20 13:37:49', NULL, '0', '0');

-- ----------------------------
-- Table structure for t_honor_file
-- ----------------------------
DROP TABLE IF EXISTS `t_honor_file`;
CREATE TABLE `t_honor_file`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `honor_id` bigint NOT NULL COMMENT '文件夹id',
  `file_id` bigint NOT NULL COMMENT '文件id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_honor_file
-- ----------------------------
INSERT INTO `t_honor_file` VALUES (1, 1, 1);
INSERT INTO `t_honor_file` VALUES (2, 2, 2);

-- ----------------------------
-- Table structure for t_honor_student
-- ----------------------------
DROP TABLE IF EXISTS `t_honor_student`;
CREATE TABLE `t_honor_student`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `honor_id` bigint NOT NULL COMMENT '文件夹id',
  `student_id` bigint NOT NULL COMMENT '文件id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_honor_student
-- ----------------------------
INSERT INTO `t_honor_student` VALUES (1, 1, 3);
INSERT INTO `t_honor_student` VALUES (2, 2, 3);

-- ----------------------------
-- Table structure for t_honor_template
-- ----------------------------
DROP TABLE IF EXISTS `t_honor_template`;
CREATE TABLE `t_honor_template`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `award_category` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '获奖类别',
  `award_level` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '获奖等级',
  `award_score` double NULL DEFAULT NULL COMMENT '获奖分值',
  `create_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_honor_template
-- ----------------------------
INSERT INTO `t_honor_template` VALUES (1, '国家级', '一等奖', 11, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (2, '国家级', '二等奖', 10, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (3, '国家级', '三等奖', 9, NULL, '2022-10-20 20:42:57', NULL, '0');
INSERT INTO `t_honor_template` VALUES (4, '国家级', '优秀奖', 8, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (5, '省级', '一等奖', 8, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (6, '省级', '二等奖', 7, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (7, '省级', '三等奖', 6, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (8, '省级', '优秀奖', 5, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (9, '市级', '一等奖', 5, '', NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (10, '市级', '二等奖', 4, '', NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (11, '市级', '三等奖', 3, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (12, '市级', '优秀奖', 2, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (13, '区级', '一等奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (14, '区级', '二等奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (15, '区级', '三等奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (16, '区级', '优秀奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (17, '校级', '一等奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (18, '校级', '二等奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (19, '校级', '三等奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (20, '校级', '优秀奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (21, '院级', '一等奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (22, '院级', '二等奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (23, '院级', '三等奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (24, '院级', '优秀奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (25, '班级', '一等奖', 1, NULL, NULL, NULL, '0');
INSERT INTO `t_honor_template` VALUES (26, '班级', '一等奖', 0.6, 'null', '2022-10-27 19:44:46', NULL, '0');

-- ----------------------------
-- Table structure for t_info
-- ----------------------------
DROP TABLE IF EXISTS `t_info`;
CREATE TABLE `t_info`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `publish_tag` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '活动类型',
  `publish_title` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '活动题目',
  `textarea_value` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文本内容',
  `deadline` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '截止时间',
  `img_src` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片路径',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `del_flag` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '是否删除（默认是0，删除是1）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 46 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_info
-- ----------------------------
INSERT INTO `t_info` VALUES (38, '比赛通知', '运动会加油稿', ' 应学院运动会要求，全体同学为大数据运动健儿们写加油稿，请组宣委员收齐，明天下午17:00前交至办公室。具体见截图（必须手写+200字及以上）', '4.15', 'https://qny.alaskaboo.cn/b5832d99-1954-426d-87e6-d0fcae2e253d.运动会加油稿', '2023-04-12 19:01:56', '2132009', '0');
INSERT INTO `t_info` VALUES (39, '宿管通知', '网络出口优化暂停部分区域网络服务', '合川校区因网络出口优化暂停部分区域网络服务的通知\n2023-04-06 17:50发布人:宋秋霖发布单位 :网络与信息管理中心D合川校区因网络出口优化暂停部分区域网络服务的通知.docx (13.37KB) 下载] [查看主文档1\n切换控件阅读\n合川校区因网络出口优化暂停部分区域网络服务的通知\n校属各单位:因中国电信合川分公司承载我校宽带的出口设备流量较大,为更好保障合川校区用网需求，提升用网体验，电信公司将于2023年4月7日凌晨1点起，优化调整学校校园网出口中继,约持续1小时左右，届时学生宿舍区域、各书院功能区域、天空书院区域将暂停上网\n服务，请相关单位知悉并提前做好准备工作，调整结束后将尽快恢复网络服务，给大家造成的不便敬请谅解。\n特此通知!\n', '4.14', 'https://qny.alaskaboo.cn/80fddd2f-a539-49f6-8e0e-1fbac91197c4.网络出口优化暂停部分区域网络服务', '2023-04-12 19:45:56', '021101', '1');
INSERT INTO `t_info` VALUES (43, '学校通知', '本周安全提醒重点梳理', '1.防电信诈骗，不轻易转账，不接陌生电话，不相信天上掉馅饼，不轻易扫码泄漏个人信息。\n2.校园内外禁止酗酒，一经发现严肃处理。\n3.健康提醒，戴口罩，勤洗手，注意个人卫生。\n4.饮食安全，不要暴饮暴食，不要酗酒。\n5.异常上报，如果身体出现发热，咳嗽，长时间腹泻等症状请及时上报给辅导员。\n6.天气渐暖，外出骑行踏青注意交通安全，遵守规则。\n7.防溺水，不要私自下河游泳，安全第一原则。\n周日晚上11点前全员回寝，总之，安全第一！学校报警电话023-42872110，合阳派出所报警电话023-42822272，人民医院急救电话023-42738120。', '4.16', 'https://qny.alaskaboo.cn/22e378ab-33ba-4f4f-b655-1bcf1c5a8b8f.本周安全提醒重点梳理', '2023-04-15 12:21:39', '2132009', '0');
INSERT INTO `t_info` VALUES (44, '宿管通知', '打扫卫生', '打扫卫生', '19:00', NULL, '2023-04-15 16:08:50', NULL, '0');
INSERT INTO `t_info` VALUES (45, '学校通知', '就业帮扶', '【志与学公司2024届就业帮扶】\n      主要对学生进行一对一简历修改、专业指导面试等一系列就业帮扶，但仅限获得过助学金的同学，有意向的同学私聊我，只有3个名额。 ', '4.16', 'https://qny.alaskaboo.cn/281c8892-53d5-474a-a27b-dba45737a908.就业帮扶', '2023-04-15 16:47:30', '2132009', '0');

-- ----------------------------
-- Table structure for t_room_manager
-- ----------------------------
DROP TABLE IF EXISTS `t_room_manager`;
CREATE TABLE `t_room_manager`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '工号',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '姓名',
  `sex` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '性别',
  `identity` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师身份证号',
  `tel` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师电话',
  `bedroom` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '寝室',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像',
  `degree` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师学历',
  `del_flag` int NULL DEFAULT 0 COMMENT '删除标志（0代表未删除，1代表已删除）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '宿管表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_room_manager
-- ----------------------------
INSERT INTO `t_room_manager` VALUES (1, '021101', '郑兴伟', '女', '252222', '5646456374', '廊桥书院一号楼', 'https://qny.alaskaboo.cn/c7f018ba-5328-45df-8671-2852e68140b6.jpg', '高中', 1);
INSERT INTO `t_room_manager` VALUES (2, '021102', '李某某', '女', '25552', '5646456374', '廊桥书院二号楼', NULL, '高中', 0);
INSERT INTO `t_room_manager` VALUES (3, '021103', '谭某某', '女', '25552', '5646456374', '花果书院一号楼', NULL, '高中', 0);
INSERT INTO `t_room_manager` VALUES (4, '021104', '鲁某某', '女', '25552', '5646456374', '花果书院二号楼', NULL, '高中', 0);
INSERT INTO `t_room_manager` VALUES (5, '021105', '王某某', '女', '25552', '5646456374', '花果书院三号楼', NULL, '高中', 0);
INSERT INTO `t_room_manager` VALUES (6, '021106', '蔡某某', '女', '25552', '5646456374', '花果书院四号楼', NULL, '高中', 0);

-- ----------------------------
-- Table structure for t_student
-- ----------------------------
DROP TABLE IF EXISTS `t_student`;
CREATE TABLE `t_student`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `account` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学号',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '姓名',
  `identity` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '身份证号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户性别（1男，0女，2未知）',
  `bedroom` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '寝室',
  `teacher` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '辅导员',
  `email` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `tel` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  `parents_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '父母名',
  `parents_tel` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '父母电话',
  `avatar` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像',
  `del_flag` int NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`, `account`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '学生表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_student
-- ----------------------------
INSERT INTO `t_student` VALUES (1, '2020211898', '黄兰钞', '500231200103000', '男', '廊桥书院2号楼435', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://q1.qlogo.cn/g?b=qq&nk=2238428363&s=640', 0);
INSERT INTO `t_student` VALUES (2, '2020211891', '蔡奎先', '500231200103000', '男', '廊桥书院2号楼435', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://qny.alaskaboo.cn/56b21faa-c491-4fad-8a00-36f61108b43f.jpg', 0);
INSERT INTO `t_student` VALUES (3, '2020211932', '黎鑫', '500231200103000', '男', '廊桥书院2号楼435', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://qny.alaskaboo.cn/65e5f24d-42db-480c-8972-02dee11f4a8f.jpeg', 0);
INSERT INTO `t_student` VALUES (4, '2020211893', '秦唐雨洋', '500231200103000', '男', '廊桥书院2号楼435', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://q1.qlogo.cn/g?b=qq&nk=2051315164&s=640', 0);
INSERT INTO `t_student` VALUES (5, '2020211894', '曾文发', '500231200103000', '男', '廊桥书院2号楼435', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://q1.qlogo.cn/g?b=qq&nk=2833428363&s=640', 0);
INSERT INTO `t_student` VALUES (6, '2020211895', '柳睿', '500231200103000', '男', '廊桥书院2号楼435', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://q1.qlogo.cn/g?b=qq&nk=2833491063&s=640', 0);
INSERT INTO `t_student` VALUES (7, '2020211896', '吉磊', '500231200103000', '女', '廊桥书院2号楼439', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://q1.qlogo.cn/g?b=qq&nk=1223842863&s=640', 0);
INSERT INTO `t_student` VALUES (8, '2020211897', '鲁谭航', '500231200103000', '男', '廊桥书院2号楼439', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://q1.qlogo.cn/g?b=qq&nk=2228472062&s=640', 0);
INSERT INTO `t_student` VALUES (9, '2020211899', '沈亚博', '500231200103000', '男', '廊桥书院2号楼439', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://q1.qlogo.cn/g?b=qq&nk=122675263&s=640', 0);
INSERT INTO `t_student` VALUES (10, '2020211888', '张博俊', '500231200103000', '男', '廊桥书院2号楼439', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://q1.qlogo.cn/g?b=qq&nk=1226752614&s=640', 0);
INSERT INTO `t_student` VALUES (11, '2020211844', '罗伟', '500231200103000', '男', '廊桥书院2号楼439', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://q1.qlogo.cn/g?b=qq&nk=2284254614&s=640', 0);
INSERT INTO `t_student` VALUES (12, '2020211845', '江文兵', '500231200103000', '男', '廊桥书院2号楼439', '彭崇清', '2655555567@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=2984254614&s=640', 0);
INSERT INTO `t_student` VALUES (13, '2020211831', '罗桂松', '500231200103000', '男', '廊桥书院2号楼437', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=2984238614&s=640', 0);
INSERT INTO `t_student` VALUES (14, '2020211832', '蒋鑫平', '500231200103000', '男', '廊桥书院2号楼437', '彭崇清', '2655555556@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=2984238096&s=640', 0);
INSERT INTO `t_student` VALUES (15, '2020211830', '杜聿键', '500231200103000', '男', '廊桥书院2号楼437', '彭崇清', '2655555557@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=2984281096&s=640', 0);
INSERT INTO `t_student` VALUES (16, '2020211833', '杜瑞', '500231200103000', '女', '廊桥书院2号楼437', '彭崇清', '2655555558@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=5647281096&s=640', 0);
INSERT INTO `t_student` VALUES (17, '2020211834', '李强峰', '500231200103000', '男', '廊桥书院2号楼437', '彭崇清', '2655555559@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=564728096&s=640', 0);
INSERT INTO `t_student` VALUES (18, '2020211835', '毛桂林', '500231200103000', '男', '花果书院1号楼106', '彭崇清', '2655555560@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=564798096&s=640', 0);
INSERT INTO `t_student` VALUES (19, '2020211836', '沈宇辉', '500231200103000', '男', '花果书院1号楼106', '彭崇清', '2655555561@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=5647198096&s=640', 0);
INSERT INTO `t_student` VALUES (20, '2020211837', '李作峰', '500231200103000', '男', '花果书院1号楼106', '彭崇清', '2655555562@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=5647199996&s=640', 0);
INSERT INTO `t_student` VALUES (21, '2020211838', '范家洪', '500231200103000', '男', '花果书院1号楼106', '彭崇清', '2655555563@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=5647109636&s=640', 0);
INSERT INTO `t_student` VALUES (22, '2020211839', '周川', '500231200103000', '男', '花果书院1号楼106', '彭崇清', '2655555564@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=5646709636&s=640', 0);
INSERT INTO `t_student` VALUES (23, '2020211840', '尹佳璐', '500231200103000', '男', '花果书院1号楼106', '彭崇清', '2655555565@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=5646714736&s=640', 0);
INSERT INTO `t_student` VALUES (24, '2020211841', '刘倩倩', '500231200103000', '女', '花果书院1号楼108', '彭崇清', '2655555566@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=7643214736&s=640', 0);
INSERT INTO `t_student` VALUES (25, '2020211842', '贺博澜', '500231200103000', '男', '花果书院1号楼108', '彭崇清', '2655555567@qq.com', '123456789123', '小蔡', '123456789123', 'https://q1.qlogo.cn/g?b=qq&nk=764321476&s=640', 0);
INSERT INTO `t_student` VALUES (26, '2020211892', '程杨', '500231200103000', '男', '廊桥书院2号楼435', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://qny.alaskaboo.cn/01a1604b-3b3a-4854-aa81-929ec95b919f.jpg', 0);
INSERT INTO `t_student` VALUES (27, '2020213581', '李婷', '500231200103000', '男', '廊桥书院2号楼435', '彭崇清', '2655555555@qq.com', '123456789123', '小蔡', '156452232586', 'https://qny.alaskaboo.cn/01a1604b-3b3a-4854-aa81-929ec95b919f.jpg', 0);

-- ----------------------------
-- Table structure for t_teacher
-- ----------------------------
DROP TABLE IF EXISTS `t_teacher`;
CREATE TABLE `t_teacher`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '工号',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '姓名',
  `sex` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '性别',
  `identity` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师身份证号',
  `tel` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师电话',
  `college` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '所属学院',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像',
  `degree` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师学历',
  `del_flag` int NULL DEFAULT 0 COMMENT '删除标志（0代表未删除，1代表已删除）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '教师表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_teacher
-- ----------------------------
INSERT INTO `t_teacher` VALUES (1, '2132009', '赵凤龙', '男', '2222', '223335', '大数据与计算机科学学院', 'https://qny.alaskaboo.cn/73cba03c-4ffa-422c-8a72-b98b4833d41f.jpg', '本科', 0);
INSERT INTO `t_teacher` VALUES (2, '2132008', '王伟峰', '男', '2222', '223335', '大数据与计算机科学学院', NULL, '硕士', 0);
INSERT INTO `t_teacher` VALUES (3, '2132007', '吴晓庆', '女', '2222', '223335', '大数据与计算机科学学院', NULL, '硕士', 0);
INSERT INTO `t_teacher` VALUES (4, '2132006', '邓秋菊', '女', '2222', '223335', '大数据与计算机科学学院', NULL, '硕士', 1);
INSERT INTO `t_teacher` VALUES (5, '2132005', '彭崇清', '男', '512322198902468546', '1234567891234', '重庆移通学院大数据与计算机科学学院', NULL, '硕士', 0);
INSERT INTO `t_teacher` VALUES (6, '2132004', '徐恺澄', '男', '512322198902468546', '1234567891234', '重庆移通学院大数据与计算机科学学院', NULL, '硕士', 0);
INSERT INTO `t_teacher` VALUES (7, '2132003', '冉璐', '男', '512322198902468546', '1234567891234', '重庆移通学院大数据与计算机科学学院', NULL, '硕士', 0);

-- ----------------------------
-- Table structure for test4
-- ----------------------------
DROP TABLE IF EXISTS `test4`;
CREATE TABLE `test4`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of test4
-- ----------------------------
INSERT INTO `test4` VALUES (1, 'max66666666', '123456', '111');

-- ----------------------------
-- View structure for view_clazz_student
-- ----------------------------
DROP VIEW IF EXISTS `view_clazz_student`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_clazz_student` AS select `stu`.`id` AS `id`,`stu`.`account` AS `account`,`stu`.`name` AS `name`,`stu`.`identity` AS `identity`,`stu`.`sex` AS `sex`,`stu`.`bedroom` AS `bedroom`,`stu`.`teacher` AS `teacher`,`stu`.`email` AS `email`,`stu`.`tel` AS `tel`,`stu`.`parents_name` AS `parents_name`,`stu`.`parents_tel` AS `parents_tel`,`stu`.`avatar` AS `avatar`,`stu`.`del_flag` AS `del_flag`,`cla`.`class_id` AS `class_id` from (`t_student` `stu` join `t_clazz_student` `cla`) where (`stu`.`id` = `cla`.`student_id`);

-- ----------------------------
-- View structure for view_dorm_student
-- ----------------------------
DROP VIEW IF EXISTS `view_dorm_student`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_dorm_student` AS select `building`.`building_name` AS `building_name`,`building`.`building_admin` AS `building_admin`,`dormitory`.`id` AS `id`,`dormitory`.`account` AS `account`,`dormitory`.`building_no` AS `building_no`,`dormitory`.`floor` AS `floor`,`dormitory`.`doorplate` AS `doorplate`,`dormitory`.`bed_no` AS `bed_no` from (`building` join `dormitory`) where (`dormitory`.`building_no` = `building`.`building_no`);

SET FOREIGN_KEY_CHECKS = 1;

/*
 Navicat Premium Dump SQL

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80026 (8.0.26)
 Source Host           : localhost:3306
 Source Schema         : ssms1924

 Target Server Type    : MySQL
 Target Server Version : 80026 (8.0.26)
 File Encoding         : 65001

 Date: 27/02/2026 19:49:01
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for banji
-- ----------------------------
DROP TABLE IF EXISTS `banji`;
CREATE TABLE `banji`  (
  `banjiId` int NOT NULL AUTO_INCREMENT,
  `banjimingcheng` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`banjiId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of banji
-- ----------------------------
INSERT INTO `banji` VALUES (1, '计算机科学与技术1班');
INSERT INTO `banji` VALUES (2, '软件工程1班');
INSERT INTO `banji` VALUES (3, '网络工程1班');
INSERT INTO `banji` VALUES (4, '人工智能1班');
INSERT INTO `banji` VALUES (5, '数据科学1班');

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '配置文件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, 'picture1', 'http://localhost:8080/ssms1924/upload/picture1.jpg');
INSERT INTO `config` VALUES (2, 'picture2', 'http://localhost:8080/ssms1924/upload/picture2.jpg');
INSERT INTO `config` VALUES (3, 'picture3', 'http://localhost:8080/ssms1924/upload/picture3.jpg');
INSERT INTO `config` VALUES (6, 'homepage', NULL);

-- ----------------------------
-- Table structure for jiaoxueshijian
-- ----------------------------
DROP TABLE IF EXISTS `jiaoxueshijian`;
CREATE TABLE `jiaoxueshijian`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaoxuemingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '教学名称',
  `jiaoxueneirong` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '教学内容',
  `shoukelaoshi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '授课老师',
  `jiaoxueshijian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '教学时间',
  `tupian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  `shiyanshihao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '实验室号',
  `shiyanshimingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '实验室名称',
  `userid` bigint NULL DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '教学实践' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of jiaoxueshijian
-- ----------------------------
INSERT INTO `jiaoxueshijian` VALUES (21, '2021-05-08 16:37:44', '教学名称1', '教学内容1', '授课老师1', '教学时间1', 'http://localhost:8080/ssms1924/upload/jiaoxueshijian_tupian1.jpg', '实验室号1', '实验室名称1', 1);
INSERT INTO `jiaoxueshijian` VALUES (22, '2021-05-08 16:37:44', '教学名称2', '教学内容2', '授课老师2', '教学时间2', 'http://localhost:8080/ssms1924/upload/jiaoxueshijian_tupian2.jpg', '实验室号2', '实验室名称2', 2);
INSERT INTO `jiaoxueshijian` VALUES (23, '2021-05-08 16:37:44', '教学名称3', '教学内容3', '授课老师3', '教学时间3', 'http://localhost:8080/ssms1924/upload/jiaoxueshijian_tupian3.jpg', '实验室号3', '实验室名称3', 3);
INSERT INTO `jiaoxueshijian` VALUES (24, '2021-05-08 16:37:44', '教学名称4', '教学内容4', '授课老师4', '教学时间4', 'http://localhost:8080/ssms1924/upload/jiaoxueshijian_tupian4.jpg', '实验室号4', '实验室名称4', 4);
INSERT INTO `jiaoxueshijian` VALUES (25, '2021-05-08 16:37:44', '教学名称5', '教学内容5', '授课老师5', '教学时间5', 'http://localhost:8080/ssms1924/upload/jiaoxueshijian_tupian5.jpg', '实验室号5', '实验室名称5', 5);
INSERT INTO `jiaoxueshijian` VALUES (26, '2021-05-08 16:37:44', '教学名称6', '教学内容6', '授课老师6', '教学时间6', 'http://localhost:8080/ssms1924/upload/jiaoxueshijian_tupian6.jpg', '实验室号6', '实验室名称6', 6);

-- ----------------------------
-- Table structure for kechengbiao
-- ----------------------------
DROP TABLE IF EXISTS `kechengbiao`;
CREATE TABLE `kechengbiao`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kebiaomingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '课表名称',
  `kebiao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '课表',
  `yuanxi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '院系',
  `nianji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '年级',
  `banji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '班级',
  `kebiaojianjie` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '课表简介',
  `bjid` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 67 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '课程表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of kechengbiao
-- ----------------------------
INSERT INTO `kechengbiao` VALUES (61, '2021-05-08 16:37:44', '课表名称1', 'http://localhost:8080/ssms1924/upload/kechengbiao_kebiao1.jpg', '院系1', '大一', '班级1', '课表简介1', NULL);
INSERT INTO `kechengbiao` VALUES (62, '2021-05-08 16:37:44', '课表名称2', 'http://localhost:8080/ssms1924/upload/kechengbiao_kebiao2.jpg', '院系2', '大一', '班级2', '课表简介2', NULL);
INSERT INTO `kechengbiao` VALUES (63, '2021-05-08 16:37:44', '课表名称3', 'http://localhost:8080/ssms1924/upload/kechengbiao_kebiao3.jpg', '院系3', '大一', '班级3', '课表简介3', NULL);
INSERT INTO `kechengbiao` VALUES (64, '2021-05-08 16:37:44', '课表名称4', 'http://localhost:8080/ssms1924/upload/kechengbiao_kebiao4.jpg', '院系4', '大一', '班级4', '课表简介4', NULL);
INSERT INTO `kechengbiao` VALUES (65, '2021-05-08 16:37:44', '课表名称5', 'http://localhost:8080/ssms1924/upload/kechengbiao_kebiao5.jpg', '院系5', '大一', '班级5', '课表简介5', NULL);
INSERT INTO `kechengbiao` VALUES (66, '2021-05-08 16:37:44', '课表名称6', 'http://localhost:8080/ssms1924/upload/kechengbiao_kebiao6.jpg', '院系6', '大一', '计科一班', '课表简介6', NULL);

-- ----------------------------
-- Table structure for shebeixinxi
-- ----------------------------
DROP TABLE IF EXISTS `shebeixinxi`;
CREATE TABLE `shebeixinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeibianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '设备编号',
  `shebeimingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '设备名称',
  `tupian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  `leixing` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '类型',
  `yongtu` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用途',
  `zhuyishixiang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '注意事项',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `shebeibianhao`(`shebeibianhao` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '设备信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shebeixinxi
-- ----------------------------
INSERT INTO `shebeixinxi` VALUES (41, '2021-05-08 16:37:44', '设备编号1', '设备名称1', 'http://localhost:8080/ssms1924/upload/shebeixinxi_tupian1.jpg', '类型1', '用途1', '注意事项1');
INSERT INTO `shebeixinxi` VALUES (42, '2021-05-08 16:37:44', '设备编号2', '设备名称2', 'http://localhost:8080/ssms1924/upload/shebeixinxi_tupian2.jpg', '类型2', '用途2', '注意事项2');
INSERT INTO `shebeixinxi` VALUES (43, '2021-05-08 16:37:44', '设备编号3', '设备名称3', 'http://localhost:8080/ssms1924/upload/shebeixinxi_tupian3.jpg', '类型3', '用途3', '注意事项3');
INSERT INTO `shebeixinxi` VALUES (44, '2021-05-08 16:37:44', '设备编号4', '设备名称4', 'http://localhost:8080/ssms1924/upload/shebeixinxi_tupian4.jpg', '类型4', '用途4', '注意事项4');
INSERT INTO `shebeixinxi` VALUES (45, '2021-05-08 16:37:44', '设备编号5', '设备名称5', 'http://localhost:8080/ssms1924/upload/shebeixinxi_tupian5.jpg', '类型5', '用途5', '注意事项5');
INSERT INTO `shebeixinxi` VALUES (46, '2021-05-08 16:37:44', '设备编号6', '设备名称6', 'http://localhost:8080/ssms1924/upload/shebeixinxi_tupian6.jpg', '类型6', '用途6', '注意事项6');

-- ----------------------------
-- Table structure for shebeiyuyue
-- ----------------------------
DROP TABLE IF EXISTS `shebeiyuyue`;
CREATE TABLE `shebeiyuyue`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeibianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '设备编号',
  `shebeimingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '设备名称',
  `tupian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  `yongtu` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用途',
  `zhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '账号',
  `mima` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `xingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '设备预约' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shebeiyuyue
-- ----------------------------
INSERT INTO `shebeiyuyue` VALUES (51, '2021-05-08 16:37:44', '设备编号1', '设备名称1', 'http://localhost:8080/ssms1924/upload/1769087138814.jpg', '用途1', '账号1', '密码1', '姓名1');
INSERT INTO `shebeiyuyue` VALUES (52, '2021-05-08 16:37:44', '设备编号2', '设备名称2', 'http://localhost:8080/ssms1924/upload/shebeiyuyue_tupian2.jpg', '用途2', '账号2', '密码2', '姓名2');
INSERT INTO `shebeiyuyue` VALUES (53, '2021-05-08 16:37:44', '设备编号3', '设备名称3', 'http://localhost:8080/ssms1924/upload/shebeiyuyue_tupian3.jpg', '用途3', '账号3', '密码3', '姓名3');
INSERT INTO `shebeiyuyue` VALUES (54, '2021-05-08 16:37:44', '设备编号4', '设备名称4', 'http://localhost:8080/ssms1924/upload/shebeiyuyue_tupian4.jpg', '用途4', '账号4', '密码4', '姓名4');
INSERT INTO `shebeiyuyue` VALUES (55, '2021-05-08 16:37:44', '设备编号5', '设备名称5', 'http://localhost:8080/ssms1924/upload/shebeiyuyue_tupian5.jpg', '用途5', '账号5', '密码5', '姓名5');
INSERT INTO `shebeiyuyue` VALUES (56, '2021-05-08 16:37:44', '设备编号6', '设备名称6', 'http://localhost:8080/ssms1924/upload/shebeiyuyue_tupian6.jpg', '用途6', '账号6', '密码6', '姓名6');

-- ----------------------------
-- Table structure for shiyanshixinxi
-- ----------------------------
DROP TABLE IF EXISTS `shiyanshixinxi`;
CREATE TABLE `shiyanshixinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shiyanshihao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '实验室号',
  `shiyanshimingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '实验室名称',
  `shiyanshitupian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '实验室图片',
  `shiyanshiweizhi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '实验室位置',
  `shiyanshizhuangtai` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '实验室状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 97 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '实验室信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shiyanshixinxi
-- ----------------------------
INSERT INTO `shiyanshixinxi` VALUES (91, '2026-02-02 14:46:47', '实验室号1', '实验室名称1', 'http://localhost:8080/ssms1924/upload/shiyanshixinxi_shiyanshitupian1.jpg', '实验室位置1', '空闲');
INSERT INTO `shiyanshixinxi` VALUES (92, '2026-02-02 14:46:47', '实验室号2', '实验室名称2', 'http://localhost:8080/ssms1924/upload/shiyanshixinxi_shiyanshitupian2.jpg', '实验室位置2', '空闲');
INSERT INTO `shiyanshixinxi` VALUES (93, '2026-02-02 14:46:47', '实验室号3', '实验室名称3', 'http://localhost:8080/ssms1924/upload/shiyanshixinxi_shiyanshitupian3.jpg', '实验室位置3', '空闲');
INSERT INTO `shiyanshixinxi` VALUES (94, '2026-02-02 14:46:47', '实验室号4', '实验室名称4', 'http://localhost:8080/ssms1924/upload/shiyanshixinxi_shiyanshitupian4.jpg', '实验室位置4', '空闲');
INSERT INTO `shiyanshixinxi` VALUES (95, '2026-02-02 14:46:47', '实验室号5', '实验室名称5', 'http://localhost:8080/ssms1924/upload/shiyanshixinxi_shiyanshitupian5.jpg', '实验室位置5', '空闲');
INSERT INTO `shiyanshixinxi` VALUES (96, '2026-02-02 14:46:47', '实验室号6', '实验室名称6', 'http://localhost:8080/ssms1924/upload/shiyanshixinxi_shiyanshitupian6.jpg', '实验室位置6', '空闲');

-- ----------------------------
-- Table structure for storeup
-- ----------------------------
DROP TABLE IF EXISTS `storeup`;
CREATE TABLE `storeup`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint NOT NULL COMMENT '用户id',
  `refid` bigint NULL DEFAULT NULL COMMENT '收藏id',
  `tablename` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '收藏名称',
  `picture` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '收藏图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '收藏表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of storeup
-- ----------------------------

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint NOT NULL COMMENT '用户id',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `tablename` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色',
  `token` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'token表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (1, 1, 'abo', 'users', '管理员', '98j9g8brysfs60llcn7y3g5fupflbmdm', '2026-01-22 21:04:16', '2026-02-24 11:21:15');
INSERT INTO `token` VALUES (2, 1769087179172, 'ykq', 'yonghuxinxi', '用户信息', '8et2cfhpfx18m0zikhvxtypal42daukc', '2026-01-22 21:06:35', '2026-02-24 11:31:42');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'abo', 'abo', '管理员', '2021-05-08 16:37:44');

-- ----------------------------
-- Table structure for xueshengqiandao
-- ----------------------------
DROP TABLE IF EXISTS `xueshengqiandao`;
CREATE TABLE `xueshengqiandao`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaoxuemingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '教学名称',
  `jiaoxueneirong` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '教学内容',
  `shoukelaoshi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '授课老师',
  `jiaoxueshijian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '教学时间',
  `tupian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  `zhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账号',
  `mima` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `xingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1769087096344 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '学生签到' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of xueshengqiandao
-- ----------------------------
INSERT INTO `xueshengqiandao` VALUES (31, '2021-05-08 16:37:44', '教学名称1', '教学内容1', '授课老师1', '教学时间1', 'http://localhost:8080/ssms1924/upload/xueshengqiandao_tupian1.jpg', '账号1', '密码1', '姓名1');
INSERT INTO `xueshengqiandao` VALUES (32, '2021-05-08 16:37:44', '教学名称2', '教学内容2', '授课老师2', '教学时间2', 'http://localhost:8080/ssms1924/upload/xueshengqiandao_tupian2.jpg', '账号2', '密码2', '姓名2');
INSERT INTO `xueshengqiandao` VALUES (33, '2021-05-08 16:37:44', '教学名称3', '教学内容3', '授课老师3', '教学时间3', 'http://localhost:8080/ssms1924/upload/xueshengqiandao_tupian3.jpg', '账号3', '密码3', '姓名3');
INSERT INTO `xueshengqiandao` VALUES (34, '2021-05-08 16:37:44', '教学名称4', '教学内容4', '授课老师4', '教学时间4', 'http://localhost:8080/ssms1924/upload/xueshengqiandao_tupian4.jpg', '账号4', '密码4', '姓名4');
INSERT INTO `xueshengqiandao` VALUES (35, '2021-05-08 16:37:44', '教学名称5', '教学内容5', '授课老师5', '教学时间5', 'http://localhost:8080/ssms1924/upload/xueshengqiandao_tupian5.jpg', '账号5', '密码5', '姓名5');
INSERT INTO `xueshengqiandao` VALUES (36, '2021-05-08 16:37:44', '教学名称6', '教学内容6', '授课老师6', '教学时间6', 'http://localhost:8080/ssms1924/upload/xueshengqiandao_tupian6.jpg', '账号6', '密码6', '姓名6');
INSERT INTO `xueshengqiandao` VALUES (1769087096343, '2026-01-22 21:04:56', '教学名称2', '教学内容2', '授课老师2', '教学时间2', 'http://localhost:8080/ssms1924/upload/jiaoxueshijian_tupian2.jpg', 'abo', 'abo', 'yyy');

-- ----------------------------
-- Table structure for yonghuxinxi
-- ----------------------------
DROP TABLE IF EXISTS `yonghuxinxi`;
CREATE TABLE `yonghuxinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '账号',
  `mima` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `xingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `xingbie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `shouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '手机',
  `xuehao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '学号',
  `youxiang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `banji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '班级',
  `banjiid` int NULL DEFAULT NULL COMMENT '班级id',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `zhanghao`(`zhanghao` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1770368327153 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yonghuxinxi
-- ----------------------------
INSERT INTO `yonghuxinxi` VALUES (11, '2026-02-02 14:47:20', '用户信息1', '123456', '姓名1', '男', '13823888881', '学号1', '773890001@qq.com', '班级1', NULL);
INSERT INTO `yonghuxinxi` VALUES (12, '2026-02-02 14:47:20', '用户信息2', '123456', '姓名2', '男', '13823888882', '学号2', '773890002@qq.com', '班级2', NULL);
INSERT INTO `yonghuxinxi` VALUES (13, '2026-02-02 14:47:20', '用户信息3', '123456', '姓名3', '男', '13823888883', '学号3', '773890003@qq.com', '班级3', NULL);
INSERT INTO `yonghuxinxi` VALUES (14, '2026-02-02 14:47:20', '用户信息4', '123456', '姓名4', '男', '13823888884', '学号4', '773890004@qq.com', '班级4', NULL);
INSERT INTO `yonghuxinxi` VALUES (15, '2026-02-02 14:47:20', '用户信息5', '123456', '姓名5', '男', '13823888885', '学号5', '773890005@qq.com', '班级5', NULL);
INSERT INTO `yonghuxinxi` VALUES (16, '2026-02-02 14:47:20', '用户信息6', '123456', '姓名6', '男', '13823888886', '学号6', '773890006@qq.com', '班级6', NULL);
INSERT INTO `yonghuxinxi` VALUES (1769087179172, '2026-02-02 14:47:20', 'ykq', '123456', '闫克起', '男', '13003685003', '110', '2300316070@qq.com', '计科一班', NULL);
INSERT INTO `yonghuxinxi` VALUES (1770367725915, '2026-02-06 16:48:45', '1111', '111', '111', '男', '15700075998', '1111', '555@qq.com', NULL, NULL);
INSERT INTO `yonghuxinxi` VALUES (1770368327152, '2026-02-06 16:58:47', '333', '333', '333', '男', '15888888888', '3333', '333@qq.com', '计算机科学与技术1班', NULL);

-- ----------------------------
-- Table structure for yudingshiyanshi
-- ----------------------------
DROP TABLE IF EXISTS `yudingshiyanshi`;
CREATE TABLE `yudingshiyanshi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shiyanshihao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '实验室号',
  `shiyanshimingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '实验室名称',
  `shiyanshitupian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '实验室图片',
  `shiyanshiweizhi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '实验室位置',
  `shiyanshizhuangtai` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '实验室状态',
  `zhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机',
  `clicknum` int NULL DEFAULT 0 COMMENT '点击次数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1771902057634 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '预定实验室' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yudingshiyanshi
-- ----------------------------
INSERT INTO `yudingshiyanshi` VALUES (1769841790991, '2026-01-31 14:43:10', '实验室号1', '实验室名称1', 'http://localhost:8080/ssms1924/upload/shiyanshixinxi_shiyanshitupian1.jpg', '实验室位置1', '空闲', 'abo', '闫克起', '15700085997', 4);
INSERT INTO `yudingshiyanshi` VALUES (1770013667414, '2026-01-02 14:27:46', '实验室号2', '实验室名称2', 'http://localhost:8080/ssms1924/upload/shiyanshixinxi_shiyanshitupian2.jpg', '实验室位置2', '空闲', 'ykq', '闫克起', '13003685003', 4);
INSERT INTO `yudingshiyanshi` VALUES (1770013801072, '2026-02-02 14:30:00', '实验室号1', '实验室名称1', 'http://localhost:8080/ssms1924/upload/shiyanshixinxi_shiyanshitupian1.jpg', '实验室位置1', '空闲', 'ykq', '闫克起', '13003685003', 0);
INSERT INTO `yudingshiyanshi` VALUES (1770014627251, '2026-02-02 14:43:46', '实验室号1', '实验室名称1', 'http://localhost:8080/ssms1924/upload/shiyanshixinxi_shiyanshitupian1.jpg', '实验室位置1', '空闲', 'ykq', '闫克起', '13003685003', 1);
INSERT INTO `yudingshiyanshi` VALUES (1771902057633, '2026-02-24 11:00:57', '实验室号1', '实验室名称1', 'http://localhost:8080/ssms1924/upload/shiyanshixinxi_shiyanshitupian1.jpg', '实验室位置1', '空闲', 'ykq', '闫克起', '13003685003', 0);

-- ----------------------------
-- Table structure for yuyuekecheng
-- ----------------------------
DROP TABLE IF EXISTS `yuyuekecheng`;
CREATE TABLE `yuyuekecheng`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kebiaomingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '课表名称',
  `kebiao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '课表',
  `yuanxi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '院系',
  `nianji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '年级',
  `banji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '班级',
  `zhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 77 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '预约课程' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yuyuekecheng
-- ----------------------------
INSERT INTO `yuyuekecheng` VALUES (71, '2026-02-02 14:47:10', '课表名称1', 'http://localhost:8080/ssms1924/upload/yuyuekecheng_kebiao1.jpg', '院系1', '年级1', '班级1', '账号1', '姓名1', '手机1');
INSERT INTO `yuyuekecheng` VALUES (72, '2026-02-02 14:47:10', '课表名称2', 'http://localhost:8080/ssms1924/upload/yuyuekecheng_kebiao2.jpg', '院系2', '年级2', '班级2', '账号2', '姓名2', '手机2');
INSERT INTO `yuyuekecheng` VALUES (73, '2026-02-02 14:47:10', '课表名称3', 'http://localhost:8080/ssms1924/upload/yuyuekecheng_kebiao3.jpg', '院系3', '年级3', '班级3', '账号3', '姓名3', '手机3');
INSERT INTO `yuyuekecheng` VALUES (74, '2026-02-02 14:47:10', '课表名称4', 'http://localhost:8080/ssms1924/upload/yuyuekecheng_kebiao4.jpg', '院系4', '年级4', '班级4', '账号4', '姓名4', '手机4');
INSERT INTO `yuyuekecheng` VALUES (75, '2026-02-02 14:47:10', '课表名称5', 'http://localhost:8080/ssms1924/upload/yuyuekecheng_kebiao5.jpg', '院系5', '年级5', '班级5', '账号5', '姓名5', '手机5');
INSERT INTO `yuyuekecheng` VALUES (76, '2026-02-02 14:47:10', '课表名称6', 'http://localhost:8080/ssms1924/upload/yuyuekecheng_kebiao6.jpg', '院系6', '年级6', '班级6', '账号6', '姓名6', '手机6');

SET FOREIGN_KEY_CHECKS = 1;

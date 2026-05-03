/*
 Navicat Premium Data Transfer

 Source Server         : 1
 Source Server Type    : MySQL
 Source Server Version : 80013
 Source Host           : localhost:3306
 Source Schema         : keshe

 Target Server Type    : MySQL
 Target Server Version : 80013
 File Encoding         : 65001

 Date: 28/04/2025 21:40:15
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for access_token
-- ----------------------------
DROP TABLE IF EXISTS `access_token`;
CREATE TABLE `access_token`  (
  `token_id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '临时访问牌ID',
  `token` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '临时访问牌',
  `info` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `maxage` int(2) NOT NULL DEFAULT 2 COMMENT '最大寿命：默认2小时',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户编号:',
  PRIMARY KEY (`token_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 181 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '临时访问牌' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of access_token
-- ----------------------------
INSERT INTO `access_token` VALUES (57, '5accf85cb6a7f06f0aa2968deadaec1b', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (58, '46ff1d4d07714f046ba07b34bffe0af9', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (59, 'ed9d6cba9826fda1beafcd9326be7a86', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (60, 'c99763c1833ea0785d9e2b81da3fd28f', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (61, '33fbfaccd6d1cb9143e4129bd919d4b0', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (62, '493e13da5f293ba67a56a0fe3e1fa6cf', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (63, 'c4b48e9e2160db09c703041a8fee0a1f', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (64, 'd13cdaefd3823c360c959a02a262f71d', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (65, '6c6ff426fd77ea5a2025ce5ed2e42c8a', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (66, '80930065a61ffcdd5cbb75f60932973c', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (67, '94114763cf2e3b020495d8a27096d4ef', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (68, '761052c551c97c9317bc3aa475c85b84', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (69, '7c44ef14131a0ba7c16aa16cef104065', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (70, '96380f3d9542c80d04bdade1cf7635a5', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (71, 'bfdc7acfcbf5763fda81945b60961222', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (72, '170a598e51ae8ae2badde20a42fe171d', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (73, 'c82c357488c75926a92d8a9608d4b367', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (74, '4d35290c023f407a820f37dbbb1ceb09', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (75, '8d19162776682b695c0f62f3c7a92fec', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (76, 'a7ea2cdc9a2be179e19200e593ad5a69', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (77, 'c79a554f9832adc01f19682c5d576bc4', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (78, '1c7d95001fa09951a679841c8100ad1f', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (79, '776da1bcdd01ddb3cbf0a37fa13fc5b0', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (80, 'd336e88e57c329d0166931292c1fac41', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (81, '37a40f526a6c82fc6110b512802d35bf', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (82, '691ad331771f4109206d58aeee572371', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (83, '9942e458886219960d3344b4a6a6fbec', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (84, 'e9939a8b7ccf9f548f0bbb5664981f96', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (85, 'f5b27912060d1909bef61fab9d96faae', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (86, '7c5888682f1d449eb1b62f0054a79fbf', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (87, '00dfdc6ac21c4a9da80fd71c990764d1', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (88, '3cce592bc72840ab932ce96d85a194da', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (89, '43fdaa989a644ad683ef4b4d488e8629', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (90, 'd6a3cecadacff0dbd6b43b25372cc2a2', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (91, '5570bc5b07b3589f4ef8553bd46eb0d1', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (92, '5570bc5b07b3589f4ef8553bd46eb0d1', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (93, '26c553bd2ee2ab6605d18dfd310d85f9', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (94, '3fd52f81236ed2c37ff91a6696d4e47a', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (95, '893332e9ee67d60d8312b3700c58a359', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (96, 'b7844068ade535b2e517df4a40948703', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (97, '179b37a5e1893c3af6b946bd5a1c8625', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (98, '3a47b8a040a83ebbc9194cb255dc668c', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (99, 'afa60196afb77dcc2b520ed13a817560', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (100, '7fc6d9b324f8c0a3a1784d04ef132692', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (101, '3288685567e64009b51bcd34bdcec2d4', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 2);
INSERT INTO `access_token` VALUES (103, '8bed54525fa145afb5fff059f94f0e46', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 1);
INSERT INTO `access_token` VALUES (104, '080314d9526047f0af3eeee4aa5c7fd4', NULL, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 2);
INSERT INTO `access_token` VALUES (108, '722cd82d4e8f4a49aea2491f7d07d14d', NULL, 2, '2025-04-08 18:34:03', '2025-04-08 18:34:03', 1);
INSERT INTO `access_token` VALUES (106, 'c6aa50aeae4f4faaa5f18f5bf7882f2f', NULL, 2, '2025-04-08 17:14:02', '2025-04-08 17:14:02', 1);
INSERT INTO `access_token` VALUES (107, 'c40fd8d391544fed90dbbbd3f92d28a3', NULL, 2, '2025-04-08 18:15:55', '2025-04-08 18:15:55', 2);
INSERT INTO `access_token` VALUES (109, '1eff977688de4c53a6e267bb417f3921', NULL, 2, '2025-04-09 11:56:55', '2025-04-09 11:56:55', 1);
INSERT INTO `access_token` VALUES (112, 'bd8f5db51e3b4836af6ae62fa35697b1', NULL, 2, '2025-04-09 14:10:56', '2025-04-09 14:10:56', 1);
INSERT INTO `access_token` VALUES (111, '7c2081de5d514785a240ed6bec274dc3', NULL, 2, '2025-04-09 12:59:47', '2025-04-09 12:59:47', 2);
INSERT INTO `access_token` VALUES (113, 'cb157f95dbca49b1b3575194afee1972', NULL, 2, '2025-04-10 10:43:09', '2025-04-10 10:43:09', 2);
INSERT INTO `access_token` VALUES (117, 'f9c64987c4454ecaae3b91663d28ec8f', NULL, 2, '2025-04-10 11:30:32', '2025-04-10 11:30:32', 2);
INSERT INTO `access_token` VALUES (118, '821ab75330fe412e960aa9c2f1bc1b51', NULL, 2, '2025-04-10 11:40:40', '2025-04-10 11:40:40', 1);
INSERT INTO `access_token` VALUES (119, '4733124f09da474680fa295f2c4f7c21', NULL, 2, '2025-04-10 12:03:44', '2025-04-10 12:03:44', 2);
INSERT INTO `access_token` VALUES (120, 'd98f2b54ba3644dabad75759bf11f8a6', NULL, 2, '2025-04-14 12:20:40', '2025-04-14 12:20:40', 2);
INSERT INTO `access_token` VALUES (121, 'eef66805281240da8e1f4a5d8e395b61', NULL, 2, '2025-04-14 12:28:40', '2025-04-14 12:28:40', 1);
INSERT INTO `access_token` VALUES (122, '38496269f4964c70a80f76a9cd8fcc3d', NULL, 2, '2025-04-15 18:54:28', '2025-04-15 18:54:28', 2);
INSERT INTO `access_token` VALUES (123, 'a9328d866124478993bb4c804930f463', NULL, 2, '2025-04-15 18:58:45', '2025-04-15 18:58:45', 1);
INSERT INTO `access_token` VALUES (124, 'e6ad41cb2b8f43a3bad8df7f464beda4', NULL, 2, '2025-04-16 16:16:40', '2025-04-16 16:16:40', 1);
INSERT INTO `access_token` VALUES (127, '33533a605ad1499fa9c0a34a77051d20', NULL, 2, '2025-04-16 16:40:09', '2025-04-16 16:40:09', 1);
INSERT INTO `access_token` VALUES (126, '4d6df8e74f0e44b39f8f977e1943db1d', NULL, 2, '2025-04-16 16:39:35', '2025-04-16 16:39:35', 3);
INSERT INTO `access_token` VALUES (128, '69342a90d9324586bc2138a79670445f', NULL, 2, '2025-04-16 17:30:08', '2025-04-16 17:30:08', 4);
INSERT INTO `access_token` VALUES (129, 'a608111eb26c477187cc4513ec2a64b6', NULL, 2, '2025-04-16 17:48:45', '2025-04-16 17:48:45', 2);
INSERT INTO `access_token` VALUES (130, '789122ce06b24948a0730bf573a8b4ac', NULL, 2, '2025-04-16 17:51:45', '2025-04-16 17:51:45', 4);
INSERT INTO `access_token` VALUES (131, '9b545a99379643df8cbe6ddb62267b64', NULL, 2, '2025-04-18 18:48:34', '2025-04-18 18:48:34', 3);
INSERT INTO `access_token` VALUES (132, '9e270a89673e46a19a0bda887c5fab38', NULL, 2, '2025-04-18 18:50:52', '2025-04-18 18:50:52', 1);
INSERT INTO `access_token` VALUES (133, '507c3be9ec6d43ba82619b77f31b8775', NULL, 2, '2025-04-18 18:52:07', '2025-04-18 18:52:07', 4);
INSERT INTO `access_token` VALUES (134, '01d77f1743984b87b227bb622026be57', NULL, 2, '2025-04-18 23:49:07', '2025-04-18 23:49:07', 3);
INSERT INTO `access_token` VALUES (135, '61cd00d4c5e54ff393d14d8f802b2fb7', NULL, 2, '2025-04-18 23:49:43', '2025-04-18 23:49:43', 4);
INSERT INTO `access_token` VALUES (136, '785f281281a648dd8172dcf1f97816a7', NULL, 2, '2025-04-19 12:16:02', '2025-04-19 12:16:02', 4);
INSERT INTO `access_token` VALUES (137, '4fd67dce45734af1b05f6c060d5a1302', NULL, 2, '2025-04-20 13:24:26', '2025-04-20 13:24:26', 3);
INSERT INTO `access_token` VALUES (143, '0d7d671438d44e8892466c9edbecbe58', NULL, 2, '2025-04-20 16:08:38', '2025-04-20 16:08:38', 1);
INSERT INTO `access_token` VALUES (139, 'ca5cfc1623a146a78380833009b5effb', NULL, 2, '2025-04-20 13:27:55', '2025-04-20 13:27:55', 3);
INSERT INTO `access_token` VALUES (140, 'a24af727713c4d518ee995fd0947e000', NULL, 2, '2025-04-20 13:51:53', '2025-04-20 13:51:53', 3);
INSERT INTO `access_token` VALUES (141, 'fdbae3a31d7c484d854605e54702484a', NULL, 2, '2025-04-20 13:53:12', '2025-04-20 13:53:12', 3);
INSERT INTO `access_token` VALUES (145, 'dab1d65af4284d09b136d0b2c0093cf0', NULL, 2, '2025-04-20 20:17:14', '2025-04-20 20:17:14', 3);
INSERT INTO `access_token` VALUES (148, 'e394f45f1f4144de8ea11de6ed6708c7', NULL, 2, '2025-04-20 20:32:28', '2025-04-20 20:32:28', 3);
INSERT INTO `access_token` VALUES (147, 'ccadfb47c9df40c4b43b3dbec1e64e57', NULL, 2, '2025-04-20 20:30:03', '2025-04-20 20:30:03', 3);
INSERT INTO `access_token` VALUES (149, 'a0dd600d11f444b4840cdc36febd3d31', NULL, 2, '2025-04-21 10:05:31', '2025-04-21 10:05:31', 4);
INSERT INTO `access_token` VALUES (150, 'e6632072cca84358a97c1e7abd53092e', NULL, 2, '2025-04-21 10:11:29', '2025-04-21 10:11:29', 1);
INSERT INTO `access_token` VALUES (151, '350162e6491141068613f16f9a2d1d59', NULL, 2, '2025-04-22 14:53:30', '2025-04-22 14:53:30', 4);
INSERT INTO `access_token` VALUES (152, 'c7aca08d90bd41ac83d21e4a7863bed3', NULL, 2, '2025-04-22 14:57:21', '2025-04-22 14:57:21', 4);
INSERT INTO `access_token` VALUES (153, '55e1318f0e19497797c417abb3071ed7', NULL, 2, '2025-04-22 15:31:08', '2025-04-22 15:31:08', 1);
INSERT INTO `access_token` VALUES (154, '3f806fd0ff254ab0a503e908c0a036f1', NULL, 2, '2025-04-23 14:25:17', '2025-04-23 14:25:17', 4);
INSERT INTO `access_token` VALUES (155, 'c00b56bdabcf4c34af6b14bd9bee5462', NULL, 2, '2025-04-23 15:09:37', '2025-04-23 15:09:37', 4);
INSERT INTO `access_token` VALUES (156, '3799440c4ccf422dbae76986cf06d546', NULL, 2, '2025-04-23 15:47:41', '2025-04-23 15:47:41', 3);
INSERT INTO `access_token` VALUES (159, '1b6f7dfdee3e42bbba3ffb5a4f3d8b0c', NULL, 2, '2025-04-23 16:59:31', '2025-04-23 16:59:31', 4);
INSERT INTO `access_token` VALUES (160, '86951d48034c49b7b858bd16ea69ba40', NULL, 2, '2025-04-23 17:00:30', '2025-04-23 17:00:30', 1);
INSERT INTO `access_token` VALUES (162, '8796383ca1334d08a5b5303834017327', NULL, 2, '2025-04-24 15:07:50', '2025-04-24 15:07:50', 1);
INSERT INTO `access_token` VALUES (163, '50cd8587237f474cae888937d2d1a7f6', NULL, 2, '2025-04-24 15:17:31', '2025-04-24 15:17:31', 4);
INSERT INTO `access_token` VALUES (164, '489678523f0b44edb919a2a1298187a1', NULL, 2, '2025-04-24 19:54:16', '2025-04-24 19:54:16', 4);
INSERT INTO `access_token` VALUES (165, '2940f0157cc44ef482ce03e6ef507104', NULL, 2, '2025-04-24 19:58:48', '2025-04-24 19:58:48', 4);
INSERT INTO `access_token` VALUES (166, '79d7b23750cb4697b9de48938ff61d6d', NULL, 2, '2025-04-24 20:10:33', '2025-04-24 20:10:33', 4);
INSERT INTO `access_token` VALUES (167, 'cba88edf0845413ab260b6e97bffd387', NULL, 2, '2025-04-24 22:42:39', '2025-04-24 22:42:39', 1);
INSERT INTO `access_token` VALUES (168, '48787feb02f54ee890420758e9dcefdf', NULL, 2, '2025-04-25 10:34:39', '2025-04-25 10:34:39', 4);
INSERT INTO `access_token` VALUES (169, 'e7e84dc03176429aaed9e543fc594205', NULL, 2, '2025-04-25 10:49:33', '2025-04-25 10:49:33', 1);
INSERT INTO `access_token` VALUES (170, '5e17260e0a1e4e1caeacb160453f82a8', NULL, 0, '2025-04-25 21:25:44', '2025-04-25 21:25:44', 4);
INSERT INTO `access_token` VALUES (171, '3574dbc7c8ed4a5d8dc19a9ff6e10f70', NULL, 0, '2025-04-25 21:27:06', '2025-04-25 21:27:06', 1);
INSERT INTO `access_token` VALUES (172, '86dad2f7e9ce444084f461a4b4b9eefe', NULL, 0, '2025-04-26 13:38:44', '2025-04-26 13:38:44', 3);
INSERT INTO `access_token` VALUES (173, 'aa0a3c105e6c46728ced8fff7e16400e', NULL, 0, '2025-04-27 13:52:42', '2025-04-27 13:52:42', 3);
INSERT INTO `access_token` VALUES (179, 'a7b3de2a0c14495dbf9711e9b140eec8', NULL, 0, '2025-04-27 15:47:46', '2025-04-27 15:47:46', 1);
INSERT INTO `access_token` VALUES (175, 'd8aedb1bc6d24d95a50fd0f67fced168', NULL, 0, '2025-04-27 15:19:33', '2025-04-27 15:19:33', 7);
INSERT INTO `access_token` VALUES (176, '35f17366dcc246d98efbff3628815879', NULL, 0, '2025-04-27 15:33:11', '2025-04-27 15:33:11', 8);
INSERT INTO `access_token` VALUES (177, '252be538a96648b9b2411a6a0c3170f2', NULL, 0, '2025-04-27 15:41:08', '2025-04-27 15:41:08', 4);
INSERT INTO `access_token` VALUES (178, 'd03aaa6daf8849feb8cbef6bf5b8dd69', NULL, 0, '2025-04-27 15:44:08', '2025-04-27 15:44:08', 9);
INSERT INTO `access_token` VALUES (180, '1cc14288b70b48898ec35662bf9a70c1', NULL, 0, '2025-04-27 15:59:00', '2025-04-27 15:59:00', 7);

-- ----------------------------
-- Table structure for article
-- ----------------------------
DROP TABLE IF EXISTS `article`;
CREATE TABLE `article`  (
  `article_id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '文章id：[0,8388607]',
  `title` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '标题：[0,125]用于文章和html的title标签中',
  `type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0' COMMENT '文章分类：[0,1000]用来搜索指定类型的文章',
  `hits` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '点击数：[0,1000000000]访问这篇文章的人次',
  `praise_len` int(11) NOT NULL DEFAULT 0 COMMENT '点赞数',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '来源：[0,255]文章的出处',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '来源地址：[0,255]用于跳转到发布该文章的网站',
  `tag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签：[0,255]用于标注文章所属相关内容，多个标签用空格隔开',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '正文：文章的主体内容',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '封面图',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '文章描述',
  PRIMARY KEY (`article_id`, `title`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '文章：用于内容管理系统的文章' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of article
-- ----------------------------
INSERT INTO `article` VALUES (1, '25时', '音乐', 1123, 446, '2025-04-10 11:02:44', '2025-04-27 17:07:33', '', '', '25', '<h2>或许是不知梦的缘故·流离之人追逐幻影</h2>', '/api/upload/25时.jpg', ' ');

-- ----------------------------
-- Table structure for article_type
-- ----------------------------
DROP TABLE IF EXISTS `article_type`;
CREATE TABLE `article_type`  (
  `type_id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '分类ID：[0,10000]',
  `display` smallint(4) UNSIGNED NOT NULL DEFAULT 100 COMMENT '显示顺序：[0,1000]决定分类显示的先后顺序',
  `name` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '分类名称：[2,16]',
  `father_id` smallint(5) UNSIGNED NOT NULL DEFAULT 0 COMMENT '上级分类ID：[0,32767]',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '描述：[0,255]描述该分类的作用',
  `icon` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '分类图标：',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '外链地址：[0,255]如果该分类是跳转到其他网站的情况下，就在该URL上设置',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`type_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '文章频道：用于汇总浏览文章，在不同频道下展示不同文章。' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of article_type
-- ----------------------------
INSERT INTO `article_type` VALUES (1, 100, '音乐', 0, NULL, NULL, NULL, '2025-04-08 16:35:38', '2025-04-08 16:35:38');

-- ----------------------------
-- Table structure for auth
-- ----------------------------
DROP TABLE IF EXISTS `auth`;
CREATE TABLE `auth`  (
  `auth_id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '授权ID：',
  `user_group` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户组：',
  `mod_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '模块名：',
  `table_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名：',
  `page_title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '页面标题：',
  `path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '路由路径：',
  `position` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '位置：',
  `mode` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '_blank' COMMENT '跳转方式：',
  `add` tinyint(1) UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否可增加：',
  `del` tinyint(1) UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否可删除：',
  `set` tinyint(1) UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否可修改：',
  `get` tinyint(1) UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否可查看：',
  `field_add` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '添加字段：',
  `field_set` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改字段：',
  `field_get` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '查询字段：',
  `table_nav_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '跨表导航名称：',
  `table_nav` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '跨表导航：',
  `option` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '配置：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`auth_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 161 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '定制授权' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth
-- ----------------------------
INSERT INTO `auth` VALUES (1, '管理员', '注册用户', 'registered_user', '注册用户', '/registered_user/table', '', '_blank', 1, 1, 1, 1, 'gender,age,member_or_not', 'gender,age,member_or_not', 'gender,age,member_or_not', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (2, '管理员', '注册用户', 'registered_user', '注册用户详情', '/registered_user/view', '', '_blank', 1, 1, 1, 1, 'gender,age,member_or_not', 'gender,age,member_or_not', 'gender,age,member_or_not', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (3, '管理员', '音乐分类', 'music_classification', '音乐分类', '/music_classification/table', '', '_blank', 1, 1, 1, 1, 'music_category', 'music_category', 'music_category', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (4, '管理员', '音乐分类', 'music_classification', '音乐分类详情', '/music_classification/view', '', '_blank', 1, 1, 1, 1, 'music_category', 'music_category', 'music_category', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (5, '管理员', '歌手管理', 'singer_management', '歌手管理', '/singer_management/table', '', '_blank', 1, 1, 1, 1, 'singer', 'singer', 'singer', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (6, '管理员', '歌手管理', 'singer_management', '歌手管理详情', '/singer_management/view', '', '_blank', 1, 1, 1, 1, 'singer', 'singer', 'singer', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (7, '管理员', '音乐库', 'music_library', '音乐库', '/music_library/table', '', '_blank', 1, 1, 1, 1, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{\"can_show_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (8, '管理员', '音乐库', 'music_library', '音乐库详情', '/music_library/view', '', '_blank', 1, 1, 1, 1, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (9, '管理员', '音乐库', 'music_library', '音乐库', '/music_library/list', 'top', '_blank', 1, 1, 1, 1, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (10, '管理员', '音乐库', 'music_library', '音乐库详情', '/music_library/details', '', '_blank', 1, 1, 1, 1, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (11, '管理员', '会员套餐', 'membership_package', '会员套餐', '/membership_package/table', '', '_blank', 1, 1, 1, 1, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{\"can_show_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (12, '管理员', '会员套餐', 'membership_package', '会员套餐详情', '/membership_package/view', '', '_blank', 1, 1, 1, 1, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (13, '管理员', '会员套餐', 'membership_package', '会员套餐', '/membership_package/list', 'top', '_blank', 1, 1, 1, 1, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (14, '管理员', '会员套餐', 'membership_package', '会员套餐详情', '/membership_package/details', '', '_blank', 1, 1, 1, 1, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (15, '管理员', '会员办理', 'member_handling', '会员办理', '/member_handling/table', '', '_blank', 1, 1, 1, 1, 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', NULL, '0', '{\"pay\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (16, '管理员', '会员办理', 'member_handling', '会员办理详情', '/member_handling/view', '', '_blank', 1, 1, 1, 1, 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (17, '管理员', '会员办理', 'member_handling', '会员办理编辑', '/member_handling/edit', '', '_blank', 1, 1, 1, 1, 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (18, '管理员', '会员乐库', 'member_music_library', '会员乐库', '/member_music_library/table', '', '_blank', 1, 1, 1, 1, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{\"can_show_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (19, '管理员', '会员乐库', 'member_music_library', '会员乐库详情', '/member_music_library/view', '', '_blank', 1, 1, 1, 1, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (20, '管理员', '会员乐库', 'member_music_library', '会员乐库', '/member_music_library/list', 'top', '_blank', 1, 1, 1, 1, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (21, '管理员', '会员乐库', 'member_music_library', '会员乐库详情', '/member_music_library/details', '', '_blank', 1, 1, 1, 1, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (22, '管理员', '会员', 'member', '会员', '/member/table', '', '_blank', 1, 1, 1, 1, 'expiration_time,membership_type', 'expiration_time,membership_type', 'expiration_time,membership_type', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (23, '管理员', '会员', 'member', '会员详情', '/member/view', '', '_blank', 1, 1, 1, 1, 'expiration_time,membership_type', 'expiration_time,membership_type', 'expiration_time,membership_type', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (24, '管理员', '我的收藏', 'collect', '我的收藏', '/collect/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (25, '管理员', '评论', 'comment', '评论列表', '/comment/table', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (26, '管理员', '评论', 'comment', '评论详情', '/comment/view', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (27, '管理员', '评论', 'comment', '我的评论', '/comment/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (28, '管理员', '评论', 'comment', '评论详情', '/comment/details', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (29, '管理员', '论坛', 'forum', '校园超话', '/forum/table', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"print\":true,\"import_db\":true,\"export_db\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (30, '管理员', '论坛', 'forum', '论坛详情', '/forum/view', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"print\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (31, '管理员', '论坛', 'forum', '校园超话', '/forum/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (32, '管理员', '论坛', 'forum', '论坛详情', '/forum/details', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (33, '管理员', '论坛分类', 'forum_type', '话题分类', '/forum_type/table', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (34, '管理员', '论坛分类', 'forum_type', '论坛分类详情', '/forum_type/view', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (35, '管理员', '新闻', 'article', '音乐资讯', '/article/table', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"print\":true,\"import_db\":true,\"export_db\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (36, '管理员', '新闻', 'article', '新闻详情', '/article/view', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"print\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (37, '管理员', '新闻', 'article', '音乐资讯', '/article/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (38, '管理员', '新闻', 'article', '新闻详情', '/article/details', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (39, '管理员', '新闻分类', 'article_type', '资讯分类', '/article_type/table', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (40, '管理员', '新闻分类', 'article_type', '新闻分类详情', '/article_type/view', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (41, '游客', '注册用户', 'registered_user', '注册用户', '/registered_user/table', '', '_blank', 1, 0, 0, 0, 'age,gender', 'gender,age,member_or_not', 'gender,age,member_or_not', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (42, '游客', '注册用户', 'registered_user', '注册用户详情', '/registered_user/view', '', '_blank', 1, 0, 0, 0, 'age,gender', 'gender,age,member_or_not', 'gender,age,member_or_not', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (43, '游客', '音乐分类', 'music_classification', '音乐分类', '/music_classification/table', '', '_blank', 0, 0, 0, 0, 'music_category', 'music_category', 'music_category', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (44, '游客', '音乐分类', 'music_classification', '音乐分类详情', '/music_classification/view', '', '_blank', 0, 0, 0, 0, 'music_category', 'music_category', 'music_category', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (45, '游客', '歌手管理', 'singer_management', '歌手管理', '/singer_management/table', '', '_blank', 0, 0, 0, 0, 'singer', 'singer', 'singer', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (46, '游客', '歌手管理', 'singer_management', '歌手管理详情', '/singer_management/view', '', '_blank', 0, 0, 0, 0, 'singer', 'singer', 'singer', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (47, '游客', '音乐库', 'music_library', '音乐库', '/music_library/table', '', '_blank', 0, 0, 0, 0, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{\"can_show_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (48, '游客', '音乐库', 'music_library', '音乐库详情', '/music_library/view', '', '_blank', 0, 0, 0, 0, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (49, '游客', '音乐库', 'music_library', '音乐库', '/music_library/list', 'top', '_blank', 0, 0, 0, 1, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (50, '游客', '音乐库', 'music_library', '音乐库详情', '/music_library/details', '', '_blank', 0, 0, 0, 1, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{\"can_show_comment\":false,\"can_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (51, '游客', '会员套餐', 'membership_package', '会员套餐', '/membership_package/table', '', '_blank', 0, 0, 0, 0, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{\"can_show_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (52, '游客', '会员套餐', 'membership_package', '会员套餐详情', '/membership_package/view', '', '_blank', 0, 0, 0, 0, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (53, '游客', '会员套餐', 'membership_package', '会员套餐', '/membership_package/list', 'top', '_blank', 0, 0, 0, 0, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (54, '游客', '会员套餐', 'membership_package', '会员套餐详情', '/membership_package/details', '', '_blank', 0, 0, 0, 0, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{\"can_show_comment\":false,\"can_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (55, '游客', '会员办理', 'member_handling', '会员办理', '/member_handling/table', '', '_blank', 0, 0, 0, 0, 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', NULL, '0', '{\"pay\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (56, '游客', '会员办理', 'member_handling', '会员办理详情', '/member_handling/view', '', '_blank', 0, 0, 0, 0, 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (57, '游客', '会员办理', 'member_handling', '会员办理编辑', '/member_handling/edit', '', '_blank', 0, 0, 0, 0, 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (58, '游客', '会员乐库', 'member_music_library', '会员乐库', '/member_music_library/table', '', '_blank', 0, 0, 0, 0, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{\"can_show_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (59, '游客', '会员乐库', 'member_music_library', '会员乐库详情', '/member_music_library/view', '', '_blank', 0, 0, 0, 0, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (60, '游客', '会员乐库', 'member_music_library', '会员乐库', '/member_music_library/list', 'top', '_blank', 0, 0, 0, 0, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (61, '游客', '会员乐库', 'member_music_library', '会员乐库详情', '/member_music_library/details', '', '_blank', 0, 0, 0, 0, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{\"can_show_comment\":false,\"can_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (62, '游客', '会员', 'member', '会员', '/member/table', '', '_blank', 0, 0, 0, 0, 'expiration_time,membership_type', 'expiration_time,membership_type', 'expiration_time,membership_type', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (63, '游客', '会员', 'member', '会员详情', '/member/view', '', '_blank', 0, 0, 0, 0, 'expiration_time,membership_type', 'expiration_time,membership_type', 'expiration_time,membership_type', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (64, '游客', '我的收藏', 'collect', '我的收藏', '/collect/list', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (65, '游客', '评论', 'comment', '评论列表', '/comment/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (66, '游客', '评论', 'comment', '评论详情', '/comment/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (67, '游客', '评论', 'comment', '我的评论', '/comment/list', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (68, '游客', '评论', 'comment', '评论详情', '/comment/details', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (69, '游客', '论坛', 'forum', '论坛列表', '/forum/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false,\"import_db\":false,\"export_db\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (70, '游客', '论坛', 'forum', '论坛详情', '/forum/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (71, '游客', '论坛', 'forum', '校园超话', '/forum/list', '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (72, '游客', '论坛', 'forum', '论坛详情', '/forum/details', '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{\"can_show_comment\":false,\"can_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (73, '游客', '论坛分类', 'forum_type', '论坛分类列表', '/forum_type/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (74, '游客', '论坛分类', 'forum_type', '论坛分类详情', '/forum_type/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (75, '游客', '新闻', 'article', '新闻列表', '/article/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false,\"import_db\":false,\"export_db\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (76, '游客', '新闻', 'article', '新闻详情', '/article/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (77, '游客', '新闻', 'article', '音乐资讯', '/article/list', '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (78, '游客', '新闻', 'article', '新闻详情', '/article/details', '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{\"can_show_comment\":false,\"can_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (79, '游客', '新闻分类', 'article_type', '新闻分类列表', '/article_type/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (80, '游客', '新闻分类', 'article_type', '新闻分类详情', '/article_type/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (81, '注册用户', '注册用户', 'registered_user', '注册用户', '/registered_user/table', '', '_blank', 0, 0, 0, 0, 'gender,age,member_or_not', 'gender,age,member_or_not', 'gender,age,member_or_not', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (82, '注册用户', '注册用户', 'registered_user', '注册用户详情', '/registered_user/view', '', '_blank', 0, 0, 0, 0, 'gender,age,member_or_not', 'gender,age,member_or_not', 'gender,age,member_or_not', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (83, '注册用户', '音乐分类', 'music_classification', '音乐分类', '/music_classification/table', '', '_blank', 0, 0, 0, 0, 'music_category', 'music_category', 'music_category', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (84, '注册用户', '音乐分类', 'music_classification', '音乐分类详情', '/music_classification/view', '', '_blank', 0, 0, 0, 0, 'music_category', 'music_category', 'music_category', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (85, '注册用户', '歌手管理', 'singer_management', '歌手管理', '/singer_management/table', '', '_blank', 0, 0, 0, 0, 'singer', 'singer', 'singer', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (86, '注册用户', '歌手管理', 'singer_management', '歌手管理详情', '/singer_management/view', '', '_blank', 0, 0, 0, 0, 'singer', 'singer', 'singer', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (87, '注册用户', '音乐库', 'music_library', '音乐库', '/music_library/table', '', '_blank', 0, 0, 0, 0, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{\"can_show_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (88, '注册用户', '音乐库', 'music_library', '音乐库详情', '/music_library/view', '', '_blank', 0, 0, 0, 0, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (89, '注册用户', '音乐库', 'music_library', '音乐库', '/music_library/list', 'top', '_blank', 1, 1, 1, 1, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (90, '注册用户', '音乐库', 'music_library', '音乐库详情', '/music_library/details', '', '_blank', 1, 1, 1, 1, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (91, '注册用户', '会员套餐', 'membership_package', '会员套餐', '/membership_package/table', '', '_blank', 0, 0, 0, 0, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{\"can_show_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (92, '注册用户', '会员套餐', 'membership_package', '会员套餐详情', '/membership_package/view', '', '_blank', 0, 0, 0, 0, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (93, '注册用户', '会员套餐', 'membership_package', '会员套餐', '/membership_package/list', 'top', '_blank', 1, 1, 1, 1, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (94, '注册用户', '会员套餐', 'membership_package', '会员套餐详情', '/membership_package/details', '', '_blank', 1, 1, 1, 1, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (95, '注册用户', '会员办理', 'member_handling', '会员办理', '/member_handling/table', '', '_blank', 0, 1, 0, 1, 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', NULL, '0', '{\"pay\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (96, '注册用户', '会员办理', 'member_handling', '会员办理详情', '/member_handling/view', '', '_blank', 0, 1, 0, 1, 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (97, '注册用户', '会员办理', 'member_handling', '会员办理编辑', '/member_handling/edit', '', '_blank', 1, 1, 1, 1, 'user,price,package_name', 'user,price,package_name', 'user,price,package_name', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (98, '注册用户', '会员乐库', 'member_music_library', '会员乐库', '/member_music_library/table', '', '_blank', 0, 0, 0, 0, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{\"can_show_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (99, '注册用户', '会员乐库', 'member_music_library', '会员乐库详情', '/member_music_library/view', '', '_blank', 0, 0, 0, 0, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (100, '注册用户', '会员乐库', 'member_music_library', '会员乐库', '/member_music_library/list', 'top', '_blank', 0, 0, 0, 0, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (101, '注册用户', '会员乐库', 'member_music_library', '会员乐库详情', '/member_music_library/details', '', '_blank', 0, 0, 0, 0, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{\"can_show_comment\":false,\"can_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (102, '注册用户', '会员', 'member', '会员', '/member/table', '', '_blank', 0, 0, 0, 0, 'expiration_time,membership_type', 'expiration_time,membership_type', 'expiration_time,membership_type', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (103, '注册用户', '会员', 'member', '会员详情', '/member/view', '', '_blank', 0, 0, 0, 0, 'expiration_time,membership_type', 'expiration_time,membership_type', 'expiration_time,membership_type', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (104, '注册用户', '我的收藏', 'collect', '我的收藏', '/collect/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (105, '注册用户', '评论', 'comment', '评论列表', '/comment/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (106, '注册用户', '评论', 'comment', '评论详情', '/comment/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (107, '注册用户', '评论', 'comment', '我的评论', '/comment/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (108, '注册用户', '评论', 'comment', '评论详情', '/comment/details', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (109, '注册用户', '论坛', 'forum', '校园超话', '/forum/table', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"print\":true,\"import_db\":true,\"export_db\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (110, '注册用户', '论坛', 'forum', '论坛详情', '/forum/view', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"print\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (111, '注册用户', '论坛', 'forum', '校园超话', '/forum/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (112, '注册用户', '论坛', 'forum', '论坛详情', '/forum/details', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (113, '注册用户', '论坛分类', 'forum_type', '论坛分类列表', '/forum_type/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (114, '注册用户', '论坛分类', 'forum_type', '论坛分类详情', '/forum_type/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (115, '注册用户', '新闻', 'article', '新闻列表', '/article/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false,\"import_db\":false,\"export_db\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (116, '注册用户', '新闻', 'article', '新闻详情', '/article/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (117, '注册用户', '新闻', 'article', '音乐资讯', '/article/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (118, '注册用户', '新闻', 'article', '新闻详情', '/article/details', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (119, '注册用户', '新闻分类', 'article_type', '新闻分类列表', '/article_type/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (120, '注册用户', '新闻分类', 'article_type', '新闻分类详情', '/article_type/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (121, '会员', '注册用户', 'registered_user', '注册用户', '/registered_user/table', '', '_blank', 0, 0, 0, 0, 'gender,age,member_or_not', 'gender,age,member_or_not', 'gender,age,member_or_not', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (122, '会员', '注册用户', 'registered_user', '注册用户详情', '/registered_user/view', '', '_blank', 0, 0, 0, 0, 'gender,age,member_or_not', 'gender,age,member_or_not', 'gender,age,member_or_not', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (123, '会员', '音乐分类', 'music_classification', '音乐分类', '/music_classification/table', '', '_blank', 0, 0, 0, 0, 'music_category', 'music_category', 'music_category', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (124, '会员', '音乐分类', 'music_classification', '音乐分类详情', '/music_classification/view', '', '_blank', 0, 0, 0, 0, 'music_category', 'music_category', 'music_category', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (125, '会员', '歌手管理', 'singer_management', '歌手管理', '/singer_management/table', '', '_blank', 0, 0, 0, 0, 'singer', 'singer', 'singer', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (126, '会员', '歌手管理', 'singer_management', '歌手管理详情', '/singer_management/view', '', '_blank', 0, 0, 0, 0, 'singer', 'singer', 'singer', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (127, '会员', '音乐库', 'music_library', '音乐库', '/music_library/table', '', '_blank', 0, 0, 0, 0, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{\"can_show_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (128, '会员', '音乐库', 'music_library', '音乐库详情', '/music_library/view', '', '_blank', 0, 0, 0, 0, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (129, '会员', '音乐库', 'music_library', '音乐库', '/music_library/list', 'top', '_blank', 1, 1, 1, 1, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (130, '会员', '音乐库', 'music_library', '音乐库详情', '/music_library/details', '', '_blank', 1, 1, 1, 1, 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', 'music_name,cover,music_category,singer,audio_frequency,issue_date,details', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (131, '会员', '会员套餐', 'membership_package', '会员套餐', '/membership_package/table', '', '_blank', 0, 0, 0, 0, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{\"can_show_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (132, '会员', '会员套餐', 'membership_package', '会员套餐详情', '/membership_package/view', '', '_blank', 0, 0, 0, 0, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (133, '会员', '会员套餐', 'membership_package', '会员套餐', '/membership_package/list', 'top', '_blank', 0, 0, 0, 0, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (134, '会员', '会员套餐', 'membership_package', '会员套餐详情', '/membership_package/details', '', '_blank', 0, 0, 0, 0, 'package_name,price,details', 'package_name,price,details', 'package_name,price,details', NULL, '0', '{\"can_show_comment\":false,\"can_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (135, '会员', '会员办理', 'member_handling', '会员办理', '/member_handling/table', '', '_blank', 0, 0, 0, 0, 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', NULL, '0', '{\"pay\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (136, '会员', '会员办理', 'member_handling', '会员办理详情', '/member_handling/view', '', '_blank', 0, 0, 0, 0, 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (137, '会员', '会员办理', 'member_handling', '会员办理编辑', '/member_handling/edit', '', '_blank', 0, 0, 0, 0, 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', 'package_name,price,user,member_account,initial_password,effective_date,due_date,contact_number', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (138, '会员', '会员乐库', 'member_music_library', '会员乐库', '/member_music_library/table', '', '_blank', 0, 0, 0, 1, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{\"can_show_comment\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (139, '会员', '会员乐库', 'member_music_library', '会员乐库详情', '/member_music_library/view', '', '_blank', 0, 0, 0, 1, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (140, '会员', '会员乐库', 'member_music_library', '会员乐库', '/member_music_library/list', 'top', '_blank', 1, 1, 1, 1, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (141, '会员', '会员乐库', 'member_music_library', '会员乐库详情', '/member_music_library/details', '', '_blank', 1, 1, 1, 1, 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', 'music_name,singer,audio_frequency,issue_date,music_category,cover,details', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (142, '会员', '会员', 'member', '会员', '/member/table', '', '_blank', 0, 0, 0, 0, 'expiration_time,membership_type', 'expiration_time,membership_type', 'expiration_time,membership_type', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (143, '会员', '会员', 'member', '会员详情', '/member/view', '', '_blank', 0, 0, 0, 0, 'expiration_time,membership_type', 'expiration_time,membership_type', 'expiration_time,membership_type', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (144, '会员', '我的收藏', 'collect', '我的收藏', '/collect/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (145, '会员', '评论', 'comment', '评论列表', '/comment/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (146, '会员', '评论', 'comment', '评论详情', '/comment/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (147, '会员', '评论', 'comment', '我的评论', '/comment/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (148, '会员', '评论', 'comment', '评论详情', '/comment/details', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (149, '会员', '论坛', 'forum', '校园超话', '/forum/table', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"print\":true,\"import_db\":true,\"export_db\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (150, '会员', '论坛', 'forum', '论坛详情', '/forum/view', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"print\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (151, '会员', '论坛', 'forum', '校园超话', '/forum/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (152, '会员', '论坛', 'forum', '论坛详情', '/forum/details', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (153, '会员', '论坛分类', 'forum_type', '论坛分类列表', '/forum_type/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (154, '会员', '论坛分类', 'forum_type', '论坛分类详情', '/forum_type/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (155, '会员', '新闻', 'article', '新闻列表', '/article/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false,\"import_db\":false,\"export_db\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (156, '会员', '新闻', 'article', '新闻详情', '/article/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (157, '会员', '新闻', 'article', '音乐资讯', '/article/list', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (158, '会员', '新闻', 'article', '新闻详情', '/article/details', '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"can_show_comment\":true,\"can_comment\":true}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (159, '会员', '新闻分类', 'article_type', '新闻分类列表', '/article_type/table', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `auth` VALUES (160, '会员', '新闻分类', 'article_type', '新闻分类详情', '/article_type/view', '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2025-04-08 16:35:38', '2025-04-08 16:35:38');

-- ----------------------------
-- Table structure for collect
-- ----------------------------
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect`  (
  `collect_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '收藏ID：',
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '收藏人ID：',
  `source_table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源表：',
  `source_field` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源字段：',
  `source_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '来源ID：',
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题：',
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '封面：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`collect_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '收藏：' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of collect
-- ----------------------------
INSERT INTO `collect` VALUES (1, 2, 'music_library', 'music_library_id', 9, '蝴蝶', '/upload/TianYi.jpg', '2025-04-10 12:15:34', '2025-04-26 13:56:49');
INSERT INTO `collect` VALUES (2, 2, 'music_library', 'music_library_id', 9, '蝴蝶', '/upload/TianYi.jpg', '2025-04-14 12:26:16', '2025-04-26 13:56:47');
INSERT INTO `collect` VALUES (3, 3, 'forum', 'forum_id', 5, 'Clannad', '/upload/00006.jpg', '2025-04-20 20:30:48', '2025-04-26 13:56:46');
INSERT INTO `collect` VALUES (4, 3, 'article', 'article_id', 6, '25时', '/upload/25时.jpg', '2025-04-20 20:31:15', '2025-04-26 13:56:43');
INSERT INTO `collect` VALUES (5, 4, 'music_library', 'music_library_id', 9, '蝴蝶', '/upload/TianYi.jpg', '2025-04-22 15:04:24', '2025-04-26 13:56:51');
INSERT INTO `collect` VALUES (6, 3, 'music_library', 'music_library_id', 1, '蝴蝶', '/upload/TianYi.jpg', '2025-04-26 13:40:17', '2025-04-26 13:56:57');

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `comment_id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '评论ID：',
  `user_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '评论人ID：',
  `reply_to_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '回复评论ID：空为0',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容：',
  `nickname` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '昵称：',
  `avatar` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像地址：[0,255]',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `source_table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源表：',
  `source_field` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源字段：',
  `source_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '来源ID：',
  PRIMARY KEY (`comment_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '评论：' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES (8, 4, 0, '<p>www</p><p><br></p>', 'Caligula', '/api/upload/admin.png', '2025-04-25 10:34:52', '2025-04-25 10:34:52', 'article', 'article_id', 6);
INSERT INTO `comment` VALUES (5, 2, 0, '<p>2222</p>', 'Sakura', '/api/upload/admin.png', '2025-04-10 12:04:00', '2025-04-10 12:04:00', 'forum', 'forum_id', 5);
INSERT INTO `comment` VALUES (4, 2, 0, '<p>3333</p>', 'Sakura', '/api/upload/admin.png', '2025-04-10 11:46:23', '2025-04-10 11:46:23', 'forum', 'forum_id', 5);

-- ----------------------------
-- Table structure for forum
-- ----------------------------
DROP TABLE IF EXISTS `forum`;
CREATE TABLE `forum`  (
  `forum_id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '论坛id',
  `display` smallint(5) UNSIGNED NOT NULL DEFAULT 100 COMMENT '排序',
  `user_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `nickname` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '昵称：[0,16]',
  `praise_len` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '点赞数',
  `hits` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '访问数',
  `title` varchar(125) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '标题',
  `keywords` varchar(125) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '关键词',
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '描述',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源地址',
  `tag` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标签',
  `img` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '封面图',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '正文',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `avatar` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '发帖人头像：',
  `type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0' COMMENT '论坛分类：[0,1000]用来搜索指定类型的论坛帖',
  PRIMARY KEY (`forum_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '论坛：' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of forum
-- ----------------------------
INSERT INTO `forum` VALUES (5, 0, 1, 'admin', 0, 690, 'Clannad', '', '', '', '人生', '/upload/00006.jpg', '', '2025-04-08 18:13:03', '2025-04-26 13:58:10', '/api/upload/avatar.jpg', '休闲');

-- ----------------------------
-- Table structure for forum_type
-- ----------------------------
DROP TABLE IF EXISTS `forum_type`;
CREATE TABLE `forum_type`  (
  `type_id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '分类ID：[0,10000]',
  `name` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '分类名称：[2,16]',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '描述：[0,255]描述该分类的作用',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '外链地址：[0,255]如果该分类是跳转到其他网站的情况下，就在该URL上设置',
  `father_id` smallint(5) UNSIGNED NOT NULL DEFAULT 0 COMMENT '上级分类ID：[0,32767]',
  `icon` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '分类图标：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`type_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '论坛频道：用于汇总浏览论坛，在不同频道下展示不同论坛。' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of forum_type
-- ----------------------------
INSERT INTO `forum_type` VALUES (2, '娱乐', 'hhhhh', '/article/list?type_id=2', 0, '', '2025-04-08 16:35:38', '2025-04-08 18:35:34');
INSERT INTO `forum_type` VALUES (4, '伤感', '', '', 0, '', '2025-04-10 12:05:48', '2025-04-10 12:05:48');

-- ----------------------------
-- Table structure for hits
-- ----------------------------
DROP TABLE IF EXISTS `hits`;
CREATE TABLE `hits`  (
  `hits_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '点赞ID：',
  `user_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '点赞人：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `source_table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源表：',
  `source_field` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源字段：',
  `source_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '来源ID：',
  PRIMARY KEY (`hits_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 196 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of hits
-- ----------------------------
INSERT INTO `hits` VALUES (1, 1, '2025-04-08 17:31:27', '2025-04-08 17:31:27', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (2, 1, '2025-04-08 18:05:30', '2025-04-08 18:05:30', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (3, 1, '2025-04-08 18:06:06', '2025-04-08 18:06:06', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (4, 1, '2025-04-08 18:06:26', '2025-04-08 18:06:26', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (5, 1, '2025-04-08 18:06:34', '2025-04-08 18:06:34', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (6, 1, '2025-04-08 18:06:49', '2025-04-08 18:06:49', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (7, 1, '2025-04-08 18:06:51', '2025-04-08 18:06:51', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (8, 1, '2025-04-08 18:07:40', '2025-04-08 18:07:40', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (9, 1, '2025-04-08 18:07:59', '2025-04-08 18:07:59', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (10, 1, '2025-04-08 18:08:49', '2025-04-08 18:08:49', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (11, 2, '2025-04-08 18:33:36', '2025-04-08 18:33:36', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (12, 2, '2025-04-08 18:46:57', '2025-04-08 18:46:57', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (13, 2, '2025-04-08 18:52:01', '2025-04-08 18:52:01', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (14, 2, '2025-04-08 18:52:06', '2025-04-08 18:52:06', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (15, 2, '2025-04-08 18:52:35', '2025-04-08 18:52:35', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (16, 2, '2025-04-08 19:04:23', '2025-04-08 19:04:23', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (17, 2, '2025-04-08 19:13:18', '2025-04-08 19:13:18', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (18, 2, '2025-04-09 12:40:22', '2025-04-09 12:40:22', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (19, 2, '2025-04-09 14:10:10', '2025-04-09 14:10:10', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (20, 2, '2025-04-09 14:13:05', '2025-04-09 14:13:05', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (21, 2, '2025-04-09 15:00:22', '2025-04-09 15:00:22', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (22, 2, '2025-04-09 16:55:47', '2025-04-09 16:55:47', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (23, 2, '2025-04-09 17:00:35', '2025-04-09 17:00:35', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (24, 2, '2025-04-09 17:00:41', '2025-04-09 17:00:41', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (25, 2, '2025-04-09 17:00:47', '2025-04-09 17:00:47', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (26, 2, '2025-04-09 17:00:53', '2025-04-09 17:00:53', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (27, 0, '2025-04-10 11:21:33', '2025-04-10 11:21:33', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (28, 0, '2025-04-10 11:21:44', '2025-04-10 11:21:44', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (29, 0, '2025-04-10 11:27:49', '2025-04-10 11:27:49', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (30, 2, '2025-04-10 11:48:07', '2025-04-10 11:48:07', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (31, 2, '2025-04-10 12:04:40', '2025-04-10 12:04:40', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (32, 2, '2025-04-10 12:15:21', '2025-04-10 12:15:21', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (33, 2, '2025-04-10 12:15:33', '2025-04-10 12:15:33', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (34, 2, '2025-04-10 12:17:17', '2025-04-10 12:17:17', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (35, 2, '2025-04-10 12:17:43', '2025-04-10 12:17:43', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (36, 2, '2025-04-10 12:17:49', '2025-04-10 12:17:49', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (37, 2, '2025-04-10 12:19:18', '2025-04-10 12:19:18', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (38, 2, '2025-04-10 12:20:17', '2025-04-10 12:20:17', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (39, 2, '2025-04-10 12:20:59', '2025-04-10 12:20:59', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (40, 2, '2025-04-14 12:26:13', '2025-04-14 12:26:13', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (41, 0, '2025-04-15 18:54:21', '2025-04-15 18:54:21', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (42, 2, '2025-04-15 19:03:06', '2025-04-15 19:03:06', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (43, 2, '2025-04-15 19:03:17', '2025-04-15 19:03:17', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (44, 2, '2025-04-15 19:30:00', '2025-04-15 19:30:00', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (45, 2, '2025-04-15 19:33:31', '2025-04-15 19:33:31', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (46, 2, '2025-04-15 19:33:36', '2025-04-15 19:33:36', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (47, 2, '2025-04-15 19:39:30', '2025-04-15 19:39:30', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (48, 2, '2025-04-15 20:06:12', '2025-04-15 20:06:12', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (49, 2, '2025-04-15 20:07:27', '2025-04-15 20:07:27', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (50, 2, '2025-04-15 20:15:23', '2025-04-15 20:15:23', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (51, 2, '2025-04-15 20:15:33', '2025-04-15 20:15:33', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (52, 2, '2025-04-15 20:15:37', '2025-04-15 20:15:37', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (53, 2, '2025-04-15 20:25:42', '2025-04-15 20:25:42', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (54, 2, '2025-04-15 20:25:50', '2025-04-15 20:25:50', 'music_library', 'music_library_id', 11);
INSERT INTO `hits` VALUES (55, 2, '2025-04-15 20:28:16', '2025-04-15 20:28:16', 'music_library', 'music_library_id', 12);
INSERT INTO `hits` VALUES (56, 2, '2025-04-15 20:31:57', '2025-04-15 20:31:57', 'music_library', 'music_library_id', 11);
INSERT INTO `hits` VALUES (57, 2, '2025-04-15 20:32:09', '2025-04-15 20:32:09', 'music_library', 'music_library_id', 11);
INSERT INTO `hits` VALUES (58, 2, '2025-04-15 20:33:27', '2025-04-15 20:33:27', 'music_library', 'music_library_id', 11);
INSERT INTO `hits` VALUES (59, 2, '2025-04-15 20:33:51', '2025-04-15 20:33:51', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (60, 2, '2025-04-15 20:35:40', '2025-04-15 20:35:40', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (61, 3, '2025-04-16 16:38:13', '2025-04-16 16:38:13', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (62, 3, '2025-04-16 16:38:17', '2025-04-16 16:38:17', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (63, 3, '2025-04-16 16:56:32', '2025-04-16 16:56:32', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (64, 3, '2025-04-16 17:11:26', '2025-04-16 17:11:26', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (65, 3, '2025-04-16 17:20:18', '2025-04-16 17:20:18', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (66, 4, '2025-04-16 17:30:16', '2025-04-16 17:30:16', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (67, 2, '2025-04-16 17:48:58', '2025-04-16 17:48:58', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (68, 2, '2025-04-16 17:49:02', '2025-04-16 17:49:02', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (69, 4, '2025-04-16 17:51:51', '2025-04-16 17:51:51', 'member_music_library', 'member_music_library_id', 9);
INSERT INTO `hits` VALUES (70, 4, '2025-04-16 17:55:29', '2025-04-16 17:55:29', 'music_library', 'music_library_id', 11);
INSERT INTO `hits` VALUES (71, 0, '2025-04-18 18:48:13', '2025-04-18 18:48:13', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (72, 3, '2025-04-18 18:50:08', '2025-04-18 18:50:08', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (73, 4, '2025-04-18 18:52:15', '2025-04-18 18:52:15', 'member_music_library', 'member_music_library_id', 9);
INSERT INTO `hits` VALUES (74, 4, '2025-04-18 18:55:11', '2025-04-18 18:55:11', 'member_music_library', 'member_music_library_id', 9);
INSERT INTO `hits` VALUES (75, 4, '2025-04-18 18:55:32', '2025-04-18 18:55:32', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (76, 4, '2025-04-18 18:57:53', '2025-04-18 18:57:53', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (77, 4, '2025-04-18 18:58:01', '2025-04-18 18:58:01', 'member_music_library', 'member_music_library_id', 9);
INSERT INTO `hits` VALUES (78, 4, '2025-04-18 19:05:24', '2025-04-18 19:05:24', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (79, 4, '2025-04-18 23:49:52', '2025-04-18 23:49:52', 'member_music_library', 'member_music_library_id', 9);
INSERT INTO `hits` VALUES (80, 4, '2025-04-19 12:16:18', '2025-04-19 12:16:18', 'member_music_library', 'member_music_library_id', 9);
INSERT INTO `hits` VALUES (81, 3, '2025-04-20 13:24:34', '2025-04-20 13:24:34', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (82, 3, '2025-04-20 13:24:39', '2025-04-20 13:24:39', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (83, 3, '2025-04-20 13:25:26', '2025-04-20 13:25:26', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (84, 3, '2025-04-20 13:51:59', '2025-04-20 13:51:59', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (85, 3, '2025-04-20 13:52:05', '2025-04-20 13:52:05', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (86, 3, '2025-04-20 13:52:20', '2025-04-20 13:52:20', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (87, 3, '2025-04-20 14:02:09', '2025-04-20 14:02:09', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (88, 3, '2025-04-20 14:02:20', '2025-04-20 14:02:20', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (89, 3, '2025-04-20 14:15:13', '2025-04-20 14:15:13', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (90, 3, '2025-04-20 14:15:18', '2025-04-20 14:15:18', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (91, 3, '2025-04-20 14:15:32', '2025-04-20 14:15:32', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (92, 3, '2025-04-20 14:15:34', '2025-04-20 14:15:34', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (93, 3, '2025-04-20 16:51:25', '2025-04-20 16:51:25', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (94, 3, '2025-04-20 20:29:43', '2025-04-20 20:29:43', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (95, 3, '2025-04-20 20:31:29', '2025-04-20 20:31:29', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (96, 3, '2025-04-20 20:31:34', '2025-04-20 20:31:34', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (97, 3, '2025-04-20 20:32:51', '2025-04-20 20:32:51', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (98, 4, '2025-04-22 14:53:39', '2025-04-22 14:53:39', 'member_music_library', 'member_music_library_id', 9);
INSERT INTO `hits` VALUES (99, 4, '2025-04-22 14:57:28', '2025-04-22 14:57:28', 'member_music_library', 'member_music_library_id', 9);
INSERT INTO `hits` VALUES (100, 4, '2025-04-22 14:59:53', '2025-04-22 14:59:53', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (101, 4, '2025-04-22 15:00:44', '2025-04-22 15:00:44', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (102, 4, '2025-04-22 17:23:34', '2025-04-22 17:23:34', 'music_library', 'music_library_id', 17);
INSERT INTO `hits` VALUES (103, 4, '2025-04-22 17:23:47', '2025-04-22 17:23:47', 'music_library', 'music_library_id', 16);
INSERT INTO `hits` VALUES (104, 3, '2025-04-23 15:47:48', '2025-04-23 15:47:48', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (105, 3, '2025-04-23 15:47:53', '2025-04-23 15:47:53', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (106, 3, '2025-04-23 15:48:32', '2025-04-23 15:48:32', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (107, 3, '2025-04-23 15:48:35', '2025-04-23 15:48:35', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (108, 3, '2025-04-23 15:48:36', '2025-04-23 15:48:36', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (109, 0, '2025-04-23 16:49:20', '2025-04-23 16:49:20', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (110, 4, '2025-04-24 15:17:38', '2025-04-24 15:17:38', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (111, 4, '2025-04-24 15:26:16', '2025-04-24 15:26:16', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (112, 4, '2025-04-24 15:32:38', '2025-04-24 15:32:38', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (113, 4, '2025-04-24 15:33:46', '2025-04-24 15:33:46', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (114, 4, '2025-04-24 15:45:38', '2025-04-24 15:45:38', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (115, 4, '2025-04-24 15:53:43', '2025-04-24 15:53:43', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (116, 4, '2025-04-24 15:59:12', '2025-04-24 15:59:12', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (117, 4, '2025-04-24 16:04:16', '2025-04-24 16:04:16', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (118, 4, '2025-04-24 16:04:19', '2025-04-24 16:04:19', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (119, 1, '2025-04-24 18:24:13', '2025-04-24 18:24:13', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (120, 1, '2025-04-24 18:30:06', '2025-04-24 18:30:06', 'music_library', 'music_library_id', 13);
INSERT INTO `hits` VALUES (121, 1, '2025-04-24 18:35:55', '2025-04-24 18:35:55', 'music_library', 'music_library_id', 13);
INSERT INTO `hits` VALUES (122, 1, '2025-04-24 18:37:30', '2025-04-24 18:37:30', 'music_library', 'music_library_id', 13);
INSERT INTO `hits` VALUES (123, 1, '2025-04-24 18:37:48', '2025-04-24 18:37:48', 'music_library', 'music_library_id', 16);
INSERT INTO `hits` VALUES (124, 1, '2025-04-24 18:50:25', '2025-04-24 18:50:25', 'music_library', 'music_library_id', 16);
INSERT INTO `hits` VALUES (125, 1, '2025-04-24 18:50:47', '2025-04-24 18:50:47', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (126, 1, '2025-04-24 19:53:14', '2025-04-24 19:53:14', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (127, 4, '2025-04-24 19:56:05', '2025-04-24 19:56:05', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (128, 4, '2025-04-24 20:10:40', '2025-04-24 20:10:40', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (129, 4, '2025-04-24 21:10:55', '2025-04-24 21:10:55', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (130, 0, '2025-04-25 10:23:01', '2025-04-25 10:23:01', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (131, 0, '2025-04-25 10:24:34', '2025-04-25 10:24:34', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (132, 0, '2025-04-25 10:34:31', '2025-04-25 10:34:31', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (133, 4, '2025-04-25 10:37:18', '2025-04-25 10:37:18', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (134, 4, '2025-04-25 10:37:31', '2025-04-25 10:37:31', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (135, 4, '2025-04-25 10:43:17', '2025-04-25 10:43:17', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (136, 4, '2025-04-25 10:45:29', '2025-04-25 10:45:29', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (137, 4, '2025-04-25 10:46:11', '2025-04-25 10:46:11', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (138, 4, '2025-04-25 10:46:17', '2025-04-25 10:46:17', 'member_music_library', 'member_music_library_id', 9);
INSERT INTO `hits` VALUES (139, 4, '2025-04-25 10:47:08', '2025-04-25 10:47:08', 'music_library', 'music_library_id', 17);
INSERT INTO `hits` VALUES (140, 4, '2025-04-25 10:52:39', '2025-04-25 10:52:39', 'music_library', 'music_library_id', 17);
INSERT INTO `hits` VALUES (141, 4, '2025-04-25 10:57:39', '2025-04-25 10:57:39', 'music_library', 'music_library_id', 17);
INSERT INTO `hits` VALUES (142, 4, '2025-04-25 10:58:00', '2025-04-25 10:58:00', 'music_library', 'music_library_id', 17);
INSERT INTO `hits` VALUES (143, 4, '2025-04-25 11:02:02', '2025-04-25 11:02:02', 'music_library', 'music_library_id', 17);
INSERT INTO `hits` VALUES (144, 4, '2025-04-25 11:06:46', '2025-04-25 11:06:46', 'music_library', 'music_library_id', 17);
INSERT INTO `hits` VALUES (145, 0, '2025-04-25 19:14:52', '2025-04-25 19:14:52', 'music_library', 'music_library_id', 10);
INSERT INTO `hits` VALUES (146, 0, '2025-04-25 19:14:58', '2025-04-25 19:14:58', 'music_library', 'music_library_id', 11);
INSERT INTO `hits` VALUES (147, 0, '2025-04-25 19:15:02', '2025-04-25 19:15:02', 'music_library', 'music_library_id', 17);
INSERT INTO `hits` VALUES (148, 4, '2025-04-25 21:26:14', '2025-04-25 21:26:14', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (149, 3, '2025-04-26 13:38:54', '2025-04-26 13:38:54', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (150, 3, '2025-04-26 13:39:36', '2025-04-26 13:39:36', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (151, 3, '2025-04-26 13:40:15', '2025-04-26 13:40:15', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (152, 3, '2025-04-26 13:52:22', '2025-04-26 13:52:22', 'music_library', 'music_library_id', 9);
INSERT INTO `hits` VALUES (153, 3, '2025-04-26 13:52:49', '2025-04-26 13:52:49', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (154, 3, '2025-04-26 14:01:14', '2025-04-26 14:01:14', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (155, 3, '2025-04-26 14:01:16', '2025-04-26 14:01:16', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (156, 3, '2025-04-26 14:01:18', '2025-04-26 14:01:18', 'music_library', 'music_library_id', 3);
INSERT INTO `hits` VALUES (157, 3, '2025-04-26 14:06:07', '2025-04-26 14:06:07', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (158, 3, '2025-04-26 14:09:32', '2025-04-26 14:09:32', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (159, 3, '2025-04-26 14:19:36', '2025-04-26 14:19:36', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (160, 3, '2025-04-26 14:41:00', '2025-04-26 14:41:00', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (161, 3, '2025-04-26 14:44:39', '2025-04-26 14:44:39', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (162, 3, '2025-04-26 14:45:29', '2025-04-26 14:45:29', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (163, 3, '2025-04-26 14:45:59', '2025-04-26 14:45:59', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (164, 3, '2025-04-26 14:46:31', '2025-04-26 14:46:31', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (165, 3, '2025-04-26 14:47:15', '2025-04-26 14:47:15', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (166, 3, '2025-04-26 15:02:40', '2025-04-26 15:02:40', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (167, 3, '2025-04-26 15:03:45', '2025-04-26 15:03:45', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (168, 3, '2025-04-26 15:08:38', '2025-04-26 15:08:38', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (169, 3, '2025-04-26 15:08:41', '2025-04-26 15:08:41', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (170, 3, '2025-04-26 15:13:56', '2025-04-26 15:13:56', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (171, 3, '2025-04-26 15:13:59', '2025-04-26 15:13:59', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (172, 3, '2025-04-26 15:14:33', '2025-04-26 15:14:33', 'music_library', 'music_library_id', 2);
INSERT INTO `hits` VALUES (173, 3, '2025-04-26 15:15:39', '2025-04-26 15:15:39', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (174, 3, '2025-04-26 15:16:05', '2025-04-26 15:16:05', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (175, 3, '2025-04-26 15:16:11', '2025-04-26 15:16:11', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (176, 3, '2025-04-27 13:52:53', '2025-04-27 13:52:53', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (177, 3, '2025-04-27 13:57:31', '2025-04-27 13:57:31', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (178, 3, '2025-04-27 14:09:45', '2025-04-27 14:09:45', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (179, 3, '2025-04-27 14:19:11', '2025-04-27 14:19:11', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (180, 3, '2025-04-27 14:32:09', '2025-04-27 14:32:09', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (181, 3, '2025-04-27 14:32:30', '2025-04-27 14:32:30', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (182, 3, '2025-04-27 14:32:41', '2025-04-27 14:32:41', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (183, 3, '2025-04-27 14:32:44', '2025-04-27 14:32:44', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (184, 3, '2025-04-27 14:32:51', '2025-04-27 14:32:51', 'member_music_library', 'member_music_library_id', 9);
INSERT INTO `hits` VALUES (185, 7, '2025-04-27 15:19:42', '2025-04-27 15:19:42', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (186, 7, '2025-04-27 15:19:55', '2025-04-27 15:19:55', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (187, 8, '2025-04-27 15:33:34', '2025-04-27 15:33:34', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (188, 8, '2025-04-27 15:34:58', '2025-04-27 15:34:58', 'membership_package', 'membership_package_id', 1);
INSERT INTO `hits` VALUES (189, 8, '2025-04-27 15:35:04', '2025-04-27 15:35:04', 'member_music_library', 'member_music_library_id', 9);
INSERT INTO `hits` VALUES (190, 8, '2025-04-27 15:35:42', '2025-04-27 15:35:42', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (191, 9, '2025-04-27 15:44:18', '2025-04-27 15:44:18', 'membership_package', 'membership_package_id', 2);
INSERT INTO `hits` VALUES (192, 9, '2025-04-27 15:45:36', '2025-04-27 15:45:36', 'music_library', 'music_library_id', 1);
INSERT INTO `hits` VALUES (193, 7, '2025-04-27 15:59:09', '2025-04-27 15:59:09', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (194, 7, '2025-04-27 16:32:52', '2025-04-27 16:32:52', 'membership_package', 'membership_package_id', 3);
INSERT INTO `hits` VALUES (195, 7, '2025-04-27 16:33:01', '2025-04-27 16:33:01', 'music_library', 'music_library_id', 3);

-- ----------------------------
-- Table structure for member
-- ----------------------------
DROP TABLE IF EXISTS `member`;
CREATE TABLE `member`  (
  `member_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '会员ID',
  `expiration_time` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '到期时间',
  `membership_type` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员类型',
  `examine_state` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '已通过' COMMENT '审核状态',
  `recommend` int(11) NOT NULL DEFAULT 0 COMMENT '智能推荐',
  `user_id` int(11) NOT NULL DEFAULT 0 COMMENT '用户ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`member_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '会员' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member
-- ----------------------------
INSERT INTO `member` VALUES (1, '2999-12-31', '年度会员', '已通过', 0, 4, '2025-04-16 17:29:42', '2025-04-23 17:10:51');

-- ----------------------------
-- Table structure for member_handling
-- ----------------------------
DROP TABLE IF EXISTS `member_handling`;
CREATE TABLE `member_handling`  (
  `member_handling_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '会员办理ID',
  `package_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '套餐名称',
  `price` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '价格',
  `user` int(11) NULL DEFAULT 0 COMMENT '用户',
  `member_account` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员账号',
  `effective_date` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '生效日期',
  `due_date` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '到期日期',
  `contact_number` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `pay_state` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '未支付' COMMENT '支付状态',
  `pay_type` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '支付类型: 微信、支付宝、网银',
  `recommend` int(11) NOT NULL DEFAULT 0 COMMENT '智能推荐',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `initial_password` int(255) NULL DEFAULT NULL,
  PRIMARY KEY (`member_handling_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '会员办理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member_handling
-- ----------------------------
INSERT INTO `member_handling` VALUES (23, '一年', '128', 7, 'sakura', '2025-04-27 07:59:12', '2026-04-27 07:59:12', NULL, '已支付', '在线支付', 0, '2025-04-27 15:59:12', '2025-04-27 16:25:47', NULL);

-- ----------------------------
-- Table structure for member_music_library
-- ----------------------------
DROP TABLE IF EXISTS `member_music_library`;
CREATE TABLE `member_music_library`  (
  `member_music_library_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '会员乐库ID',
  `music_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '音乐名称',
  `singer` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '歌手',
  `audio_frequency` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '音频',
  `issue_date` date NULL DEFAULT NULL COMMENT '发行日期',
  `music_category` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '音乐类别',
  `cover` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '封面',
  `details` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '详情',
  `hits` int(11) NOT NULL DEFAULT 0 COMMENT '点击数',
  `praise_len` int(11) NOT NULL DEFAULT 0 COMMENT '点赞数',
  `recommend` int(11) NOT NULL DEFAULT 0 COMMENT '智能推荐',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`member_music_library_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '会员乐库' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member_music_library
-- ----------------------------
INSERT INTO `member_music_library` VALUES (9, '天ノ弱', 'Akie秋绘', '/upload/Akie秋绘 - 天ノ弱 .mp3', '2022-01-26', '流行', '/upload/Akie秋绘.jpg', '<p>歌曲名也称：<span style=\"color: rgb(0, 0, 0);\">天生的弱者（胆小鬼）</span></p>', 11, 1, 0, '2025-04-16 16:55:36', '2025-04-27 15:35:11');

-- ----------------------------
-- Table structure for membership_package
-- ----------------------------
DROP TABLE IF EXISTS `membership_package`;
CREATE TABLE `membership_package`  (
  `membership_package_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '会员套餐ID',
  `package_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '套餐名称',
  `price` int(11) NULL DEFAULT 0 COMMENT '价格',
  `details` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '详情',
  `hits` int(11) NOT NULL DEFAULT 0 COMMENT '点击数',
  `recommend` int(11) NOT NULL DEFAULT 0 COMMENT '智能推荐',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`membership_package_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '会员套餐' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of membership_package
-- ----------------------------
INSERT INTO `membership_package` VALUES (1, '一个月', 15, '', 547, 0, '2025-04-08 16:35:38', '2025-04-27 15:34:58');
INSERT INTO `membership_package` VALUES (2, '三个月', 45, '', 776, 0, '2025-04-08 16:35:38', '2025-04-27 15:44:18');
INSERT INTO `membership_package` VALUES (3, '一年', 128, '\n', 467, 0, '2025-04-08 16:35:38', '2025-04-27 16:32:52');

-- ----------------------------
-- Table structure for music_classification
-- ----------------------------
DROP TABLE IF EXISTS `music_classification`;
CREATE TABLE `music_classification`  (
  `music_classification_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '音乐分类ID',
  `music_category` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '音乐类别',
  `recommend` int(11) NOT NULL DEFAULT 0 COMMENT '智能推荐',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`music_classification_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '音乐分类' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of music_classification
-- ----------------------------
INSERT INTO `music_classification` VALUES (1, 'ACG', 0, '2025-04-08 16:35:38', '2025-04-08 18:36:49');
INSERT INTO `music_classification` VALUES (2, '民谣', 0, '2025-04-08 16:35:38', '2025-04-08 18:36:57');
INSERT INTO `music_classification` VALUES (3, '纯音乐', 0, '2025-04-08 16:35:38', '2025-04-08 18:37:06');
INSERT INTO `music_classification` VALUES (7, '流行', 0, '2025-04-08 16:35:38', '2025-04-08 18:37:28');

-- ----------------------------
-- Table structure for music_library
-- ----------------------------
DROP TABLE IF EXISTS `music_library`;
CREATE TABLE `music_library`  (
  `music_library_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '音乐库ID',
  `music_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '音乐名称',
  `cover` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '封面',
  `music_category` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '音乐类别',
  `singer` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '歌手',
  `audio_frequency` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '音频',
  `issue_date` date NULL DEFAULT NULL COMMENT '发行日期',
  `details` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '详情',
  `hits` int(11) NOT NULL DEFAULT 0 COMMENT '点击数',
  `praise_len` int(11) NOT NULL DEFAULT 0 COMMENT '点赞数',
  `recommend` int(11) NOT NULL DEFAULT 0 COMMENT '智能推荐',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`music_library_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '音乐库' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of music_library
-- ----------------------------
INSERT INTO `music_library` VALUES (1, '蝴蝶', '/upload/TianYi.jpg', 'ACG', '洛天依', '/upload/蝴蝶.mp3', '2024-07-06', '', 59, 4, 0, '2025-04-08 18:51:56', '2025-04-27 15:45:36');
INSERT INTO `music_library` VALUES (2, '纪念', '/upload/雷心雨.jpg', '民谣', '雷心雨', '/upload/雷雨心 - 记念.mp3', '2014-08-28', '', 29, 1, 0, '2025-04-15 19:39:20', '2025-04-26 15:14:33');
INSERT INTO `music_library` VALUES (3, 'Old Memory', '/upload/Old Memory.jpg', '纯音乐', '市川淳', '/upload/市川淳 - Old Memory.mp3', '2011-02-23', '', 8, 1, 0, '2025-04-15 20:22:54', '2025-04-27 16:33:01');
INSERT INTO `music_library` VALUES (4, '余花にみとれて ', '/upload/25时.jpg', 'ACG', '25时', '/upload/25時-余花にみとれて.mp3', '2024-12-09', '', 1, 0, 0, '2025-04-15 20:28:11', '2025-04-26 13:59:15');
INSERT INTO `music_library` VALUES (5, 'Pray', '/upload/Akie秋绘.jpg', '流行', 'Akie秋绘', '/upload/Akie秋绘 - Pray.mp3', '2018-09-14', '', 3, 0, 0, '2025-04-16 16:54:15', '2025-04-26 13:59:15');
INSERT INTO `music_library` VALUES (6, '雨き声残響 ', '/upload/Akie秋绘.jpg', '流行', 'Akie秋绘', '/upload/Akie秋绘 - 雨き声残響 .mp3', '2021-01-26', '', 0, 0, 0, '2025-04-16 17:13:08', '2025-04-26 13:59:15');
INSERT INTO `music_library` VALUES (7, 'アスノヨゾラ哨戒班', '/upload/Akie秋绘.jpg', '流行', 'Akie秋绘', '/upload/Akie秋绘 - アスノヨゾラ哨戒班.mp3', '2017-03-12', '', 0, 0, 0, '2025-04-22 15:45:31', '2025-04-26 13:59:15');
INSERT INTO `music_library` VALUES (8, '明日世界が滅ぶなら', '/upload/花谱.jpg', '流行', '花谱', '/upload/花譜 - 明日世界が滅ぶなら.mp3', '2022-07-30', '', 3, 0, 0, '2025-04-22 16:00:15', '2025-04-26 13:59:15');
INSERT INTO `music_library` VALUES (9, '籠のなか', '/upload/chongshi.jpg', '纯音乐', '増田俊郎', '/upload/増田俊郎 - 「籠のなか」.mp3', '2006-02-23', '', 9, 0, 0, '2025-04-22 17:23:22', '2025-04-26 13:59:15');

-- ----------------------------
-- Table structure for nav_admin
-- ----------------------------
DROP TABLE IF EXISTS `nav_admin`;
CREATE TABLE `nav_admin`  (
  `admin_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`admin_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of nav_admin
-- ----------------------------

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `notice_id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '公告id：',
  `title` varchar(125) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '标题：',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '正文：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '公告：' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (1, '1', '<h4>但为君故，沉吟至今。</h4>', '2025-04-08 16:35:38', '2025-04-23 15:49:04');
INSERT INTO `notice` VALUES (5, ' 2', '<p>“<span style=\"color: rgb(25, 27, 31);\">布加迪威龙是世界上最快量产跑车，可它跑不过时光，也跑不过早已被注定的－－命运。</span>”</p>', '2025-04-15 19:32:45', '2025-04-23 15:49:07');

-- ----------------------------
-- Table structure for praise
-- ----------------------------
DROP TABLE IF EXISTS `praise`;
CREATE TABLE `praise`  (
  `praise_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '点赞ID：',
  `user_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '点赞人：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `source_table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源表：',
  `source_field` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源字段：',
  `source_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '来源ID：',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '点赞状态:1为点赞，0已取消',
  PRIMARY KEY (`praise_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 243 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '点赞：' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of praise
-- ----------------------------
INSERT INTO `praise` VALUES (2, 1, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'article', 'article_id', 7, 1);
INSERT INTO `praise` VALUES (25, 5, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'article', 'article_id', 9, 1);
INSERT INTO `praise` VALUES (26, 5, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'article', 'article_id', 7, 1);
INSERT INTO `praise` VALUES (27, 5, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'article', 'article_id', 7, 1);
INSERT INTO `praise` VALUES (44, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'forum', 'forum_id', 2, 1);
INSERT INTO `praise` VALUES (50, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'forum', 'forum_id', 2, 1);
INSERT INTO `praise` VALUES (54, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'article', 'article_id', 9, 1);
INSERT INTO `praise` VALUES (57, 0, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'article', 'article_id', 10, 1);
INSERT INTO `praise` VALUES (86, 0, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'article', 'article_id', 6, 1);
INSERT INTO `praise` VALUES (101, 7, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'article', 'article_id', 7, 1);
INSERT INTO `praise` VALUES (108, 2, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'article', 'article_id', 8, 1);
INSERT INTO `praise` VALUES (221, 0, '2025-04-08 16:35:38', '2025-04-08 16:35:38', 'article', 'article_id', 2, 1);
INSERT INTO `praise` VALUES (231, 2, '2025-04-14 12:26:17', '2025-04-14 12:26:17', 'music_library', 'music_library_id', 9, 1);
INSERT INTO `praise` VALUES (228, 2, '2025-04-10 12:15:25', '2025-04-10 12:15:25', 'music_library', 'music_library_id', 1, 1);
INSERT INTO `praise` VALUES (232, 4, '2025-04-16 17:55:32', '2025-04-16 17:55:32', 'music_library', 'music_library_id', 11, 1);
INSERT INTO `praise` VALUES (233, 3, '2025-04-20 20:31:14', '2025-04-20 20:31:14', 'article', 'article_id', 6, 1);
INSERT INTO `praise` VALUES (239, 4, '2025-04-25 21:26:17', '2025-04-25 21:26:17', 'music_library', 'music_library_id', 9, 1);
INSERT INTO `praise` VALUES (237, 4, '2025-04-22 15:05:06', '2025-04-22 15:05:06', 'article', 'article_id', 6, 1);
INSERT INTO `praise` VALUES (238, 1, '2025-04-24 18:51:00', '2025-04-24 18:51:00', 'music_library', 'music_library_id', 9, 1);
INSERT INTO `praise` VALUES (240, 3, '2025-04-26 13:39:12', '2025-04-26 13:39:12', 'music_library', 'music_library_id', 2, 1);
INSERT INTO `praise` VALUES (241, 3, '2025-04-26 14:06:11', '2025-04-26 14:06:11', 'music_library', 'music_library_id', 1, 1);
INSERT INTO `praise` VALUES (242, 8, '2025-04-27 15:35:11', '2025-04-27 15:35:11', 'member_music_library', 'member_music_library_id', 9, 1);

-- ----------------------------
-- Table structure for recommendation_log
-- ----------------------------
DROP TABLE IF EXISTS `recommendation_log`;
CREATE TABLE `recommendation_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `music_id` int(11) NOT NULL,
  `recommended_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `clicked` tinyint(4) NULL DEFAULT 0,
  `uninterested` tinyint(4) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 567 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of recommendation_log
-- ----------------------------
INSERT INTO `recommendation_log` VALUES (1, 3, 1, '2025-04-23 17:00:00', 0, 1);
INSERT INTO `recommendation_log` VALUES (2, 3, 9, '2025-04-24 19:20:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (3, 3, 10, '2025-04-24 19:20:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (4, 3, 11, '2025-04-24 19:20:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (5, 3, 13, '2025-04-24 19:20:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (6, 3, 16, '2025-04-24 19:20:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (7, 0, 9, '2025-04-24 19:58:22', 0, 0);
INSERT INTO `recommendation_log` VALUES (8, 0, 10, '2025-04-24 19:58:22', 0, 0);
INSERT INTO `recommendation_log` VALUES (9, 0, 11, '2025-04-24 19:58:22', 0, 0);
INSERT INTO `recommendation_log` VALUES (10, 0, 13, '2025-04-24 19:58:22', 0, 0);
INSERT INTO `recommendation_log` VALUES (11, 0, 16, '2025-04-24 19:58:22', 0, 0);
INSERT INTO `recommendation_log` VALUES (12, 0, 9, '2025-04-24 19:58:28', 0, 0);
INSERT INTO `recommendation_log` VALUES (13, 0, 10, '2025-04-24 19:58:28', 0, 0);
INSERT INTO `recommendation_log` VALUES (14, 0, 11, '2025-04-24 19:58:28', 0, 0);
INSERT INTO `recommendation_log` VALUES (15, 0, 13, '2025-04-24 19:58:28', 0, 0);
INSERT INTO `recommendation_log` VALUES (16, 0, 16, '2025-04-24 19:58:28', 0, 0);
INSERT INTO `recommendation_log` VALUES (17, 4, 9, '2025-04-24 19:58:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (18, 4, 10, '2025-04-24 19:58:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (19, 4, 11, '2025-04-24 19:58:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (20, 4, 13, '2025-04-24 19:58:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (21, 4, 16, '2025-04-24 19:58:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (22, 0, 9, '2025-04-24 20:04:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (23, 0, 10, '2025-04-24 20:04:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (24, 0, 11, '2025-04-24 20:04:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (25, 0, 13, '2025-04-24 20:04:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (26, 0, 16, '2025-04-24 20:04:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (27, 0, 9, '2025-04-24 20:10:19', 0, 0);
INSERT INTO `recommendation_log` VALUES (28, 0, 10, '2025-04-24 20:10:19', 0, 0);
INSERT INTO `recommendation_log` VALUES (29, 0, 11, '2025-04-24 20:10:19', 0, 0);
INSERT INTO `recommendation_log` VALUES (30, 0, 13, '2025-04-24 20:10:19', 0, 0);
INSERT INTO `recommendation_log` VALUES (31, 0, 16, '2025-04-24 20:10:19', 0, 0);
INSERT INTO `recommendation_log` VALUES (32, 4, 9, '2025-04-24 20:10:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (33, 4, 10, '2025-04-24 20:10:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (34, 4, 11, '2025-04-24 20:10:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (35, 4, 13, '2025-04-24 20:10:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (36, 4, 16, '2025-04-24 20:10:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (37, 4, 9, '2025-04-24 20:22:02', 0, 0);
INSERT INTO `recommendation_log` VALUES (38, 4, 10, '2025-04-24 20:22:02', 0, 0);
INSERT INTO `recommendation_log` VALUES (39, 4, 11, '2025-04-24 20:22:02', 0, 0);
INSERT INTO `recommendation_log` VALUES (40, 4, 13, '2025-04-24 20:22:02', 0, 0);
INSERT INTO `recommendation_log` VALUES (41, 4, 16, '2025-04-24 20:22:02', 0, 0);
INSERT INTO `recommendation_log` VALUES (42, 0, 9, '2025-04-24 20:22:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (43, 0, 10, '2025-04-24 20:22:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (44, 0, 11, '2025-04-24 20:22:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (45, 0, 13, '2025-04-24 20:22:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (46, 0, 16, '2025-04-24 20:22:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (47, 0, 9, '2025-04-24 20:23:04', 0, 0);
INSERT INTO `recommendation_log` VALUES (48, 0, 10, '2025-04-24 20:23:04', 0, 0);
INSERT INTO `recommendation_log` VALUES (49, 0, 11, '2025-04-24 20:23:04', 0, 0);
INSERT INTO `recommendation_log` VALUES (50, 0, 13, '2025-04-24 20:23:04', 0, 0);
INSERT INTO `recommendation_log` VALUES (51, 0, 16, '2025-04-24 20:23:04', 0, 0);
INSERT INTO `recommendation_log` VALUES (52, 4, 9, '2025-04-24 21:04:46', 0, 0);
INSERT INTO `recommendation_log` VALUES (53, 4, 10, '2025-04-24 21:04:46', 0, 0);
INSERT INTO `recommendation_log` VALUES (54, 4, 11, '2025-04-24 21:04:46', 0, 0);
INSERT INTO `recommendation_log` VALUES (55, 4, 13, '2025-04-24 21:04:46', 0, 0);
INSERT INTO `recommendation_log` VALUES (56, 4, 16, '2025-04-24 21:04:46', 0, 0);
INSERT INTO `recommendation_log` VALUES (57, 0, 9, '2025-04-24 21:05:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (58, 0, 10, '2025-04-24 21:05:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (59, 0, 11, '2025-04-24 21:05:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (60, 0, 13, '2025-04-24 21:05:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (61, 0, 16, '2025-04-24 21:05:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (62, 0, 9, '2025-04-24 21:08:14', 0, 0);
INSERT INTO `recommendation_log` VALUES (63, 0, 10, '2025-04-24 21:08:14', 0, 0);
INSERT INTO `recommendation_log` VALUES (64, 0, 11, '2025-04-24 21:08:14', 0, 0);
INSERT INTO `recommendation_log` VALUES (65, 0, 13, '2025-04-24 21:08:14', 0, 0);
INSERT INTO `recommendation_log` VALUES (66, 0, 16, '2025-04-24 21:08:14', 0, 0);
INSERT INTO `recommendation_log` VALUES (67, 4, 9, '2025-04-24 21:15:27', 0, 0);
INSERT INTO `recommendation_log` VALUES (68, 4, 10, '2025-04-24 21:15:27', 0, 0);
INSERT INTO `recommendation_log` VALUES (69, 4, 11, '2025-04-24 21:15:27', 0, 0);
INSERT INTO `recommendation_log` VALUES (70, 4, 13, '2025-04-24 21:15:27', 0, 0);
INSERT INTO `recommendation_log` VALUES (71, 4, 16, '2025-04-24 21:15:27', 0, 0);
INSERT INTO `recommendation_log` VALUES (72, 0, 9, '2025-04-24 21:15:30', 0, 0);
INSERT INTO `recommendation_log` VALUES (73, 0, 10, '2025-04-24 21:15:30', 0, 0);
INSERT INTO `recommendation_log` VALUES (74, 0, 11, '2025-04-24 21:15:30', 0, 0);
INSERT INTO `recommendation_log` VALUES (75, 0, 13, '2025-04-24 21:15:30', 0, 0);
INSERT INTO `recommendation_log` VALUES (76, 0, 16, '2025-04-24 21:15:30', 0, 0);
INSERT INTO `recommendation_log` VALUES (77, 0, 9, '2025-04-24 21:15:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (78, 0, 10, '2025-04-24 21:15:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (79, 0, 11, '2025-04-24 21:15:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (80, 0, 13, '2025-04-24 21:15:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (81, 0, 16, '2025-04-24 21:15:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (82, 0, 9, '2025-04-24 21:20:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (83, 0, 10, '2025-04-24 21:20:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (84, 0, 11, '2025-04-24 21:20:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (85, 0, 13, '2025-04-24 21:20:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (86, 0, 16, '2025-04-24 21:20:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (87, 4, 9, '2025-04-24 21:24:48', 0, 0);
INSERT INTO `recommendation_log` VALUES (88, 4, 10, '2025-04-24 21:24:48', 0, 0);
INSERT INTO `recommendation_log` VALUES (89, 4, 11, '2025-04-24 21:24:48', 0, 0);
INSERT INTO `recommendation_log` VALUES (90, 4, 13, '2025-04-24 21:24:48', 0, 0);
INSERT INTO `recommendation_log` VALUES (91, 4, 16, '2025-04-24 21:24:48', 0, 0);
INSERT INTO `recommendation_log` VALUES (92, 0, 9, '2025-04-24 21:24:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (93, 0, 10, '2025-04-24 21:24:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (94, 0, 11, '2025-04-24 21:24:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (95, 0, 13, '2025-04-24 21:24:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (96, 0, 16, '2025-04-24 21:24:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (97, 4, 9, '2025-04-24 21:25:04', 0, 0);
INSERT INTO `recommendation_log` VALUES (98, 4, 10, '2025-04-24 21:25:04', 0, 0);
INSERT INTO `recommendation_log` VALUES (99, 4, 11, '2025-04-24 21:25:04', 0, 0);
INSERT INTO `recommendation_log` VALUES (100, 4, 13, '2025-04-24 21:25:04', 0, 0);
INSERT INTO `recommendation_log` VALUES (101, 4, 16, '2025-04-24 21:25:04', 0, 0);
INSERT INTO `recommendation_log` VALUES (102, 4, 9, '2025-04-24 21:25:17', 0, 0);
INSERT INTO `recommendation_log` VALUES (103, 4, 10, '2025-04-24 21:25:17', 0, 0);
INSERT INTO `recommendation_log` VALUES (104, 4, 11, '2025-04-24 21:25:17', 0, 0);
INSERT INTO `recommendation_log` VALUES (105, 4, 13, '2025-04-24 21:25:17', 0, 0);
INSERT INTO `recommendation_log` VALUES (106, 4, 16, '2025-04-24 21:25:17', 0, 0);
INSERT INTO `recommendation_log` VALUES (107, 0, 9, '2025-04-24 21:48:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (108, 0, 10, '2025-04-24 21:48:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (109, 0, 11, '2025-04-24 21:48:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (110, 0, 13, '2025-04-24 21:48:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (111, 0, 16, '2025-04-24 21:48:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (112, 0, 9, '2025-04-24 21:48:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (113, 0, 10, '2025-04-24 21:48:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (114, 0, 11, '2025-04-24 21:48:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (115, 0, 13, '2025-04-24 21:48:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (116, 0, 16, '2025-04-24 21:48:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (117, 4, 9, '2025-04-24 21:59:30', 0, 0);
INSERT INTO `recommendation_log` VALUES (118, 4, 10, '2025-04-24 21:59:30', 0, 0);
INSERT INTO `recommendation_log` VALUES (119, 4, 11, '2025-04-24 21:59:30', 0, 0);
INSERT INTO `recommendation_log` VALUES (120, 4, 13, '2025-04-24 21:59:30', 0, 0);
INSERT INTO `recommendation_log` VALUES (121, 4, 16, '2025-04-24 21:59:30', 0, 0);
INSERT INTO `recommendation_log` VALUES (122, 0, 9, '2025-04-24 21:59:32', 0, 0);
INSERT INTO `recommendation_log` VALUES (123, 0, 10, '2025-04-24 21:59:32', 0, 0);
INSERT INTO `recommendation_log` VALUES (124, 0, 11, '2025-04-24 21:59:32', 0, 0);
INSERT INTO `recommendation_log` VALUES (125, 0, 13, '2025-04-24 21:59:32', 0, 0);
INSERT INTO `recommendation_log` VALUES (126, 0, 16, '2025-04-24 21:59:32', 0, 0);
INSERT INTO `recommendation_log` VALUES (127, 0, 9, '2025-04-24 21:59:36', 0, 0);
INSERT INTO `recommendation_log` VALUES (128, 0, 10, '2025-04-24 21:59:36', 0, 0);
INSERT INTO `recommendation_log` VALUES (129, 0, 11, '2025-04-24 21:59:36', 0, 0);
INSERT INTO `recommendation_log` VALUES (130, 0, 13, '2025-04-24 21:59:36', 0, 0);
INSERT INTO `recommendation_log` VALUES (131, 0, 16, '2025-04-24 21:59:36', 0, 0);
INSERT INTO `recommendation_log` VALUES (132, 4, 9, '2025-04-24 22:00:48', 0, 0);
INSERT INTO `recommendation_log` VALUES (133, 4, 10, '2025-04-24 22:00:48', 0, 0);
INSERT INTO `recommendation_log` VALUES (134, 4, 11, '2025-04-24 22:00:48', 0, 0);
INSERT INTO `recommendation_log` VALUES (135, 4, 13, '2025-04-24 22:00:48', 0, 0);
INSERT INTO `recommendation_log` VALUES (136, 4, 16, '2025-04-24 22:00:48', 0, 0);
INSERT INTO `recommendation_log` VALUES (137, 0, 9, '2025-04-24 22:00:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (138, 0, 10, '2025-04-24 22:00:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (139, 0, 11, '2025-04-24 22:00:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (140, 0, 13, '2025-04-24 22:00:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (141, 0, 16, '2025-04-24 22:00:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (142, 4, 9, '2025-04-24 22:16:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (143, 4, 10, '2025-04-24 22:16:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (144, 4, 11, '2025-04-24 22:16:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (145, 4, 13, '2025-04-24 22:16:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (146, 4, 16, '2025-04-24 22:16:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (147, 0, 9, '2025-04-24 22:16:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (148, 0, 10, '2025-04-24 22:16:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (149, 0, 11, '2025-04-24 22:16:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (150, 0, 13, '2025-04-24 22:16:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (151, 0, 16, '2025-04-24 22:16:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (152, 4, 9, '2025-04-24 22:16:25', 0, 0);
INSERT INTO `recommendation_log` VALUES (153, 4, 10, '2025-04-24 22:16:25', 0, 0);
INSERT INTO `recommendation_log` VALUES (154, 4, 11, '2025-04-24 22:16:25', 0, 0);
INSERT INTO `recommendation_log` VALUES (155, 4, 13, '2025-04-24 22:16:25', 0, 0);
INSERT INTO `recommendation_log` VALUES (156, 4, 16, '2025-04-24 22:16:25', 0, 0);
INSERT INTO `recommendation_log` VALUES (157, 0, 9, '2025-04-24 22:16:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (158, 0, 10, '2025-04-24 22:16:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (159, 0, 11, '2025-04-24 22:16:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (160, 0, 13, '2025-04-24 22:16:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (161, 0, 16, '2025-04-24 22:16:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (162, 0, 9, '2025-04-24 22:25:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (163, 0, 10, '2025-04-24 22:25:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (164, 0, 11, '2025-04-24 22:25:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (165, 0, 13, '2025-04-24 22:25:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (166, 0, 16, '2025-04-24 22:25:06', 0, 0);
INSERT INTO `recommendation_log` VALUES (167, 4, 9, '2025-04-24 22:25:38', 0, 0);
INSERT INTO `recommendation_log` VALUES (168, 4, 10, '2025-04-24 22:25:38', 0, 0);
INSERT INTO `recommendation_log` VALUES (169, 4, 11, '2025-04-24 22:25:38', 0, 0);
INSERT INTO `recommendation_log` VALUES (170, 4, 13, '2025-04-24 22:25:38', 0, 0);
INSERT INTO `recommendation_log` VALUES (171, 4, 16, '2025-04-24 22:25:38', 0, 0);
INSERT INTO `recommendation_log` VALUES (172, 0, 9, '2025-04-24 22:26:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (173, 0, 10, '2025-04-24 22:26:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (174, 0, 11, '2025-04-24 22:26:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (175, 0, 13, '2025-04-24 22:26:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (176, 0, 16, '2025-04-24 22:26:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (177, 0, 9, '2025-04-24 22:43:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (178, 0, 10, '2025-04-24 22:43:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (179, 0, 11, '2025-04-24 22:43:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (180, 0, 13, '2025-04-24 22:43:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (181, 0, 16, '2025-04-24 22:43:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (182, 0, 9, '2025-04-24 23:30:38', 0, 0);
INSERT INTO `recommendation_log` VALUES (183, 0, 10, '2025-04-24 23:30:38', 0, 0);
INSERT INTO `recommendation_log` VALUES (184, 0, 11, '2025-04-24 23:30:38', 0, 0);
INSERT INTO `recommendation_log` VALUES (185, 0, 13, '2025-04-24 23:30:38', 0, 0);
INSERT INTO `recommendation_log` VALUES (186, 0, 16, '2025-04-24 23:30:38', 0, 0);
INSERT INTO `recommendation_log` VALUES (187, 0, 9, '2025-04-24 23:41:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (188, 0, 10, '2025-04-24 23:41:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (189, 0, 11, '2025-04-24 23:41:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (190, 0, 13, '2025-04-24 23:41:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (191, 0, 16, '2025-04-24 23:41:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (192, 0, 9, '2025-04-24 23:58:43', 0, 0);
INSERT INTO `recommendation_log` VALUES (193, 0, 10, '2025-04-24 23:58:43', 0, 0);
INSERT INTO `recommendation_log` VALUES (194, 0, 11, '2025-04-24 23:58:43', 0, 0);
INSERT INTO `recommendation_log` VALUES (195, 0, 13, '2025-04-24 23:58:43', 0, 0);
INSERT INTO `recommendation_log` VALUES (196, 0, 16, '2025-04-24 23:58:43', 0, 0);
INSERT INTO `recommendation_log` VALUES (197, 0, 9, '2025-04-25 00:39:59', 0, 0);
INSERT INTO `recommendation_log` VALUES (198, 0, 10, '2025-04-25 00:39:59', 0, 0);
INSERT INTO `recommendation_log` VALUES (199, 0, 11, '2025-04-25 00:39:59', 0, 0);
INSERT INTO `recommendation_log` VALUES (200, 0, 13, '2025-04-25 00:39:59', 0, 0);
INSERT INTO `recommendation_log` VALUES (201, 0, 16, '2025-04-25 00:39:59', 0, 0);
INSERT INTO `recommendation_log` VALUES (202, 0, 9, '2025-04-25 00:47:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (203, 0, 10, '2025-04-25 00:47:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (204, 0, 11, '2025-04-25 00:47:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (205, 0, 13, '2025-04-25 00:47:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (206, 0, 16, '2025-04-25 00:47:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (207, 0, 9, '2025-04-25 00:49:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (208, 0, 10, '2025-04-25 00:49:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (209, 0, 11, '2025-04-25 00:49:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (210, 0, 13, '2025-04-25 00:49:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (211, 0, 16, '2025-04-25 00:49:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (212, 0, 9, '2025-04-25 00:51:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (213, 0, 10, '2025-04-25 00:51:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (214, 0, 11, '2025-04-25 00:51:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (215, 0, 13, '2025-04-25 00:51:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (216, 0, 16, '2025-04-25 00:51:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (217, 0, 9, '2025-04-25 00:52:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (218, 0, 10, '2025-04-25 00:52:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (219, 0, 11, '2025-04-25 00:52:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (220, 0, 13, '2025-04-25 00:52:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (221, 0, 16, '2025-04-25 00:52:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (222, 0, 9, '2025-04-25 00:53:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (223, 0, 10, '2025-04-25 00:53:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (224, 0, 11, '2025-04-25 00:53:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (225, 0, 13, '2025-04-25 00:53:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (226, 0, 16, '2025-04-25 00:53:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (227, 0, 9, '2025-04-25 00:56:54', 0, 0);
INSERT INTO `recommendation_log` VALUES (228, 0, 10, '2025-04-25 00:56:54', 0, 0);
INSERT INTO `recommendation_log` VALUES (229, 0, 11, '2025-04-25 00:56:54', 0, 0);
INSERT INTO `recommendation_log` VALUES (230, 0, 13, '2025-04-25 00:56:54', 0, 0);
INSERT INTO `recommendation_log` VALUES (231, 0, 16, '2025-04-25 00:56:54', 0, 0);
INSERT INTO `recommendation_log` VALUES (232, 0, 9, '2025-04-25 01:01:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (233, 0, 10, '2025-04-25 01:01:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (234, 0, 11, '2025-04-25 01:01:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (235, 0, 13, '2025-04-25 01:01:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (236, 0, 16, '2025-04-25 01:01:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (237, 0, 9, '2025-04-25 01:08:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (238, 0, 10, '2025-04-25 01:08:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (239, 0, 11, '2025-04-25 01:08:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (240, 0, 13, '2025-04-25 01:08:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (241, 0, 16, '2025-04-25 01:08:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (242, 0, 9, '2025-04-25 01:09:17', 0, 0);
INSERT INTO `recommendation_log` VALUES (243, 0, 10, '2025-04-25 01:09:17', 0, 0);
INSERT INTO `recommendation_log` VALUES (244, 0, 11, '2025-04-25 01:09:17', 0, 0);
INSERT INTO `recommendation_log` VALUES (245, 0, 13, '2025-04-25 01:09:17', 0, 0);
INSERT INTO `recommendation_log` VALUES (246, 0, 16, '2025-04-25 01:09:17', 0, 0);
INSERT INTO `recommendation_log` VALUES (247, 0, 9, '2025-04-25 10:18:23', 0, 0);
INSERT INTO `recommendation_log` VALUES (248, 0, 10, '2025-04-25 10:18:23', 0, 0);
INSERT INTO `recommendation_log` VALUES (249, 0, 11, '2025-04-25 10:18:23', 0, 0);
INSERT INTO `recommendation_log` VALUES (250, 0, 13, '2025-04-25 10:18:23', 0, 0);
INSERT INTO `recommendation_log` VALUES (251, 0, 16, '2025-04-25 10:18:23', 0, 0);
INSERT INTO `recommendation_log` VALUES (252, 0, 9, '2025-04-25 10:22:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (253, 0, 10, '2025-04-25 10:22:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (254, 0, 11, '2025-04-25 10:22:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (255, 0, 13, '2025-04-25 10:22:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (256, 0, 16, '2025-04-25 10:22:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (257, 0, 9, '2025-04-25 10:22:59', 0, 0);
INSERT INTO `recommendation_log` VALUES (258, 0, 10, '2025-04-25 10:22:59', 0, 0);
INSERT INTO `recommendation_log` VALUES (259, 0, 11, '2025-04-25 10:22:59', 0, 0);
INSERT INTO `recommendation_log` VALUES (260, 0, 13, '2025-04-25 10:22:59', 0, 0);
INSERT INTO `recommendation_log` VALUES (261, 0, 16, '2025-04-25 10:22:59', 0, 0);
INSERT INTO `recommendation_log` VALUES (262, 0, 9, '2025-04-25 10:34:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (263, 0, 10, '2025-04-25 10:34:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (264, 0, 11, '2025-04-25 10:34:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (265, 0, 13, '2025-04-25 10:34:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (266, 0, 16, '2025-04-25 10:34:26', 0, 0);
INSERT INTO `recommendation_log` VALUES (267, 4, 9, '2025-04-25 10:34:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (268, 4, 10, '2025-04-25 10:34:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (269, 4, 11, '2025-04-25 10:34:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (270, 4, 13, '2025-04-25 10:34:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (271, 4, 16, '2025-04-25 10:34:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (272, 4, 9, '2025-04-25 10:37:15', 0, 0);
INSERT INTO `recommendation_log` VALUES (273, 4, 10, '2025-04-25 10:37:15', 0, 0);
INSERT INTO `recommendation_log` VALUES (274, 4, 11, '2025-04-25 10:37:15', 0, 0);
INSERT INTO `recommendation_log` VALUES (275, 4, 13, '2025-04-25 10:37:15', 0, 0);
INSERT INTO `recommendation_log` VALUES (276, 4, 16, '2025-04-25 10:37:15', 0, 0);
INSERT INTO `recommendation_log` VALUES (277, 4, 9, '2025-04-25 10:46:20', 0, 0);
INSERT INTO `recommendation_log` VALUES (278, 4, 10, '2025-04-25 10:46:20', 0, 0);
INSERT INTO `recommendation_log` VALUES (279, 4, 11, '2025-04-25 10:46:20', 0, 0);
INSERT INTO `recommendation_log` VALUES (280, 4, 13, '2025-04-25 10:46:20', 0, 0);
INSERT INTO `recommendation_log` VALUES (281, 4, 16, '2025-04-25 10:46:20', 0, 0);
INSERT INTO `recommendation_log` VALUES (282, 4, 9, '2025-04-25 10:51:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (283, 4, 10, '2025-04-25 10:51:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (284, 4, 11, '2025-04-25 10:51:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (285, 4, 13, '2025-04-25 10:51:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (286, 4, 16, '2025-04-25 10:51:40', 0, 0);
INSERT INTO `recommendation_log` VALUES (287, 4, 9, '2025-04-25 15:11:07', 0, 0);
INSERT INTO `recommendation_log` VALUES (288, 4, 10, '2025-04-25 15:11:08', 0, 0);
INSERT INTO `recommendation_log` VALUES (289, 4, 17, '2025-04-25 15:11:08', 0, 0);
INSERT INTO `recommendation_log` VALUES (290, 4, 11, '2025-04-25 15:11:08', 0, 0);
INSERT INTO `recommendation_log` VALUES (291, 4, 13, '2025-04-25 15:11:08', 0, 0);
INSERT INTO `recommendation_log` VALUES (292, 4, 9, '2025-04-25 16:31:50', 0, 0);
INSERT INTO `recommendation_log` VALUES (293, 4, 10, '2025-04-25 16:31:50', 0, 0);
INSERT INTO `recommendation_log` VALUES (294, 4, 17, '2025-04-25 16:31:50', 0, 0);
INSERT INTO `recommendation_log` VALUES (295, 4, 11, '2025-04-25 16:31:50', 0, 0);
INSERT INTO `recommendation_log` VALUES (296, 4, 13, '2025-04-25 16:31:50', 0, 0);
INSERT INTO `recommendation_log` VALUES (297, 0, 9, '2025-04-25 19:00:56', 0, 0);
INSERT INTO `recommendation_log` VALUES (298, 0, 10, '2025-04-25 19:00:56', 0, 0);
INSERT INTO `recommendation_log` VALUES (299, 0, 17, '2025-04-25 19:00:56', 0, 0);
INSERT INTO `recommendation_log` VALUES (300, 0, 11, '2025-04-25 19:00:56', 0, 0);
INSERT INTO `recommendation_log` VALUES (301, 0, 13, '2025-04-25 19:00:56', 0, 0);
INSERT INTO `recommendation_log` VALUES (302, 0, 9, '2025-04-25 19:14:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (303, 0, 10, '2025-04-25 19:14:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (304, 0, 17, '2025-04-25 19:14:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (305, 0, 11, '2025-04-25 19:14:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (306, 0, 13, '2025-04-25 19:14:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (307, 0, 9, '2025-04-25 21:15:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (308, 0, 10, '2025-04-25 21:15:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (309, 0, 17, '2025-04-25 21:15:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (310, 0, 11, '2025-04-25 21:15:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (311, 0, 13, '2025-04-25 21:15:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (312, 0, 9, '2025-04-25 21:21:56', 0, 0);
INSERT INTO `recommendation_log` VALUES (313, 0, 10, '2025-04-25 21:21:56', 0, 0);
INSERT INTO `recommendation_log` VALUES (314, 0, 17, '2025-04-25 21:21:56', 0, 0);
INSERT INTO `recommendation_log` VALUES (315, 0, 11, '2025-04-25 21:21:56', 0, 0);
INSERT INTO `recommendation_log` VALUES (316, 0, 13, '2025-04-25 21:21:56', 0, 0);
INSERT INTO `recommendation_log` VALUES (317, 4, 9, '2025-04-25 21:25:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (318, 4, 10, '2025-04-25 21:25:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (319, 4, 17, '2025-04-25 21:25:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (320, 4, 11, '2025-04-25 21:25:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (321, 4, 13, '2025-04-25 21:25:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (322, 0, 1, '2025-04-26 13:37:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (323, 0, 2, '2025-04-26 13:37:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (324, 0, 9, '2025-04-26 13:37:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (325, 0, 3, '2025-04-26 13:37:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (326, 0, 5, '2025-04-26 13:37:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (327, 3, 2, '2025-04-26 13:38:44', 0, 0);
INSERT INTO `recommendation_log` VALUES (328, 3, 9, '2025-04-26 13:38:44', 0, 0);
INSERT INTO `recommendation_log` VALUES (329, 3, 3, '2025-04-26 13:38:44', 0, 0);
INSERT INTO `recommendation_log` VALUES (330, 3, 5, '2025-04-26 13:38:44', 0, 0);
INSERT INTO `recommendation_log` VALUES (331, 3, 8, '2025-04-26 13:38:44', 0, 0);
INSERT INTO `recommendation_log` VALUES (332, 0, 1, '2025-04-26 13:39:31', 0, 0);
INSERT INTO `recommendation_log` VALUES (333, 0, 2, '2025-04-26 13:39:31', 0, 0);
INSERT INTO `recommendation_log` VALUES (334, 0, 9, '2025-04-26 13:39:31', 0, 0);
INSERT INTO `recommendation_log` VALUES (335, 0, 3, '2025-04-26 13:39:31', 0, 0);
INSERT INTO `recommendation_log` VALUES (336, 0, 5, '2025-04-26 13:39:31', 0, 0);
INSERT INTO `recommendation_log` VALUES (337, 3, 2, '2025-04-26 13:52:20', 0, 0);
INSERT INTO `recommendation_log` VALUES (338, 3, 9, '2025-04-26 13:52:20', 0, 0);
INSERT INTO `recommendation_log` VALUES (339, 3, 3, '2025-04-26 13:52:20', 0, 0);
INSERT INTO `recommendation_log` VALUES (340, 3, 5, '2025-04-26 13:52:20', 0, 0);
INSERT INTO `recommendation_log` VALUES (341, 3, 8, '2025-04-26 13:52:20', 0, 0);
INSERT INTO `recommendation_log` VALUES (342, 3, 2, '2025-04-26 13:52:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (343, 3, 9, '2025-04-26 13:52:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (344, 3, 3, '2025-04-26 13:52:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (345, 3, 5, '2025-04-26 13:52:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (346, 3, 8, '2025-04-26 13:52:42', 0, 0);
INSERT INTO `recommendation_log` VALUES (347, 0, 1, '2025-04-26 13:52:44', 0, 0);
INSERT INTO `recommendation_log` VALUES (348, 0, 2, '2025-04-26 13:52:44', 0, 0);
INSERT INTO `recommendation_log` VALUES (349, 0, 9, '2025-04-26 13:52:44', 0, 0);
INSERT INTO `recommendation_log` VALUES (350, 0, 3, '2025-04-26 13:52:44', 0, 0);
INSERT INTO `recommendation_log` VALUES (351, 0, 5, '2025-04-26 13:52:44', 0, 0);
INSERT INTO `recommendation_log` VALUES (352, 3, 2, '2025-04-26 14:01:12', 0, 0);
INSERT INTO `recommendation_log` VALUES (353, 3, 9, '2025-04-26 14:01:12', 0, 0);
INSERT INTO `recommendation_log` VALUES (354, 3, 3, '2025-04-26 14:01:12', 0, 0);
INSERT INTO `recommendation_log` VALUES (355, 3, 5, '2025-04-26 14:01:12', 0, 0);
INSERT INTO `recommendation_log` VALUES (356, 3, 8, '2025-04-26 14:01:12', 0, 0);
INSERT INTO `recommendation_log` VALUES (357, 0, 1, '2025-04-26 14:05:50', 0, 0);
INSERT INTO `recommendation_log` VALUES (358, 0, 2, '2025-04-26 14:05:50', 0, 0);
INSERT INTO `recommendation_log` VALUES (359, 0, 9, '2025-04-26 14:05:50', 0, 0);
INSERT INTO `recommendation_log` VALUES (360, 0, 3, '2025-04-26 14:05:50', 0, 0);
INSERT INTO `recommendation_log` VALUES (361, 0, 5, '2025-04-26 14:05:50', 0, 0);
INSERT INTO `recommendation_log` VALUES (362, 3, 1, '2025-04-26 14:09:29', 0, 0);
INSERT INTO `recommendation_log` VALUES (363, 3, 2, '2025-04-26 14:09:29', 0, 0);
INSERT INTO `recommendation_log` VALUES (364, 3, 9, '2025-04-26 14:09:29', 0, 0);
INSERT INTO `recommendation_log` VALUES (365, 3, 3, '2025-04-26 14:09:29', 0, 0);
INSERT INTO `recommendation_log` VALUES (366, 3, 5, '2025-04-26 14:09:29', 0, 0);
INSERT INTO `recommendation_log` VALUES (367, 0, 1, '2025-04-26 14:44:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (368, 0, 2, '2025-04-26 14:44:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (369, 0, 9, '2025-04-26 14:44:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (370, 0, 3, '2025-04-26 14:44:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (371, 0, 5, '2025-04-26 14:44:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (372, 0, 1, '2025-04-26 15:15:25', 0, 0);
INSERT INTO `recommendation_log` VALUES (373, 0, 2, '2025-04-26 15:15:25', 0, 0);
INSERT INTO `recommendation_log` VALUES (374, 0, 9, '2025-04-26 15:15:25', 0, 0);
INSERT INTO `recommendation_log` VALUES (375, 0, 3, '2025-04-26 15:15:25', 0, 0);
INSERT INTO `recommendation_log` VALUES (376, 0, 5, '2025-04-26 15:15:25', 0, 0);
INSERT INTO `recommendation_log` VALUES (377, 0, 1, '2025-04-27 13:52:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (378, 0, 2, '2025-04-27 13:52:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (379, 0, 9, '2025-04-27 13:52:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (380, 0, 3, '2025-04-27 13:52:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (381, 0, 5, '2025-04-27 13:52:34', 0, 0);
INSERT INTO `recommendation_log` VALUES (382, 3, 1, '2025-04-27 13:52:43', 0, 0);
INSERT INTO `recommendation_log` VALUES (383, 3, 2, '2025-04-27 13:52:43', 0, 0);
INSERT INTO `recommendation_log` VALUES (384, 3, 9, '2025-04-27 13:52:43', 0, 0);
INSERT INTO `recommendation_log` VALUES (385, 3, 3, '2025-04-27 13:52:43', 0, 0);
INSERT INTO `recommendation_log` VALUES (386, 3, 5, '2025-04-27 13:52:43', 0, 0);
INSERT INTO `recommendation_log` VALUES (387, 0, 1, '2025-04-27 13:52:46', 0, 0);
INSERT INTO `recommendation_log` VALUES (388, 0, 2, '2025-04-27 13:52:46', 0, 0);
INSERT INTO `recommendation_log` VALUES (389, 0, 9, '2025-04-27 13:52:46', 0, 0);
INSERT INTO `recommendation_log` VALUES (390, 0, 3, '2025-04-27 13:52:46', 0, 0);
INSERT INTO `recommendation_log` VALUES (391, 0, 5, '2025-04-27 13:52:46', 0, 0);
INSERT INTO `recommendation_log` VALUES (392, 0, 1, '2025-04-27 13:57:36', 0, 0);
INSERT INTO `recommendation_log` VALUES (393, 0, 2, '2025-04-27 13:57:36', 0, 0);
INSERT INTO `recommendation_log` VALUES (394, 0, 9, '2025-04-27 13:57:36', 0, 0);
INSERT INTO `recommendation_log` VALUES (395, 0, 3, '2025-04-27 13:57:36', 0, 0);
INSERT INTO `recommendation_log` VALUES (396, 0, 5, '2025-04-27 13:57:36', 0, 0);
INSERT INTO `recommendation_log` VALUES (397, 0, 1, '2025-04-27 14:09:18', 0, 0);
INSERT INTO `recommendation_log` VALUES (398, 0, 2, '2025-04-27 14:09:18', 0, 0);
INSERT INTO `recommendation_log` VALUES (399, 0, 9, '2025-04-27 14:09:18', 0, 0);
INSERT INTO `recommendation_log` VALUES (400, 0, 3, '2025-04-27 14:09:18', 0, 0);
INSERT INTO `recommendation_log` VALUES (401, 0, 5, '2025-04-27 14:09:18', 0, 0);
INSERT INTO `recommendation_log` VALUES (402, 3, 1, '2025-04-27 14:32:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (403, 3, 2, '2025-04-27 14:32:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (404, 3, 9, '2025-04-27 14:32:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (405, 3, 3, '2025-04-27 14:32:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (406, 3, 5, '2025-04-27 14:32:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (407, 0, 1, '2025-04-27 14:34:05', 0, 0);
INSERT INTO `recommendation_log` VALUES (408, 0, 2, '2025-04-27 14:34:05', 0, 0);
INSERT INTO `recommendation_log` VALUES (409, 0, 9, '2025-04-27 14:34:05', 0, 0);
INSERT INTO `recommendation_log` VALUES (410, 0, 3, '2025-04-27 14:34:05', 0, 0);
INSERT INTO `recommendation_log` VALUES (411, 0, 5, '2025-04-27 14:34:05', 0, 0);
INSERT INTO `recommendation_log` VALUES (412, 0, 1, '2025-04-27 15:03:37', 0, 0);
INSERT INTO `recommendation_log` VALUES (413, 0, 2, '2025-04-27 15:03:37', 0, 0);
INSERT INTO `recommendation_log` VALUES (414, 0, 9, '2025-04-27 15:03:37', 0, 0);
INSERT INTO `recommendation_log` VALUES (415, 0, 3, '2025-04-27 15:03:37', 0, 0);
INSERT INTO `recommendation_log` VALUES (416, 0, 5, '2025-04-27 15:03:37', 0, 0);
INSERT INTO `recommendation_log` VALUES (417, 0, 1, '2025-04-27 15:16:04', 0, 0);
INSERT INTO `recommendation_log` VALUES (418, 0, 2, '2025-04-27 15:16:05', 0, 0);
INSERT INTO `recommendation_log` VALUES (419, 0, 9, '2025-04-27 15:16:05', 0, 0);
INSERT INTO `recommendation_log` VALUES (420, 0, 3, '2025-04-27 15:16:05', 0, 0);
INSERT INTO `recommendation_log` VALUES (421, 0, 5, '2025-04-27 15:16:05', 0, 0);
INSERT INTO `recommendation_log` VALUES (422, 7, 1, '2025-04-27 15:19:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (423, 7, 2, '2025-04-27 15:19:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (424, 7, 9, '2025-04-27 15:19:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (425, 7, 3, '2025-04-27 15:19:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (426, 7, 5, '2025-04-27 15:19:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (427, 0, 1, '2025-04-27 15:19:39', 0, 0);
INSERT INTO `recommendation_log` VALUES (428, 0, 2, '2025-04-27 15:19:39', 0, 0);
INSERT INTO `recommendation_log` VALUES (429, 0, 9, '2025-04-27 15:19:39', 0, 0);
INSERT INTO `recommendation_log` VALUES (430, 0, 3, '2025-04-27 15:19:39', 0, 0);
INSERT INTO `recommendation_log` VALUES (431, 0, 5, '2025-04-27 15:19:39', 0, 0);
INSERT INTO `recommendation_log` VALUES (432, 7, 1, '2025-04-27 15:19:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (433, 7, 2, '2025-04-27 15:19:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (434, 7, 9, '2025-04-27 15:19:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (435, 7, 3, '2025-04-27 15:19:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (436, 7, 5, '2025-04-27 15:19:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (437, 0, 1, '2025-04-27 15:20:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (438, 0, 2, '2025-04-27 15:20:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (439, 0, 9, '2025-04-27 15:20:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (440, 0, 3, '2025-04-27 15:20:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (441, 0, 5, '2025-04-27 15:20:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (442, 0, 1, '2025-04-27 15:20:12', 0, 0);
INSERT INTO `recommendation_log` VALUES (443, 0, 2, '2025-04-27 15:20:12', 0, 0);
INSERT INTO `recommendation_log` VALUES (444, 0, 9, '2025-04-27 15:20:12', 0, 0);
INSERT INTO `recommendation_log` VALUES (445, 0, 3, '2025-04-27 15:20:12', 0, 0);
INSERT INTO `recommendation_log` VALUES (446, 0, 5, '2025-04-27 15:20:12', 0, 0);
INSERT INTO `recommendation_log` VALUES (447, 0, 1, '2025-04-27 15:31:23', 0, 0);
INSERT INTO `recommendation_log` VALUES (448, 0, 2, '2025-04-27 15:31:23', 0, 0);
INSERT INTO `recommendation_log` VALUES (449, 0, 9, '2025-04-27 15:31:23', 0, 0);
INSERT INTO `recommendation_log` VALUES (450, 0, 3, '2025-04-27 15:31:23', 0, 0);
INSERT INTO `recommendation_log` VALUES (451, 0, 5, '2025-04-27 15:31:23', 0, 0);
INSERT INTO `recommendation_log` VALUES (452, 0, 1, '2025-04-27 15:32:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (453, 0, 2, '2025-04-27 15:32:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (454, 0, 9, '2025-04-27 15:32:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (455, 0, 3, '2025-04-27 15:32:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (456, 0, 5, '2025-04-27 15:32:45', 0, 0);
INSERT INTO `recommendation_log` VALUES (457, 0, 1, '2025-04-27 15:32:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (458, 0, 2, '2025-04-27 15:32:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (459, 0, 9, '2025-04-27 15:32:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (460, 0, 3, '2025-04-27 15:32:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (461, 0, 5, '2025-04-27 15:32:49', 0, 0);
INSERT INTO `recommendation_log` VALUES (462, 0, 1, '2025-04-27 15:32:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (463, 0, 2, '2025-04-27 15:32:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (464, 0, 9, '2025-04-27 15:32:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (465, 0, 3, '2025-04-27 15:32:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (466, 0, 5, '2025-04-27 15:32:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (467, 0, 1, '2025-04-27 15:32:53', 0, 0);
INSERT INTO `recommendation_log` VALUES (468, 0, 2, '2025-04-27 15:32:53', 0, 0);
INSERT INTO `recommendation_log` VALUES (469, 0, 9, '2025-04-27 15:32:53', 0, 0);
INSERT INTO `recommendation_log` VALUES (470, 0, 3, '2025-04-27 15:32:53', 0, 0);
INSERT INTO `recommendation_log` VALUES (471, 0, 5, '2025-04-27 15:32:53', 0, 0);
INSERT INTO `recommendation_log` VALUES (472, 0, 1, '2025-04-27 15:32:55', 0, 0);
INSERT INTO `recommendation_log` VALUES (473, 0, 2, '2025-04-27 15:32:55', 0, 0);
INSERT INTO `recommendation_log` VALUES (474, 0, 9, '2025-04-27 15:32:55', 0, 0);
INSERT INTO `recommendation_log` VALUES (475, 0, 3, '2025-04-27 15:32:55', 0, 0);
INSERT INTO `recommendation_log` VALUES (476, 0, 5, '2025-04-27 15:32:55', 0, 0);
INSERT INTO `recommendation_log` VALUES (477, 0, 1, '2025-04-27 15:32:57', 0, 0);
INSERT INTO `recommendation_log` VALUES (478, 0, 2, '2025-04-27 15:32:57', 0, 0);
INSERT INTO `recommendation_log` VALUES (479, 0, 9, '2025-04-27 15:32:57', 0, 0);
INSERT INTO `recommendation_log` VALUES (480, 0, 3, '2025-04-27 15:32:57', 0, 0);
INSERT INTO `recommendation_log` VALUES (481, 0, 5, '2025-04-27 15:32:57', 0, 0);
INSERT INTO `recommendation_log` VALUES (482, 8, 1, '2025-04-27 15:33:11', 0, 0);
INSERT INTO `recommendation_log` VALUES (483, 8, 2, '2025-04-27 15:33:11', 0, 0);
INSERT INTO `recommendation_log` VALUES (484, 8, 9, '2025-04-27 15:33:11', 0, 0);
INSERT INTO `recommendation_log` VALUES (485, 8, 3, '2025-04-27 15:33:11', 0, 0);
INSERT INTO `recommendation_log` VALUES (486, 8, 5, '2025-04-27 15:33:11', 0, 0);
INSERT INTO `recommendation_log` VALUES (487, 0, 1, '2025-04-27 15:33:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (488, 0, 2, '2025-04-27 15:33:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (489, 0, 9, '2025-04-27 15:33:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (490, 0, 3, '2025-04-27 15:33:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (491, 0, 5, '2025-04-27 15:33:16', 0, 0);
INSERT INTO `recommendation_log` VALUES (492, 8, 1, '2025-04-27 15:35:00', 0, 0);
INSERT INTO `recommendation_log` VALUES (493, 8, 2, '2025-04-27 15:35:00', 0, 0);
INSERT INTO `recommendation_log` VALUES (494, 8, 9, '2025-04-27 15:35:00', 0, 0);
INSERT INTO `recommendation_log` VALUES (495, 8, 3, '2025-04-27 15:35:00', 0, 0);
INSERT INTO `recommendation_log` VALUES (496, 8, 5, '2025-04-27 15:35:00', 0, 0);
INSERT INTO `recommendation_log` VALUES (497, 0, 1, '2025-04-27 15:35:02', 0, 0);
INSERT INTO `recommendation_log` VALUES (498, 0, 2, '2025-04-27 15:35:02', 0, 0);
INSERT INTO `recommendation_log` VALUES (499, 0, 9, '2025-04-27 15:35:02', 0, 0);
INSERT INTO `recommendation_log` VALUES (500, 0, 3, '2025-04-27 15:35:02', 0, 0);
INSERT INTO `recommendation_log` VALUES (501, 0, 5, '2025-04-27 15:35:02', 0, 0);
INSERT INTO `recommendation_log` VALUES (502, 0, 1, '2025-04-27 15:40:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (503, 0, 2, '2025-04-27 15:40:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (504, 0, 9, '2025-04-27 15:40:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (505, 0, 3, '2025-04-27 15:40:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (506, 0, 5, '2025-04-27 15:40:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (507, 4, 1, '2025-04-27 15:41:09', 0, 0);
INSERT INTO `recommendation_log` VALUES (508, 4, 2, '2025-04-27 15:41:09', 0, 0);
INSERT INTO `recommendation_log` VALUES (509, 4, 9, '2025-04-27 15:41:09', 0, 0);
INSERT INTO `recommendation_log` VALUES (510, 4, 3, '2025-04-27 15:41:09', 0, 0);
INSERT INTO `recommendation_log` VALUES (511, 4, 5, '2025-04-27 15:41:09', 0, 0);
INSERT INTO `recommendation_log` VALUES (512, 0, 1, '2025-04-27 15:43:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (513, 0, 2, '2025-04-27 15:43:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (514, 0, 9, '2025-04-27 15:43:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (515, 0, 3, '2025-04-27 15:43:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (516, 0, 5, '2025-04-27 15:43:58', 0, 0);
INSERT INTO `recommendation_log` VALUES (517, 9, 1, '2025-04-27 15:44:09', 0, 0);
INSERT INTO `recommendation_log` VALUES (518, 9, 2, '2025-04-27 15:44:09', 0, 0);
INSERT INTO `recommendation_log` VALUES (519, 9, 9, '2025-04-27 15:44:09', 0, 0);
INSERT INTO `recommendation_log` VALUES (520, 9, 3, '2025-04-27 15:44:09', 0, 0);
INSERT INTO `recommendation_log` VALUES (521, 9, 5, '2025-04-27 15:44:09', 0, 0);
INSERT INTO `recommendation_log` VALUES (522, 0, 1, '2025-04-27 15:44:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (523, 0, 2, '2025-04-27 15:44:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (524, 0, 9, '2025-04-27 15:44:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (525, 0, 3, '2025-04-27 15:44:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (526, 0, 5, '2025-04-27 15:44:13', 0, 0);
INSERT INTO `recommendation_log` VALUES (527, 9, 1, '2025-04-27 15:44:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (528, 9, 2, '2025-04-27 15:44:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (529, 9, 9, '2025-04-27 15:44:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (530, 9, 3, '2025-04-27 15:44:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (531, 9, 5, '2025-04-27 15:44:33', 0, 0);
INSERT INTO `recommendation_log` VALUES (532, 0, 1, '2025-04-27 15:45:11', 0, 0);
INSERT INTO `recommendation_log` VALUES (533, 0, 2, '2025-04-27 15:45:11', 0, 0);
INSERT INTO `recommendation_log` VALUES (534, 0, 9, '2025-04-27 15:45:11', 0, 0);
INSERT INTO `recommendation_log` VALUES (535, 0, 3, '2025-04-27 15:45:11', 0, 0);
INSERT INTO `recommendation_log` VALUES (536, 0, 5, '2025-04-27 15:45:11', 0, 0);
INSERT INTO `recommendation_log` VALUES (537, 9, 1, '2025-04-27 15:45:31', 0, 0);
INSERT INTO `recommendation_log` VALUES (538, 9, 2, '2025-04-27 15:45:31', 0, 0);
INSERT INTO `recommendation_log` VALUES (539, 9, 9, '2025-04-27 15:45:31', 0, 0);
INSERT INTO `recommendation_log` VALUES (540, 9, 3, '2025-04-27 15:45:31', 0, 0);
INSERT INTO `recommendation_log` VALUES (541, 9, 5, '2025-04-27 15:45:31', 0, 0);
INSERT INTO `recommendation_log` VALUES (542, 0, 1, '2025-04-27 15:58:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (543, 0, 2, '2025-04-27 15:58:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (544, 0, 9, '2025-04-27 15:58:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (545, 0, 3, '2025-04-27 15:58:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (546, 0, 5, '2025-04-27 15:58:01', 0, 0);
INSERT INTO `recommendation_log` VALUES (547, 7, 1, '2025-04-27 15:59:00', 0, 0);
INSERT INTO `recommendation_log` VALUES (548, 7, 2, '2025-04-27 15:59:00', 0, 0);
INSERT INTO `recommendation_log` VALUES (549, 7, 9, '2025-04-27 15:59:00', 0, 0);
INSERT INTO `recommendation_log` VALUES (550, 7, 3, '2025-04-27 15:59:00', 0, 0);
INSERT INTO `recommendation_log` VALUES (551, 7, 5, '2025-04-27 15:59:00', 0, 0);
INSERT INTO `recommendation_log` VALUES (552, 0, 1, '2025-04-27 15:59:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (553, 0, 2, '2025-04-27 15:59:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (554, 0, 9, '2025-04-27 15:59:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (555, 0, 3, '2025-04-27 15:59:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (556, 0, 5, '2025-04-27 15:59:03', 0, 0);
INSERT INTO `recommendation_log` VALUES (557, 7, 1, '2025-04-27 16:32:54', 0, 0);
INSERT INTO `recommendation_log` VALUES (558, 7, 2, '2025-04-27 16:32:54', 0, 0);
INSERT INTO `recommendation_log` VALUES (559, 7, 9, '2025-04-27 16:32:54', 0, 0);
INSERT INTO `recommendation_log` VALUES (560, 7, 3, '2025-04-27 16:32:54', 0, 0);
INSERT INTO `recommendation_log` VALUES (561, 7, 5, '2025-04-27 16:32:54', 0, 0);
INSERT INTO `recommendation_log` VALUES (562, 0, 1, '2025-04-27 17:02:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (563, 0, 2, '2025-04-27 17:02:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (564, 0, 9, '2025-04-27 17:02:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (565, 0, 3, '2025-04-27 17:02:51', 0, 0);
INSERT INTO `recommendation_log` VALUES (566, 0, 5, '2025-04-27 17:02:51', 0, 0);

-- ----------------------------
-- Table structure for registered_user
-- ----------------------------
DROP TABLE IF EXISTS `registered_user`;
CREATE TABLE `registered_user`  (
  `registered_user_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '注册用户ID',
  `sex` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `age` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '年龄',
  `member_or_not` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否会员',
  `examine_state` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '已通过' COMMENT '审核状态',
  `recommend` int(11) NOT NULL DEFAULT 0 COMMENT '智能推荐',
  `user_id` int(11) NOT NULL DEFAULT 0 COMMENT '用户ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`registered_user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '注册用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of registered_user
-- ----------------------------
INSERT INTO `registered_user` VALUES (2, '男', '18', '否', '已通过', 0, 3, '2025-04-16 16:23:11', '2025-04-16 17:29:53');
INSERT INTO `registered_user` VALUES (3, '男', '32', NULL, '已通过', 0, 7, '2025-04-27 15:16:02', '2025-04-27 15:16:02');
INSERT INTO `registered_user` VALUES (4, '男', '22', NULL, '已通过', 0, 8, '2025-04-27 15:32:43', '2025-04-27 15:32:43');
INSERT INTO `registered_user` VALUES (5, '男', '22', NULL, '已通过', 0, 9, '2025-04-27 15:43:56', '2025-04-27 15:43:56');

-- ----------------------------
-- Table structure for singer_management
-- ----------------------------
DROP TABLE IF EXISTS `singer_management`;
CREATE TABLE `singer_management`  (
  `singer_management_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '歌手管理ID',
  `singer` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '歌手',
  `recommend` int(11) NOT NULL DEFAULT 0 COMMENT '智能推荐',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`singer_management_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '歌手管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of singer_management
-- ----------------------------
INSERT INTO `singer_management` VALUES (1, '洛天依', 0, '2025-04-08 16:35:38', '2025-04-08 18:37:37');
INSERT INTO `singer_management` VALUES (3, 'She is Legend', 0, '2025-04-08 16:35:38', '2025-04-08 18:38:44');
INSERT INTO `singer_management` VALUES (8, '25时', 0, '2025-04-08 16:35:38', '2025-04-08 18:39:02');
INSERT INTO `singer_management` VALUES (9, '雷心雨', 0, '2025-04-15 19:38:02', '2025-04-15 19:38:02');
INSERT INTO `singer_management` VALUES (10, '市川淳', 0, '2025-04-15 20:20:12', '2025-04-15 20:20:12');
INSERT INTO `singer_management` VALUES (11, '群星', 0, '2025-04-16 16:44:23', '2025-04-16 16:44:23');
INSERT INTO `singer_management` VALUES (12, 'Akie秋绘', 0, '2025-04-16 16:53:03', '2025-04-16 16:53:03');
INSERT INTO `singer_management` VALUES (13, '花谱', 0, '2025-04-22 15:47:57', '2025-04-22 15:47:57');
INSERT INTO `singer_management` VALUES (14, '増田俊郎', 0, '2025-04-22 15:48:33', '2025-04-22 15:48:33');

-- ----------------------------
-- Table structure for slides
-- ----------------------------
DROP TABLE IF EXISTS `slides`;
CREATE TABLE `slides`  (
  `slides_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '轮播图ID：',
  `title` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题：',
  `content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '内容：',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '链接：',
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '轮播图：',
  `hits` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '点击量：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`slides_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '轮播图：' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of slides
-- ----------------------------
INSERT INTO `slides` VALUES (7, '1', '', '', '/upload/1.jpg', 0, '2025-04-10 10:56:10', '2025-04-24 23:30:31');
INSERT INTO `slides` VALUES (10, '2', '', '', '/upload/2.jpg', 0, '2025-04-21 10:35:48', '2025-04-24 23:30:52');

-- ----------------------------
-- Table structure for upload
-- ----------------------------
DROP TABLE IF EXISTS `upload`;
CREATE TABLE `upload`  (
  `upload_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '上传ID',
  `name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '文件名',
  `path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '访问路径',
  `file` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '文件路径',
  `display` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '显示顺序',
  `father_id` int(11) NULL DEFAULT 0 COMMENT '父级ID',
  `dir` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '文件夹',
  `type` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '文件类型',
  PRIMARY KEY (`upload_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of upload
-- ----------------------------
INSERT INTO `upload` VALUES (1, 'movie.mp4', '/upload/movie.mp4', '', NULL, 0, NULL, 'video');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `user_id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户ID：[0,8388607]用户获取其他与用户相关的数据',
  `state` smallint(1) UNSIGNED NULL DEFAULT 1 COMMENT '账户状态：[0,10](1可用|2异常|3已冻结|4已注销)',
  `user_group` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '所在用户组：[0,32767]决定用户身份和权限',
  `login_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '上次登录时间：',
  `phone` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机号码：[0,11]用户的手机号码，用于找回密码时或登录时',
  `username` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户名：[0,16]用户登录时所用的账户名称',
  `nickname` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '昵称：[0,16]',
  `password` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '密码：[0,32]用户登录所需的密码，由6-16位数字或英文组成',
  `email` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '邮箱：[0,64]用户的邮箱，用于找回密码时或登录时',
  `avatar` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像地址：[0,255]',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户账户：用于保存用户登录信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 1, '管理员', '2025-04-26 14:00:04', '12312312312', 'admin', 'admin', '670b14728ad9902aecba32e22fa4f6bd', '12312@123.com', '/upload/admin.png', '2025-04-08 16:35:38');
INSERT INTO `user` VALUES (3, 1, '会员', '2025-04-27 14:32:12', '15912341234', '000000', '路明非', '670b14728ad9902aecba32e22fa4f6bd', 'lu@nuoma.kasaier', '', '2025-04-16 16:23:11');
INSERT INTO `user` VALUES (4, 1, '会员', '2025-04-26 14:00:08', '15909870987', '111111', 'Caligula', '670b14728ad9902aecba32e22fa4f6bd', '', '/upload/admin.png', '2025-04-16 17:29:42');
INSERT INTO `user` VALUES (7, 1, '会员', '2025-04-27 15:59:11', '15734566543', '999999', 'sakura', '670b14728ad9902aecba32e22fa4f6bd', '123@123.com', NULL, '2025-04-27 15:16:03');
INSERT INTO `user` VALUES (8, 1, '会员', '2025-04-27 15:33:36', '18912341234', '123456', '伊邪娜美', '670b14728ad9902aecba32e22fa4f6bd', '123@123.com', NULL, '2025-04-27 15:32:42');
INSERT INTO `user` VALUES (9, 1, '会员', '2025-04-27 15:44:20', '18978907890', '2809978653', 'anohana', '670b14728ad9902aecba32e22fa4f6bd', '2809978653@qq.com', NULL, '2025-04-27 15:43:56');

-- ----------------------------
-- Table structure for user_group
-- ----------------------------
DROP TABLE IF EXISTS `user_group`;
CREATE TABLE `user_group`  (
  `group_id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户组ID：[0,8388607]',
  `display` smallint(4) UNSIGNED NOT NULL DEFAULT 100 COMMENT '显示顺序：[0,1000]',
  `name` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '名称：[0,16]',
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '描述：[0,255]描述该用户组的特点或权限范围',
  `source_table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源表：',
  `source_field` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源字段：',
  `source_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '来源ID：',
  `register` smallint(1) UNSIGNED NULL DEFAULT 0 COMMENT '注册位置:',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`group_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户组：用于用户前端身份和鉴权' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_group
-- ----------------------------
INSERT INTO `user_group` VALUES (1, 80, '管理员', '', '', '', 0, NULL, '2025-04-08 16:35:38', '2025-04-24 16:35:59');
INSERT INTO `user_group` VALUES (2, 100, '游客', NULL, '', '', 0, 0, '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `user_group` VALUES (3, 100, '注册用户', NULL, 'registered_user', 'registered_user_id', 0, 3, '2025-04-08 16:35:38', '2025-04-08 16:35:38');
INSERT INTO `user_group` VALUES (4, 100, '会员', NULL, 'member', 'member_id', 0, 0, '2025-04-08 16:35:38', '2025-04-08 16:35:38');

SET FOREIGN_KEY_CHECKS = 1;

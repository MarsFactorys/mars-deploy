/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80042 (8.0.42)
 Source Host           : localhost:3306
 Source Schema         : mars_deploy

 Target Server Type    : MySQL
 Target Server Version : 80042 (8.0.42)
 File Encoding         : 65001

 Date: 02/12/2025 14:23:52
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_build
-- ----------------------------
DROP TABLE IF EXISTS `t_build`;
CREATE TABLE `t_build`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '项目ID',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'PENDING' COMMENT '状态：PENDING/RUNNING/SUCCESS/FAILED',
  `log` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '构建日志',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `duration` bigint NULL DEFAULT NULL COMMENT '耗时（秒）',
  `trigger_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '触发人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `deleted` tinyint NULL DEFAULT 0 COMMENT '删除标记',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `project_id`(`project_id` ASC) USING BTREE,
  CONSTRAINT `t_build_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `t_project` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 131 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '构建记录表' ROW_FORMAT = Dynamic;


-- ----------------------------
-- Table structure for t_login_log
-- ----------------------------
DROP TABLE IF EXISTS `t_login_log`;
CREATE TABLE `t_login_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `ip_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '登录IP',
  `location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '浏览器',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作系统',
  `status` int NOT NULL DEFAULT 1 COMMENT '登录状态 0-失败 1-成功',
  `message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '提示消息',
  `login_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '登录时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_username`(`username` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_login_time`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '登录日志表' ROW_FORMAT = Dynamic;


-- ----------------------------
-- Table structure for t_menu
-- ----------------------------
DROP TABLE IF EXISTS `t_menu`;
CREATE TABLE `t_menu`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID，0表示顶级菜单',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单名称',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '菜单路径',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '菜单图标',
  `sort_order` int NULL DEFAULT 0 COMMENT '排序',
  `menu_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'MENU' COMMENT '菜单类型：MENU-菜单，BUTTON-按钮',
  `permission` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '权限标识',
  `visible` tinyint NULL DEFAULT 1 COMMENT '是否可见：1-是，0-否',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted` tinyint NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_menu
-- ----------------------------
INSERT INTO `t_menu` VALUES (1, 0, '仪表盘', '/dashboard', 'SpeedometerSharp', 1, 'MENU', NULL, 1, '2025-11-28 15:11:28', '2025-11-28 15:11:28', 0);
INSERT INTO `t_menu` VALUES (2, 0, '项目管理', '/project', 'FolderOpenSharp', 2, 'MENU', NULL, 1, '2025-11-28 15:11:28', '2025-11-28 15:11:28', 0);
INSERT INTO `t_menu` VALUES (3, 0, '服务器管理', '/server', 'ServerSharp', 4, 'MENU', NULL, 1, '2025-11-28 15:11:28', '2025-11-28 15:18:10', 0);
INSERT INTO `t_menu` VALUES (4, 0, '构建历史', '/build', 'RocketSharp', 3, 'MENU', NULL, 1, '2025-11-28 15:11:28', '2025-11-28 18:08:09', 0);
INSERT INTO `t_menu` VALUES (5, 0, '系统管理', 'system', 'ShieldCheckmarkSharp', 5, 'MENU', NULL, 1, '2025-11-28 15:11:28', '2025-11-28 15:11:28', 0);
INSERT INTO `t_menu` VALUES (6, 5, '用户管理', '/user', 'PeopleSharp', 1, 'MENU', NULL, 1, '2025-11-28 15:11:28', '2025-11-28 15:11:28', 0);
INSERT INTO `t_menu` VALUES (7, 5, '角色管理', '/role', 'ShieldCheckmarkSharp', 2, 'MENU', NULL, 1, '2025-11-28 15:11:28', '2025-11-28 15:11:28', 0);
INSERT INTO `t_menu` VALUES (8, 5, '菜单管理', '/menu', 'MenuSharp', 3, 'MENU', NULL, 1, '2025-11-28 15:11:28', '2025-11-28 15:11:28', 0);
INSERT INTO `t_menu` VALUES (9, 0, '插件市场', '/plugin', 'ExtensionPuzzleSharp', 10, 'MENU', NULL, 1, '2025-12-01 11:55:39', '2025-12-01 14:53:57', 0);
INSERT INTO `t_menu` VALUES (10, 0, '文件管理', '/file', 'FolderOpenSharp', 5, 'MENU', NULL, 1, '2025-12-01 15:19:24', '2025-12-02 11:51:51', 0);
INSERT INTO `t_menu` VALUES (11, 0, '日志管理', '/log', 'DocumentTextSharp', 6, 'MENU', NULL, 1, '2025-12-01 18:30:58', '2025-12-01 18:30:58', 0);
INSERT INTO `t_menu` VALUES (12, 11, '登录日志', '/log/login', 'LogInSharp', 1, 'MENU', NULL, 1, '2025-12-01 18:31:25', '2025-12-01 18:31:25', 0);
INSERT INTO `t_menu` VALUES (13, 11, '操作日志', '/log/operation', 'ListSharp', 0, 'MENU', NULL, 1, '2025-12-01 18:31:47', '2025-12-01 18:31:47', 0);

-- ----------------------------
-- Table structure for t_operation_log
-- ----------------------------
DROP TABLE IF EXISTS `t_operation_log`;
CREATE TABLE `t_operation_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作模块',
  `operation_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作类型',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作描述',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '请求方法',
  `params` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '请求参数',
  `result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '返回结果',
  `ip_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'IP地址',
  `location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作地点',
  `status` int NOT NULL DEFAULT 1 COMMENT '操作状态 0-失败 1-成功',
  `error_msg` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '错误消息',
  `operation_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_username`(`username` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_module`(`module` ASC) USING BTREE,
  INDEX `idx_operation_time`(`operation_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 60 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志表' ROW_FORMAT = Dynamic;


-- ----------------------------
-- Table structure for t_plugin
-- ----------------------------
DROP TABLE IF EXISTS `t_plugin`;
CREATE TABLE `t_plugin`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '插件名称',
  `plugin_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '插件标识(唯一)',
  `category` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '插件分类: BASE_ENV/MIDDLEWARE',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '插件描述',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '插件图标',
  `versions` json NULL COMMENT '支持的版本列表',
  `default_version` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '默认版本',
  `install_script` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '安装脚本模板',
  `uninstall_script` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '卸载脚本模板',
  `check_script` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '检测脚本',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'ENABLED' COMMENT '状态',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NULL DEFAULT 0 COMMENT '删除标记',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_plugin_key`(`plugin_key` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '插件信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_plugin
-- ----------------------------
INSERT INTO `t_plugin` VALUES (23, 'Git', 'git', 'BASE_ENV', '分布式版本控制系统', 'GitBranchSharp', '[\"2.40\", \"2.41\", \"latest\"]', 'latest', 'yum install -y git && git --version', 'yum remove -y git', NULL, 1, 'ENABLED', '2025-12-01 14:06:10', '2025-12-01 14:06:10', 0);
INSERT INTO `t_plugin` VALUES (24, 'JDK 8', 'jdk8', 'BASE_ENV', 'Java Development Kit 8', 'CodeSharp', '[\"8u391\", \"8u392\", \"8u401\"]', '8u401', 'yum install -y java-1.8.0-openjdk java-1.8.0-openjdk-devel && java -version', 'yum remove -y java-1.8.0-openjdk java-1.8.0-openjdk-devel', NULL, 2, 'ENABLED', '2025-12-01 14:06:10', '2025-12-01 14:06:10', 0);
INSERT INTO `t_plugin` VALUES (25, 'JDK 17', 'jdk17', 'BASE_ENV', 'Java Development Kit 17 LTS', 'CodeSharp', '[\"17.0.9\", \"17.0.10\", \"17.0.11\"]', '17.0.11', 'yum install -y java-17-openjdk java-17-openjdk-devel && java -version', 'yum remove -y java-17-openjdk java-17-openjdk-devel', NULL, 3, 'ENABLED', '2025-12-01 14:06:10', '2025-12-01 14:06:10', 0);
INSERT INTO `t_plugin` VALUES (26, 'Node.js LTS', 'nodejs', 'BASE_ENV', 'JavaScript 运行时环境', 'LogoNodejs', '[\"18.19.0\", \"20.11.0\", \"latest\"]', '20.11.0', 'curl -fsSL https://rpm.nodesource.com/setup_20.x | bash - && yum install -y nodejs && node --version && npm --version', 'yum remove -y nodejs', NULL, 4, 'ENABLED', '2025-12-01 14:06:10', '2025-12-01 14:06:10', 0);
INSERT INTO `t_plugin` VALUES (27, 'Docker', 'docker', 'BASE_ENV', '容器化平台', 'LogoDocker', '[\"24.0\", \"25.0\", \"latest\"]', 'latest', 'curl -fsSL https://get.docker.com | bash && systemctl start docker && systemctl enable docker && docker --version', 'systemctl stop docker && yum remove -y docker-ce docker-ce-cli containerd.io && rm -rf /var/lib/docker', NULL, 5, 'ENABLED', '2025-12-01 14:06:10', '2025-12-01 14:06:10', 0);
INSERT INTO `t_plugin` VALUES (28, 'Python 3', 'python3', 'BASE_ENV', 'Python 编程语言', 'LogoPython', '[\"3.10\", \"3.11\", \"3.12\"]', '3.11', 'yum install -y python3 python3-pip && python3 --version && pip3 --version', 'yum remove -y python3 python3-pip', NULL, 6, 'ENABLED', '2025-12-01 14:06:10', '2025-12-01 14:06:10', 0);
INSERT INTO `t_plugin` VALUES (29, 'Maven', 'maven', 'BASE_ENV', 'Java 项目管理工具', 'ConstructSharp', '[\"3.9.11\", \"latest\"]', '3.9.11', 'cd /tmp && wget https://dlcdn.apache.org/maven/maven-3/3.9.11/binaries/apache-maven-3.9.11-bin.tar.gz && tar -zxf apache-maven-3.9.11-bin.tar.gz -C /usr/local/ && ln -sf /usr/local/apache-maven-3.9.11/bin/mvn /usr/bin/mvn && mvn --version', 'rm -rf /usr/local/apache-maven-* && rm -f /usr/bin/mvn', NULL, 7, 'ENABLED', '2025-12-01 14:06:10', '2025-12-01 14:42:21', 0);
INSERT INTO `t_plugin` VALUES (30, 'Nginx', 'nginx', 'MIDDLEWARE', '高性能 Web 服务器', 'ServerSharp', '[\"1.24\", \"1.25\", \"latest\"]', 'latest', 'yum install -y nginx && systemctl start nginx && systemctl enable nginx && nginx -v', 'systemctl stop nginx && yum remove -y nginx', NULL, 1, 'ENABLED', '2025-12-01 14:06:10', '2025-12-01 14:06:10', 0);
INSERT INTO `t_plugin` VALUES (31, 'MySQL 8', 'mysql', 'MIDDLEWARE', '关系型数据库', 'ServerSharp', '[\"8.0.35\", \"8.0.36\", \"latest\"]', '8.0.36', 'yum install -y mysql-server && systemctl start mysqld && systemctl enable mysqld && mysql --version', 'systemctl stop mysqld && yum remove -y mysql-server && rm -rf /var/lib/mysql', NULL, 2, 'ENABLED', '2025-12-01 14:06:10', '2025-12-01 14:06:10', 0);
INSERT INTO `t_plugin` VALUES (32, 'Redis', 'redis', 'MIDDLEWARE', '内存数据库', 'ServerSharp', '[\"7.0\", \"7.2\", \"latest\"]', '7.2', 'yum install -y redis && systemctl start redis && systemctl enable redis && redis-server --version', 'systemctl stop redis && yum remove -y redis', NULL, 3, 'ENABLED', '2025-12-01 14:06:10', '2025-12-01 14:06:10', 0);
INSERT INTO `t_plugin` VALUES (33, 'MongoDB', 'mongodb', 'MIDDLEWARE', 'NoSQL 文档数据库', 'ServerSharp', '["6.0", "7.0", "latest"]', '7.0', 'yum install -y mongodb-org && systemctl start mongod && systemctl enable mongod && mongod --version', 'systemctl stop mongod && yum remove -y mongodb-org && rm -rf /var/lib/mongo', NULL, 4, 'ENABLED', '2025-12-01 14:06:10', '2025-12-01 14:06:10', 0);
INSERT INTO `t_plugin` VALUES (34, '宝塔面板', 'bt-panel', 'MIDDLEWARE', '服务器运维管理面板，提供可视化管理界面', 'SettingsApplicationsSharp', '["9.0", "8.0", "latest"]', 'latest', '#!/bin/bash\necho "========================================"\necho "开始安装宝塔面板..."\necho "========================================"\n\n# 检查是否已安装\nif [ -f "/www/server/panel/BT-Panel" ]; then\n    echo "宝塔面板已安装"\n    bt default\n    exit 0\nfi\n\n# 安装必要依赖\nyum install -y wget curl\n\n# 下载并执行安装脚本\nif [ -f /etc/redhat-release ]; then\n    echo "检测到 CentOS/RHEL 系统"\n    wget -O install.sh https://download.bt.cn/install/install_6.0.sh && sh install.sh ed8484bec <<< "y"\nelif [ -f /etc/debian_version ]; then\n    echo "检测到 Debian/Ubuntu 系统"\n    wget -O install.sh https://download.bt.cn/install/install-ubuntu_6.0.sh && bash install.sh ed8484bec <<< "y"\nelse\n    echo "不支持的操作系统"\n    exit 1\nfi\n\necho ""\necho "========================================"\necho "宝塔面板安装完成！"\necho "使用 bt default 查看面板信息"\necho "========================================"', '#!/bin/bash\necho "========================================"\necho "开始卸载宝塔面板..."\necho "========================================"\n\nif [ -f "/www/server/panel/uninstall.sh" ]; then\n    sh /www/server/panel/uninstall.sh <<< "y"\n    rm -rf /www/server/panel\n    echo "宝塔面板卸载完成"\nelse\n    echo "未找到宝塔面板安装"\nfi', 'bt default 2>/dev/null && echo "INSTALLED" || echo "NOT_INSTALLED"', 5, 'ENABLED', '2025-12-02 00:00:00', '2025-12-02 00:00:00', 0);

-- ----------------------------
-- Table structure for t_plugin_copy1
-- ----------------------------
DROP TABLE IF EXISTS `t_plugin_copy1`;
CREATE TABLE `t_plugin_copy1`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '插件名称',
  `plugin_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '插件标识(唯一)',
  `category` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '插件分类: BASE_ENV/MIDDLEWARE',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '插件描述',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '插件图标',
  `versions` json NULL COMMENT '支持的版本列表',
  `default_version` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '默认版本',
  `install_script` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '安装脚本模板',
  `uninstall_script` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '卸载脚本模板',
  `check_script` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '检测脚本',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'ENABLED' COMMENT '状态',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NULL DEFAULT 0 COMMENT '删除标记',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_plugin_key`(`plugin_key` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '插件信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_plugin_copy1
-- ----------------------------
INSERT INTO `t_plugin_copy1` VALUES (1, 'Git', 'git', 'BASE_ENV', '分布式版本控制系统', 'GitBranchSharp', '[\"2.40\", \"2.41\", \"latest\"]', 'latest', '#!/bin/bash\r\necho \"开始安装 Git ${VERSION}...\"\r\nif command -v git &> /dev/null; then\r\n    echo \"Git 已安装，版本: $(git --version)\"\r\n    exit 0\r\nfi\r\nyum install -y git || apt-get install -y git\r\necho \"Git 安装完成: $(git --version)\"', '#!/bin/bash\r\necho \"开始卸载 Git...\"\r\nyum remove -y git || apt-get remove -y git\r\necho \"Git 卸载完成\"', NULL, 1, 'ENABLED', '2025-12-01 11:52:33', '2025-12-01 11:52:33', 0);
INSERT INTO `t_plugin_copy1` VALUES (2, 'JDK 8', 'jdk8', 'BASE_ENV', 'Java Development Kit 8', 'CodeSharp', '[\"8u391\", \"8u392\", \"8u401\"]', '8u401', '#!/bin/bash\r\necho \"开始安装 JDK 8 (${VERSION})...\"\r\nmkdir -p ${INSTALL_PATH}\r\ncd /tmp\r\nwget https://download.oracle.com/otn/java/jdk/${VERSION}/jdk-${VERSION}-linux-x64.tar.gz\r\ntar -zxvf jdk-${VERSION}-linux-x64.tar.gz -C ${INSTALL_PATH}\r\necho \"export JAVA_HOME=${INSTALL_PATH}/jdk1.8.0_${VERSION#8u}\" >> ~/.bashrc\r\necho \"export PATH=$JAVA_HOME/bin:$PATH\" >> ~/.bashrc\r\nsource ~/.bashrc\r\necho \"JDK 8 安装完成\"', '#!/bin/bash\r\necho \"开始卸载 JDK 8...\"\r\nrm -rf ${INSTALL_PATH}\r\nsed -i \"/JAVA_HOME/d\" ~/.bashrc\r\necho \"JDK 8 卸载完成\"', NULL, 2, 'ENABLED', '2025-12-01 11:52:33', '2025-12-01 11:52:33', 0);
INSERT INTO `t_plugin_copy1` VALUES (3, 'JDK 17', 'jdk17', 'BASE_ENV', 'Java Development Kit 17 LTS', 'CodeSharp', '[\"17.0.9\", \"17.0.10\", \"17.0.11\"]', '17.0.11', '#!/bin/bash\r\necho \"开始安装 JDK 17 (${VERSION})...\"\r\nmkdir -p ${INSTALL_PATH}\r\ncd /tmp\r\nwget https://download.oracle.com/java/17/latest/jdk-17_linux-x64_bin.tar.gz\r\ntar -zxvf jdk-17_linux-x64_bin.tar.gz -C ${INSTALL_PATH}\r\necho \"export JAVA_HOME=${INSTALL_PATH}/jdk-17\" >> ~/.bashrc\r\necho \"export PATH=$JAVA_HOME/bin:$PATH\" >> ~/.bashrc\r\nsource ~/.bashrc\r\necho \"JDK 17 安装完成\"', '#!/bin/bash\r\necho \"开始卸载 JDK 17...\"\r\nrm -rf ${INSTALL_PATH}\r\nsed -i \"/JAVA_HOME/d\" ~/.bashrc\r\necho \"JDK 17 卸载完成\"', NULL, 3, 'ENABLED', '2025-12-01 11:52:33', '2025-12-01 11:52:33', 0);
INSERT INTO `t_plugin_copy1` VALUES (4, 'Node.js LTS', 'nodejs', 'BASE_ENV', 'JavaScript 运行时环境', 'LogoNodejs', '[\"18.19.0\", \"20.11.0\", \"latest\"]', '20.11.0', '#!/bin/bash\r\necho \"开始安装 Node.js ${VERSION}...\"\r\ncurl -fsSL https://rpm.nodesource.com/setup_20.x | bash -\r\nyum install -y nodejs || apt-get install -y nodejs\r\necho \"Node.js 安装完成: $(node --version)\"\r\necho \"NPM 版本: $(npm --version)\"', '#!/bin/bash\r\necho \"开始卸载 Node.js...\"\r\nyum remove -y nodejs || apt-get remove -y nodejs\r\necho \"Node.js 卸载完成\"', NULL, 4, 'ENABLED', '2025-12-01 11:52:33', '2025-12-01 11:52:33', 0);
INSERT INTO `t_plugin_copy1` VALUES (5, 'Docker', 'docker', 'BASE_ENV', '容器化平台', 'LogoDocker', '[\"24.0\", \"25.0\", \"latest\"]', 'latest', '#!/bin/bash\r\necho \"开始安装 Docker...\"\r\ncurl -fsSL https://get.docker.com | bash\r\nsystemctl start docker\r\nsystemctl enable docker\r\necho \"Docker 安装完成: $(docker --version)\"', '#!/bin/bash\r\necho \"开始卸载 Docker...\"\r\nsystemctl stop docker\r\nyum remove -y docker-ce docker-ce-cli containerd.io || apt-get remove -y docker-ce docker-ce-cli containerd.io\r\nrm -rf /var/lib/docker\r\necho \"Docker 卸载完成\"', NULL, 5, 'ENABLED', '2025-12-01 11:52:33', '2025-12-01 11:52:33', 0);
INSERT INTO `t_plugin_copy1` VALUES (6, 'Python 3', 'python3', 'BASE_ENV', 'Python 编程语言', 'LogoPython', '[\"3.10\", \"3.11\", \"3.12\"]', '3.11', '#!/bin/bash\r\necho \"开始安装 Python ${VERSION}...\"\r\nyum install -y python3 python3-pip || apt-get install -y python3 python3-pip\r\necho \"Python 安装完成: $(python3 --version)\"\r\necho \"Pip 版本: $(pip3 --version)\"', '#!/bin/bash\r\necho \"开始卸载 Python 3...\"\r\nyum remove -y python3 python3-pip || apt-get remove -y python3 python3-pip\r\necho \"Python 3 卸载完成\"', NULL, 6, 'ENABLED', '2025-12-01 11:52:33', '2025-12-01 11:52:33', 0);
INSERT INTO `t_plugin_copy1` VALUES (7, 'Maven', 'maven', 'BASE_ENV', 'Java 项目管理工具', 'ConstructSharp', '[\"3.8.8\", \"3.9.6\", \"latest\"]', '3.9.6', '#!/bin/bash\r\necho \"开始安装 Maven ${VERSION}...\"\r\nmkdir -p ${INSTALL_PATH}\r\ncd /tmp\r\nwget https://dlcdn.apache.org/maven/maven-3/${VERSION}/binaries/apache-maven-${VERSION}-bin.tar.gz\r\ntar -zxvf apache-maven-${VERSION}-bin.tar.gz -C ${INSTALL_PATH}\r\necho \"export MAVEN_HOME=${INSTALL_PATH}/apache-maven-${VERSION}\" >> ~/.bashrc\r\necho \"export PATH=$MAVEN_HOME/bin:$PATH\" >> ~/.bashrc\r\nsource ~/.bashrc\r\necho \"Maven 安装完成: $(mvn --version)\"', '#!/bin/bash\r\necho \"开始卸载 Maven...\"\r\nrm -rf ${INSTALL_PATH}\r\nsed -i \"/MAVEN_HOME/d\" ~/.bashrc\r\necho \"Maven 卸载完成\"', NULL, 7, 'ENABLED', '2025-12-01 11:52:33', '2025-12-01 11:52:33', 0);
INSERT INTO `t_plugin_copy1` VALUES (8, 'Nginx', 'nginx', 'MIDDLEWARE', '高性能 Web 服务器', 'ServerSharp', '[\"1.24\", \"1.25\", \"latest\"]', 'latest', '#!/bin/bash\r\necho \"开始安装 Nginx...\"\r\nyum install -y nginx || apt-get install -y nginx\r\nsystemctl start nginx\r\nsystemctl enable nginx\r\necho \"Nginx 安装完成: $(nginx -v)\"', '#!/bin/bash\r\necho \"开始卸载 Nginx...\"\r\nsystemctl stop nginx\r\nyum remove -y nginx || apt-get remove -y nginx\r\necho \"Nginx 卸载完成\"', NULL, 1, 'ENABLED', '2025-12-01 11:52:33', '2025-12-01 11:52:33', 0);
INSERT INTO `t_plugin_copy1` VALUES (9, 'MySQL 8', 'mysql', 'MIDDLEWARE', '关系型数据库', 'ServerSharp', '[\"8.0.35\", \"8.0.36\", \"latest\"]', '8.0.36', '#!/bin/bash\r\necho \"开始安装 MySQL 8...\"\r\nyum install -y mysql-server || apt-get install -y mysql-server\r\nsystemctl start mysqld\r\nsystemctl enable mysqld\r\necho \"MySQL 安装完成\"', '#!/bin/bash\r\necho \"开始卸载 MySQL...\"\r\nsystemctl stop mysqld\r\nyum remove -y mysql-server || apt-get remove -y mysql-server\r\nrm -rf /var/lib/mysql\r\necho \"MySQL 卸载完成\"', NULL, 2, 'ENABLED', '2025-12-01 11:52:33', '2025-12-01 11:52:33', 0);
INSERT INTO `t_plugin_copy1` VALUES (10, 'Redis', 'redis', 'MIDDLEWARE', '内存数据库', 'ServerSharp', '[\"7.0\", \"7.2\", \"latest\"]', '7.2', '#!/bin/bash\r\necho \"开始安装 Redis...\"\r\nyum install -y redis || apt-get install -y redis-server\r\nsystemctl start redis\r\nsystemctl enable redis\r\necho \"Redis 安装完成\"', '#!/bin/bash\r\necho \"开始卸载 Redis...\"\r\nsystemctl stop redis\r\nyum remove -y redis || apt-get remove -y redis-server\r\necho \"Redis 卸载完成\"', NULL, 3, 'ENABLED', '2025-12-01 11:52:33', '2025-12-01 11:52:33', 0);
INSERT INTO `t_plugin_copy1` VALUES (11, 'MongoDB', 'mongodb', 'MIDDLEWARE', 'NoSQL 文档数据库', 'ServerSharp', '[\"6.0\", \"7.0\", \"latest\"]', '7.0', '#!/bin/bash\r\necho \"开始安装 MongoDB...\"\r\n# 配置 MongoDB yum 源\r\ncat > /etc/yum.repos.d/mongodb-org-7.0.repo <<EOF\r\n[mongodb-org-7.0]\r\nname=MongoDB Repository\r\nbaseurl=https://repo.mongodb.org/yum/redhat/$releasever/mongodb-org/7.0/x86_64/\r\ngpgcheck=1\r\nenabled=1\r\ngpgkey=https://www.mongodb.org/static/pgp/server-7.0.asc\r\nEOF\r\nyum install -y mongodb-org\r\nsystemctl start mongod\r\nsystemctl enable mongod\r\necho \"MongoDB 安装完成\"', '#!/bin/bash\r\necho \"开始卸载 MongoDB...\"\r\nsystemctl stop mongod\r\nyum remove -y mongodb-org\r\nrm -rf /var/lib/mongo\r\necho \"MongoDB 卸载完成\"', NULL, 4, 'ENABLED', '2025-12-01 11:52:33', '2025-12-01 11:52:33', 0);

-- ----------------------------
-- Table structure for t_plugin_install
-- ----------------------------
DROP TABLE IF EXISTS `t_plugin_install`;
CREATE TABLE `t_plugin_install`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `server_id` bigint NOT NULL COMMENT '服务器ID',
  `plugin_id` bigint NOT NULL COMMENT '插件ID',
  `version` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '安装的版本',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'INSTALLING' COMMENT '状态: PENDING/INSTALLING/SUCCESS/FAILED/UNINSTALLING',
  `log` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '安装日志',
  `install_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '安装路径',
  `install_time` datetime NULL DEFAULT NULL COMMENT '安装时间',
  `operate_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NULL DEFAULT 0 COMMENT '删除标记',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_server`(`server_id` ASC) USING BTREE,
  INDEX `idx_plugin`(`plugin_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '插件安装记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_plugin_install
-- ----------------------------
INSERT INTO `t_plugin_install` VALUES (1, 1, 1, 'latest', 'UNINSTALLING', '========================================\n开始安装插件: Git\n版本: latest\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装脚本...\n----------------------------------------\n开始安装 Git latest...\n----------------------------------------\n\n[完成] 插件安装成功！\n', '/usr/local/git', NULL, '1', '2025-12-01 13:39:38', '2025-12-01 13:42:54', 1);
INSERT INTO `t_plugin_install` VALUES (2, 1, 1, '2.40', 'UNINSTALLING', '========================================\n开始安装插件: Git\n版本: 2.40\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装脚本...\n----------------------------------------\n开始安装 Git 2.40...\n----------------------------------------\n\n[完成] 插件安装成功！\n', '/usr/local/git', NULL, '1', '2025-12-01 13:43:06', '2025-12-01 13:48:08', 1);
INSERT INTO `t_plugin_install` VALUES (3, 1, 1, 'latest', 'UNINSTALLING', '========================================\n开始安装插件: Git\n版本: latest\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装脚本...\n----------------------------------------\n开始安装 Git latest...\n----------------------------------------\n\n[完成] 插件安装成功！\n', '/usr/local/git', NULL, '1', '2025-12-01 13:48:16', '2025-12-01 13:55:13', 1);
INSERT INTO `t_plugin_install` VALUES (6, 1, 12, 'latest', 'FAILED', '========================================\n开始安装插件: Git\n版本: latest\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装脚本...\n----------------------------------------\n\n[错误] 脚本执行失败，退出码: 1\n输出: 开始安装 Git latest...\r\n[ERROR] bash: line 1: set: -\r: invalid option\nset: usage: set [-abefhkmnptuvxBCHP] [-o option-name] [--] [arg ...]\nbash: line 3: $\'\\r\': command not found\nbash: -c: line 14: syntax error near unexpected token `elif\'\nbash: -c: line 14: `elif [ -f /etc/debian_version ]; then\r\'\n\n[退出码: 1]\n\n', '/usr/local/git', NULL, '1', '2025-12-01 13:59:53', '2025-12-01 13:59:53', 0);
INSERT INTO `t_plugin_install` VALUES (7, 1, 23, 'latest', 'UNINSTALLING', '========================================\n开始安装插件: Git\n版本: latest\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装命令: yum install -y git && git --version\n----------------------------------------\nLast metadata expiration check: 22:56:33 ago on Sun 30 Nov 2025 03:10:16 PM CST.\nDependencies resolved.\n================================================================================\n Package          Arch       Version                  Repository           Size\n================================================================================\nInstalling:\n git              x86_64     2.43.7-1.0.1.al8         alinux3-updates      93 k\nInstalling dependencies:\n git-core         x86_64     2.43.7-1.0.1.al8         alinux3-updates      11 M\n git-core-doc     noarch     2.43.7-1.0.1.al8         alinux3-updates     3.1 M\n perl-Error       noarch     1:0.17025-2.1.al8        alinux3-os           46 k\n perl-Git         noarch     2.43.7-1.0.1.al8         alinux3-updates      79 k\n\nTransaction Summary\n================================================================================\nInstall  5 Packages\n\nTotal download size: 15 M\nInstalled size: 46 M\nDownloading Packages:\n(1/5): git-2.43.7-1.0.1.al8.x86_64.rpm          3.9 MB/s |  93 kB     00:00    \n(2/5): perl-Error-0.17025-2.1.al8.noarch.rpm    1.6 MB/s |  46 kB     00:00    \n(3/5): perl-Git-2.43.7-1.0.1.al8.noarch.rpm     6.0 MB/s |  79 kB     00:00    \n(4/5): git-core-doc-2.43.7-1.0.1.al8.noarch.rpm  35 MB/s | 3.1 MB     00:00    \n(5/5): git-core-2.43.7-1.0.1.al8.x86_64.rpm      53 MB/s |  11 MB     00:00    \n--------------------------------------------------------------------------------\nTotal                                            66 MB/s |  15 MB     00:00     \nRunning transaction check\nTransaction check succeeded.\nRunning transaction test\nTransaction test succeeded.\nRunning transaction\n  Preparing        :                                                        1/1 \n  Installing       : git-core-2.43.7-1.0.1.al8.x86_64                       1/5 \n  Installing       : git-core-doc-2.43.7-1.0.1.al8.noarch                   2/5 \n  Installing       : perl-Error-1:0.17025-2.1.al8.noarch                    3/5 \n  Installing       : git-2.43.7-1.0.1.al8.x86_64                            4/5 \n  Installing       : perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n  Running scriptlet: perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n  Verifying        : perl-Error-1:0.17025-2.1.al8.noarch                    1/5 \n  Verifying        : git-2.43.7-1.0.1.al8.x86_64                            2/5 \n  Verifying        : git-core-2.43.7-1.0.1.al8.x86_64                       3/5 \n  Verifying        : git-core-doc-2.43.7-1.0.1.al8.noarch                   4/5 \n  Verifying        : perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n\nInstalled:\n  git-2.43.7-1.0.1.al8.x86_64             git-core-2.43.7-1.0.1.al8.x86_64      \n  git-core-doc-2.43.7-1.0.1.al8.noarch    perl-Error-1:0.17025-2.1.al8.noarch   \n  perl-Git-2.43.7-1.0.1.al8.noarch       \n\nComplete!\ngit version 2.43.7\n\n[退出码: 0]\n----------------------------------------\n\n[完成] 插件安装成功！\n', '/usr/local/git', NULL, '1', '2025-12-01 14:06:45', '2025-12-01 14:08:21', 1);
INSERT INTO `t_plugin_install` VALUES (8, 1, 23, 'latest', 'UNINSTALLING', '========================================\n开始安装插件: Git\n版本: latest\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装命令: yum install -y git && git --version\n----------------------------------------\nLast metadata expiration check: 22:59:01 ago on Sun 30 Nov 2025 03:10:16 PM CST.\nDependencies resolved.\n================================================================================\n Package          Arch       Version                  Repository           Size\n================================================================================\nInstalling:\n git              x86_64     2.43.7-1.0.1.al8         alinux3-updates      93 k\nInstalling dependencies:\n git-core         x86_64     2.43.7-1.0.1.al8         alinux3-updates      11 M\n git-core-doc     noarch     2.43.7-1.0.1.al8         alinux3-updates     3.1 M\n perl-Error       noarch     1:0.17025-2.1.al8        alinux3-os           46 k\n perl-Git         noarch     2.43.7-1.0.1.al8         alinux3-updates      79 k\n\nTransaction Summary\n================================================================================\nInstall  5 Packages\n\nTotal download size: 15 M\nInstalled size: 46 M\nDownloading Packages:\n(1/5): perl-Error-0.17025-2.1.al8.noarch.rpm    1.9 MB/s |  46 kB     00:00    \n(2/5): git-2.43.7-1.0.1.al8.x86_64.rpm          2.9 MB/s |  93 kB     00:00    \n(3/5): perl-Git-2.43.7-1.0.1.al8.noarch.rpm     8.8 MB/s |  79 kB     00:00    \n(4/5): git-core-doc-2.43.7-1.0.1.al8.noarch.rpm  27 MB/s | 3.1 MB     00:00    \n(5/5): git-core-2.43.7-1.0.1.al8.x86_64.rpm      39 MB/s |  11 MB     00:00    \n--------------------------------------------------------------------------------\nTotal                                            49 MB/s |  15 MB     00:00     \nRunning transaction check\nTransaction check succeeded.\nRunning transaction test\nTransaction test succeeded.\nRunning transaction\n  Preparing        :                                                        1/1 \n  Installing       : git-core-2.43.7-1.0.1.al8.x86_64                       1/5 \n  Installing       : git-core-doc-2.43.7-1.0.1.al8.noarch                   2/5 \n  Installing       : perl-Error-1:0.17025-2.1.al8.noarch                    3/5 \n  Installing       : git-2.43.7-1.0.1.al8.x86_64                            4/5 \n  Installing       : perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n  Running scriptlet: perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n  Verifying        : perl-Error-1:0.17025-2.1.al8.noarch                    1/5 \n  Verifying        : git-2.43.7-1.0.1.al8.x86_64                            2/5 \n  Verifying        : git-core-2.43.7-1.0.1.al8.x86_64                       3/5 \n  Verifying        : git-core-doc-2.43.7-1.0.1.al8.noarch                   4/5 \n  Verifying        : perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n\nInstalled:\n  git-2.43.7-1.0.1.al8.x86_64             git-core-2.43.7-1.0.1.al8.x86_64      \n  git-core-doc-2.43.7-1.0.1.al8.noarch    perl-Error-1:0.17025-2.1.al8.noarch   \n  perl-Git-2.43.7-1.0.1.al8.noarch       \n\nComplete!\ngit version 2.43.7\n\n[退出码: 0]\n----------------------------------------\n\n[完成] 插件安装成功！\n', '/usr/local/git', NULL, '1', '2025-12-01 14:09:13', '2025-12-01 14:13:51', 1);
INSERT INTO `t_plugin_install` VALUES (9, 1, 23, 'latest', 'UNINSTALLING', '========================================\n开始安装插件: Git\n版本: latest\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装命令: yum install -y git && git --version\n----------------------------------------\nLast metadata expiration check: 23:05:47 ago on Sun 30 Nov 2025 03:10:16 PM CST.\nDependencies resolved.\n================================================================================\n Package          Arch       Version                  Repository           Size\n================================================================================\nInstalling:\n git              x86_64     2.43.7-1.0.1.al8         alinux3-updates      93 k\nInstalling dependencies:\n git-core         x86_64     2.43.7-1.0.1.al8         alinux3-updates      11 M\n git-core-doc     noarch     2.43.7-1.0.1.al8         alinux3-updates     3.1 M\n perl-Error       noarch     1:0.17025-2.1.al8        alinux3-os           46 k\n perl-Git         noarch     2.43.7-1.0.1.al8         alinux3-updates      79 k\n\nTransaction Summary\n================================================================================\nInstall  5 Packages\n\nTotal download size: 15 M\nInstalled size: 46 M\nDownloading Packages:\n(1/5): git-2.43.7-1.0.1.al8.x86_64.rpm          1.8 MB/s |  93 kB     00:00    \n(2/5): perl-Error-0.17025-2.1.al8.noarch.rpm    475 kB/s |  46 kB     00:00    \n(3/5): git-core-doc-2.43.7-1.0.1.al8.noarch.rpm  30 MB/s | 3.1 MB     00:00    \n(4/5): git-core-2.43.7-1.0.1.al8.x86_64.rpm      42 MB/s |  11 MB     00:00    \n(5/5): perl-Git-2.43.7-1.0.1.al8.noarch.rpm     463 kB/s |  79 kB     00:00    \n--------------------------------------------------------------------------------\nTotal                                            53 MB/s |  15 MB     00:00     \nRunning transaction check\nTransaction check succeeded.\nRunning transaction test\nTransaction test succeeded.\nRunning transaction\n  Preparing        :                                                        1/1 \n  Installing       : git-core-2.43.7-1.0.1.al8.x86_64                       1/5 \n  Installing       : git-core-doc-2.43.7-1.0.1.al8.noarch                   2/5 \n  Installing       : perl-Error-1:0.17025-2.1.al8.noarch                    3/5 \n  Installing       : git-2.43.7-1.0.1.al8.x86_64                            4/5 \n  Installing       : perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n  Running scriptlet: perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n  Verifying        : perl-Error-1:0.17025-2.1.al8.noarch                    1/5 \n  Verifying        : git-2.43.7-1.0.1.al8.x86_64                            2/5 \n  Verifying        : git-core-2.43.7-1.0.1.al8.x86_64                       3/5 \n  Verifying        : git-core-doc-2.43.7-1.0.1.al8.noarch                   4/5 \n  Verifying        : perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n\nInstalled:\n  git-2.43.7-1.0.1.al8.x86_64             git-core-2.43.7-1.0.1.al8.x86_64      \n  git-core-doc-2.43.7-1.0.1.al8.noarch    perl-Error-1:0.17025-2.1.al8.noarch   \n  perl-Git-2.43.7-1.0.1.al8.noarch       \n\nComplete!\ngit version 2.43.7\n\n[退出码: 0]\n----------------------------------------\n\n[完成] 插件安装成功！\n', '/usr/local/git', NULL, '1', '2025-12-01 14:15:58', '2025-12-01 14:24:21', 1);
INSERT INTO `t_plugin_install` VALUES (10, 1, 23, 'latest', 'UNINSTALLING', '========================================\n开始安装插件: Git (latest)\n目标服务器: 101.201.55.110\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装命令: yum install -y git && git --version\nLast metadata expiration check: 23:14:17 ago on Sun 30 Nov 2025 03:10:16 PM CST.\nDependencies resolved.\n================================================================================\n Package          Arch       Version                  Repository           Size\n================================================================================\nInstalling:\n git              x86_64     2.43.7-1.0.1.al8         alinux3-updates      93 k\nInstalling dependencies:\n git-core         x86_64     2.43.7-1.0.1.al8         alinux3-updates      11 M\n git-core-doc     noarch     2.43.7-1.0.1.al8         alinux3-updates     3.1 M\n perl-Error       noarch     1:0.17025-2.1.al8        alinux3-os           46 k\n perl-Git         noarch     2.43.7-1.0.1.al8         alinux3-updates      79 k\n\nTransaction Summary\n================================================================================\nInstall  5 Packages\n\nTotal download size: 15 M\nInstalled size: 46 M\nDownloading Packages:\n(1/5): git-2.43.7-1.0.1.al8.x86_64.rpm          4.2 MB/s |  93 kB     00:00    \n(2/5): perl-Error-0.17025-2.1.al8.noarch.rpm    1.2 MB/s |  46 kB     00:00    \n(3/5): perl-Git-2.43.7-1.0.1.al8.noarch.rpm     4.0 MB/s |  79 kB     00:00    \n(4/5): git-core-doc-2.43.7-1.0.1.al8.noarch.rpm  22 MB/s | 3.1 MB     00:00    \n(5/5): git-core-2.43.7-1.0.1.al8.x86_64.rpm      42 MB/s |  11 MB     00:00    \n--------------------------------------------------------------------------------\nTotal                                            53 MB/s |  15 MB     00:00     \nRunning transaction check\nTransaction check succeeded.\nRunning transaction test\nTransaction test succeeded.\nRunning transaction\n  Preparing        :                                                        1/1 \n  Installing       : git-core-2.43.7-1.0.1.al8.x86_64                       1/5 \n  Installing       : git-core-doc-2.43.7-1.0.1.al8.noarch                   2/5 \n  Installing       : perl-Error-1:0.17025-2.1.al8.noarch                    3/5 \n  Installing       : git-2.43.7-1.0.1.al8.x86_64                            4/5 \n  Installing       : perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n  Running scriptlet: perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n  Verifying        : perl-Error-1:0.17025-2.1.al8.noarch                    1/5 \n  Verifying        : git-2.43.7-1.0.1.al8.x86_64                            2/5 \n  Verifying        : git-core-2.43.7-1.0.1.al8.x86_64                       3/5 \n  Verifying        : git-core-doc-2.43.7-1.0.1.al8.noarch                   4/5 \n  Verifying        : perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n\nInstalled:\n  git-2.43.7-1.0.1.al8.x86_64             git-core-2.43.7-1.0.1.al8.x86_64      \n  git-core-doc-2.43.7-1.0.1.al8.noarch    perl-Error-1:0.17025-2.1.al8.noarch   \n  perl-Git-2.43.7-1.0.1.al8.noarch       \n\nComplete!\ngit version 2.43.7\n\n========================================\n安装成功！\n========================================\n[SSH] 连接已关闭\n', NULL, '2025-12-01 14:24:31', '1', '2025-12-01 14:24:31', '2025-12-01 14:26:07', 1);
INSERT INTO `t_plugin_install` VALUES (11, 1, 23, 'latest', 'UNINSTALLING', '========================================\n开始安装插件: Git (latest)\n目标服务器: 101.201.55.110\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装命令: yum install -y git && git --version\nLast metadata expiration check: 23:18:46 ago on Sun 30 Nov 2025 03:10:16 PM CST.\nDependencies resolved.\n================================================================================\n Package          Arch       Version                  Repository           Size\n================================================================================\nInstalling:\n git              x86_64     2.43.7-1.0.1.al8         alinux3-updates      93 k\nInstalling dependencies:\n git-core         x86_64     2.43.7-1.0.1.al8         alinux3-updates      11 M\n git-core-doc     noarch     2.43.7-1.0.1.al8         alinux3-updates     3.1 M\n perl-Error       noarch     1:0.17025-2.1.al8        alinux3-os           46 k\n perl-Git         noarch     2.43.7-1.0.1.al8         alinux3-updates      79 k\n\nTransaction Summary\n================================================================================\nInstall  5 Packages\n\nTotal download size: 15 M\nInstalled size: 46 M\nDownloading Packages:\n(1/5): git-2.43.7-1.0.1.al8.x86_64.rpm          4.1 MB/s |  93 kB     00:00    \n(2/5): perl-Error-0.17025-2.1.al8.noarch.rpm    432 kB/s |  46 kB     00:00    \n(3/5): git-core-doc-2.43.7-1.0.1.al8.noarch.rpm  23 MB/s | 3.1 MB     00:00    \n(4/5): git-core-2.43.7-1.0.1.al8.x86_64.rpm      50 MB/s |  11 MB     00:00    \n(5/5): perl-Git-2.43.7-1.0.1.al8.noarch.rpm     660 kB/s |  79 kB     00:00    \n--------------------------------------------------------------------------------\nTotal                                            62 MB/s |  15 MB     00:00     \nRunning transaction check\nTransaction check succeeded.\nRunning transaction test\nTransaction test succeeded.\nRunning transaction\n  Preparing        :                                                        1/1 \n  Installing       : git-core-2.43.7-1.0.1.al8.x86_64                       1/5 \n  Installing       : git-core-doc-2.43.7-1.0.1.al8.noarch                   2/5 \n  Installing       : perl-Error-1:0.17025-2.1.al8.noarch                    3/5 \n  Installing       : git-2.43.7-1.0.1.al8.x86_64                            4/5 \n  Installing       : perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n  Running scriptlet: perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n  Verifying        : perl-Error-1:0.17025-2.1.al8.noarch                    1/5 \n  Verifying        : git-2.43.7-1.0.1.al8.x86_64                            2/5 \n  Verifying        : git-core-2.43.7-1.0.1.al8.x86_64                       3/5 \n  Verifying        : git-core-doc-2.43.7-1.0.1.al8.noarch                   4/5 \n  Verifying        : perl-Git-2.43.7-1.0.1.al8.noarch                       5/5 \n\nInstalled:\n  git-2.43.7-1.0.1.al8.x86_64             git-core-2.43.7-1.0.1.al8.x86_64      \n  git-core-doc-2.43.7-1.0.1.al8.noarch    perl-Error-1:0.17025-2.1.al8.noarch   \n  perl-Git-2.43.7-1.0.1.al8.noarch       \n\nComplete!\ngit version 2.43.7\n\n========================================\n安装成功！\n========================================\n[SSH] 连接已关闭\n', NULL, '2025-12-01 14:28:57', '1', '2025-12-01 14:28:57', '2025-12-01 14:30:51', 1);
INSERT INTO `t_plugin_install` VALUES (12, 1, 28, '3.11', 'UNINSTALLING', '========================================\n开始安装插件: Python 3 (3.11)\n目标服务器: 101.201.55.110\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装命令: yum install -y python3 python3-pip && python3 --version && pip3 --version\nLast metadata expiration check: 23:20:52 ago on Sun 30 Nov 2025 03:10:16 PM CST.\nPackage python36-3.6.8-38.module+al8+10+4ba10e20.x86_64 is already installed.\nPackage python3-pip-9.0.3-24.0.1.al8.noarch is already installed.\nDependencies resolved.\nNothing to do.\nComplete!\nPython 3.6.8\npip 9.0.3 from /usr/lib/python3.6/site-packages (python 3.6)\n\n========================================\n安装成功！\n========================================\n[SSH] 连接已关闭\n', NULL, '2025-12-01 14:31:06', '1', '2025-12-01 14:31:06', '2025-12-01 14:31:36', 1);
INSERT INTO `t_plugin_install` VALUES (13, 1, 29, '3.9.6', 'UNINSTALLING', '========================================\n开始安装插件: Maven (3.9.6)\n目标服务器: 101.201.55.110\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装命令: cd /tmp && wget https://dlcdn.apache.org/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.tar.gz && tar -zxf apache-maven-3.9.6-bin.tar.gz -C /usr/local/ && ln -sf /usr/local/apache-maven-3.9.6/bin/mvn /usr/bin/mvn && mvn --version\n[STDERR] --2025-12-01 14:31:53--  https://dlcdn.apache.org/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.tar.gz\n[STDERR] Resolving dlcdn.apache.org (dlcdn.apache.org)... 151.101.2.132, 2a04:4e42::644\n[STDERR] Connecting to dlcdn.apache.org (dlcdn.apache.org)|151.101.2.132|:443... failed: Connection timed out.\n[STDERR] Connecting to dlcdn.apache.org (dlcdn.apache.org)|2a04:4e42::644|:443... failed: Network is unreachable.\n[SSH] 连接已关闭\n\n[错误] 命令执行失败，退出码: 4\n', NULL, '2025-12-01 14:31:53', '1', '2025-12-01 14:31:53', '2025-12-01 14:36:17', 1);
INSERT INTO `t_plugin_install` VALUES (14, 1, 29, '3.9.6', 'UNINSTALLING', '========================================\n开始安装插件: Maven (3.9.6)\n目标服务器: 101.201.55.110\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装命令: cd /tmp && wget https://dlcdn.apache.org/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.tar.gz && tar -zxf apache-maven-3.9.6-bin.tar.gz -C /usr/local/ && ln -sf /usr/local/apache-maven-3.9.6/bin/mvn /usr/bin/mvn && mvn --version\n[STDERR] --2025-12-01 14:36:17--  https://dlcdn.apache.org/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.tar.gz\n[STDERR] Resolving dlcdn.apache.org (dlcdn.apache.org)... 151.101.2.132, 2a04:4e42::644\n[STDERR] Connecting to dlcdn.apache.org (dlcdn.apache.org)|151.101.2.132|:443... connected.\n[STDERR] HTTP request sent, awaiting response... 404 Not Found\n[STDERR] 2025-12-01 14:36:18 ERROR 404: Not Found.\n[STDERR] \n[SSH] 连接已关闭\n\n[错误] 命令执行失败，退出码: 8\n', NULL, '2025-12-01 14:36:17', '1', '2025-12-01 14:36:17', '2025-12-01 14:42:36', 1);
INSERT INTO `t_plugin_install` VALUES (15, 1, 29, '3.9.11', 'SUCCESS', '========================================\n开始安装插件: Maven (3.9.11)\n目标服务器: 101.201.55.110\n========================================\n\n[SSH] 连接服务器: 101.201.55.110\n[SSH] 连接成功\n\n[安装] 执行安装命令: cd /tmp && wget https://dlcdn.apache.org/maven/maven-3/3.9.11/binaries/apache-maven-3.9.11-bin.tar.gz && tar -zxf apache-maven-3.9.11-bin.tar.gz -C /usr/local/ && ln -sf /usr/local/apache-maven-3.9.11/bin/mvn /usr/bin/mvn && mvn --version\nApache Maven 3.9.11 (3e54c93a704957b63ee3494413a2b544fd3d825b)\nMaven home: /usr/local/apache-maven-3.9.11\nJava version: 17.0.15, vendor: Red Hat, Inc., runtime: /usr/lib/jvm/java-17-openjdk-17.0.15.0.6-2.0.2.1.al8.x86_64\nDefault locale: en_US, platform encoding: UTF-8\nOS name: \"linux\", version: \"5.10.134-18.al8.x86_64\", arch: \"amd64\", family: \"unix\"\n[STDERR] --2025-12-01 14:42:35--  https://dlcdn.apache.org/maven/maven-3/3.9.11/binaries/apache-maven-3.9.11-bin.tar.gz\n[STDERR] Resolving dlcdn.apache.org (dlcdn.apache.org)... 151.101.2.132, 2a04:4e42::644\n[STDERR] Connecting to dlcdn.apache.org (dlcdn.apache.org)|151.101.2.132|:443... connected.\n[STDERR] HTTP request sent, awaiting response... 200 OK\n[STDERR] Length: 9160848 (8.7M) [application/x-gzip]\n[STDERR] Saving to: ‘apache-maven-3.9.11-bin.tar.gz’\n[STDERR] \n[STDERR]      0K .......... .......... .......... .......... ..........  0% 56.8K 2m37s\n[STDERR]     50K .......... .......... .......... .......... ..........  1% 4.81K 16m37s\n[STDERR]    100K .......... .......... .......... .......... ..........  1% 37.1K 12m20s\n[STDERR]    150K .......... .......... .......... .......... ..........  2% 53.5K 9m53s\n[STDERR]    200K .......... .......... .......... .......... ..........  2% 68.6K 8m17s\n[STDERR]    250K .......... .......... .......... .......... ..........  3% 80.9K 7m10s\n[STDERR]    300K .......... .......... .......... .......... ..........  3% 86.8K 6m20s\n[STDERR]    350K .......... .......... .......... .......... ..........  4% 82.0K 5m44s\n[STDERR]    400K .......... .......... .......... .......... ..........  5% 74.8K 5m16s\n[STDERR]    450K .......... .......... .......... .......... ..........  5% 89.7K 4m53s\n[STDERR]    500K .......... .......... .......... .......... ..........  6% 94.1K 4m32s\n[STDERR]    550K .......... .......... .......... .......... ..........  6%  105K 4m15s\n[STDERR]    600K .......... .......... .......... .......... ..........  7%  112K 4m0s\n[STDERR]    650K .......... .......... .......... .......... ..........  7% 84.5K 3m48s\n[STDERR]    700K .......... .......... .......... .......... ..........  8%  106K 3m37s\n[STDERR]    750K .......... .......... .......... .......... ..........  8% 94.0K 3m27s\n[STDERR]    800K .......... .......... .......... .......... ..........  9% 88.3K 3m19s\n[STDERR]    850K .......... .......... .......... .......... .......... 10%  107K 3m11s\n[STDERR]    900K .......... .......... .......... .......... .......... 10% 82.8K 3m5s\n[STDERR]    950K .......... .......... .......... .......... .......... 11% 93.4K 2m59s\n[STDERR]   1000K .......... .......... .......... .......... .......... 11%  112K 2m53s\n[STDERR]   1050K .......... .......... .......... .......... .......... 12% 88.3K 2m48s\n[STDERR]   1100K .......... .......... .......... .......... .......... 12%  132K 2m42s\n[STDERR]   1150K .......... .......... .......... .......... .......... 13%  122K 2m37s\n[STDERR]   1200K .......... .......... .......... .......... .......... 13%  117K 2m33s\n[STDERR]   1250K .......... .......... .......... .......... .......... 14%  130K 2m28s\n[STDERR]   1300K .......... .......... .......... .......... .......... 15%  136K 2m24s\n[STDERR]   1350K .......... .......... .......... .......... .......... 15%  107K 2m20s\n[STDERR]   1400K .......... .......... .......... .......... .......... 16%  141K 2m16s\n[STDERR]   1450K .......... .......... .......... .......... .......... 16%  166K 2m12s\n[STDERR]   1500K .......... .......... .......... .......... .......... 17%  168K 2m9s\n[STDERR]   1550K .......... .......... .......... .......... .......... 17%  179K 2m5s\n[STDERR]   1600K .......... .......... .......... .......... .......... 18%  173K 2m2s\n[STDERR]   1650K .......... .......... .......... .......... .......... 19%  160K 1m59s\n[STDERR]   1700K .......... .......... .......... .......... .......... 19%  113K 1m56s\n[STDERR]   1750K .......... .......... .......... .......... .......... 20%  145K 1m54s\n[STDERR]   1800K .......... .......... .......... .......... .......... 20%  139K 1m51s\n[STDERR]   1850K .......... .......... .......... .......... .......... 21%  129K 1m49s\n[STDERR]   1900K .......... .......... .......... .......... .......... 21%  161K 1m46s\n[STDERR]   1950K .......... .......... .......... .......... .......... 22%  142K 1m44s\n[STDERR]   2000K .......... .......... .......... .......... .......... 22%  114K 1m42s\n[STDERR]   2050K .......... .......... .......... .......... .......... 23%  134K 1m41s\n[STDERR]   2100K .......... .......... .......... .......... .......... 24%  112K 99s\n[STDERR]   2150K .......... .......... .......... .......... .......... 24% 92.4K 98s\n[STDERR]   2200K .......... .......... .......... .......... .......... 25% 95.1K 96s\n[STDERR]   2250K .......... .......... .......... .......... .......... 25% 84.7K 95s\n[STDERR]   2300K .......... .......... .......... .......... .......... 26% 59.7K 95s\n[STDERR]   2350K .......... .......... .......... .......... .......... 26%  101K 93s\n[STDERR]   2400K .......... .......... .......... .......... .......... 27% 75.3K 93s\n[STDERR]   2450K .......... .......... .......... .......... .......... 27% 79.1K 92s\n[STDERR]   2500K .......... .......... .......... .......... .......... 28% 90.1K 91s\n[STDERR]   2550K .......... .......... .......... .......... .......... 29%  107K 89s\n[STDERR]   2600K .......... .......... .......... .......... .......... 29%  102K 88s\n[STDERR]   2650K .......... .......... .......... .......... .......... 30%  103K 87s\n[STDERR]   2700K .......... .......... .......... .......... .......... 30% 68.4K 86s\n[STDERR]   2750K .......... .......... .......... .......... .......... 31%  102K 85s\n[STDERR]   2800K .......... .......... .......... .......... .......... 31%  122K 84s\n[STDERR]   2850K .......... .......... .......... .......... .......... 32% 96.6K 83s\n[STDERR]   2900K .......... .......... .......... .......... .......... 32% 87.9K 82s\n[STDERR]   2950K .......... .......... .......... .......... .......... 33% 71.0K 81s\n[STDERR]   3000K .......... .......... .......... .......... .......... 34%  132K 80s\n[STDERR]   3050K .......... .......... .......... .......... .......... 34% 93.9K 79s\n[STDERR]   3100K .......... .......... .......... .......... .......... 35% 87.1K 78s\n[STDERR]   3150K .......... .......... .......... .......... .......... 35%  116K 77s\n[STDERR]   3200K .......... .......... .......... .......... .......... 36%  121K 76s\n[STDERR]   3250K .......... .......... .......... .......... .......... 36%  117K 75s\n[STDERR]   3300K .......... .......... .......... .......... .......... 37%  124K 74s\n[STDERR]   3350K .......... .......... .......... .......... .......... 38%  120K 73s\n[STDERR]   3400K .......... .......... .......... .......... .......... 38% 85.3K 72s\n[STDERR]   3450K .......... .......... .......... .......... .......... 39%  121K 71s\n[STDERR]   3500K .......... .......... .......... .......... .......... 39%  125K 70s\n[STDERR]   3550K .......... .......... .......... .......... .......... 40%  128K 69s\n[STDERR]   3600K .......... .......... .......... .......... .......... 40%  146K 68s\n[STDERR]   3650K .......... .......... .......... .......... .......... 41% 70.5K 67s\n[STDERR]   3700K .......... .......... .......... .......... .......... 41%  147K 66s\n[STDERR]   3750K .......... .......... .......... .......... .......... 42%  114K 65s\n[STDERR]   3800K .......... .......... .......... .......... .......... 43%  122K 64s\n[STDERR]   3850K .......... .......... .......... .......... .......... 43%  130K 63s\n[STDERR]   3900K .......... .......... .......... .......... .......... 44%  117K 62s\n[STDERR]   3950K .......... .......... .......... .......... .......... 44% 74.0K 62s\n[STDERR]   4000K .......... .......... .......... .......... .......... 45% 66.0K 61s\n[STDERR]   4050K .......... .......... .......... .......... .......... 45% 91.9K 61s\n[STDERR]   4100K .......... .......... .......... .......... .......... 46% 83.0K 60s\n[STDERR]   4150K .......... .......... .......... .......... .......... 46% 70.0K 60s\n[STDERR]   4200K .......... .......... .......... .......... .......... 47% 77.3K 59s\n[STDERR]   4250K .......... .......... .......... .......... .......... 48% 87.4K 58s\n[STDERR]   4300K .......... .......... .......... .......... .......... 48% 57.9K 58s\n[STDERR]   4350K .......... .......... .......... .......... .......... 49% 45.7K 58s\n[STDERR]   4400K .......... .......... .......... .......... .......... 49% 56.1K 57s\n[STDERR]   4450K .......... .......... .......... .......... .......... 50% 51.2K 57s\n[STDERR]   4500K .......... .......... .......... .......... .......... 50% 53.3K 57s\n[STDERR]   4550K .......... .......... .......... .......... .......... 51% 48.9K 56s\n[STDERR]   4600K .......... .......... .......... .......... .......... 51% 49.8K 56s\n[STDERR]   4650K .......... .......... .......... .......... .......... 52% 70.3K 55s\n[STDERR]   4700K .......... .......... .......... .......... .......... 53% 76.8K 55s\n[STDERR]   4750K .......... .......... .......... .......... .......... 53% 50.6K 54s\n[STDERR]   4800K .......... .......... .......... .......... .......... 54% 60.9K 54s\n[STDERR]   4850K .......... .......... .......... .......... .......... 54% 59.8K 53s\n[STDERR]   4900K .......... .......... .......... .......... .......... 55% 45.9K 53s\n[STDERR]   4950K .......... .......... .......... .......... .......... 55% 45.8K 53s\n[STDERR]   5000K .......... .......... .......... .......... .......... 56% 32.3K 53s\n[STDERR]   5050K .......... .......... .......... .......... .......... 57% 45.0K 52s\n[STDERR]   5100K .......... .......... .......... .......... .......... 57% 67.0K 52s\n[STDERR]   5150K .......... .......... .......... .......... .......... 58% 61.2K 51s\n[STDERR]   5200K .......... .......... .......... .......... .......... 58% 85.7K 50s\n[STDERR]   5250K .......... .......... .......... .......... .......... 59%  115K 50s\n[STDERR]   5300K .......... .......... .......... .......... .......... 59%  157K 49s\n[STDERR]   5350K .......... .......... .......... .......... .......... 60%  178K 48s\n[STDERR]   5400K .......... .......... .......... .......... .......... 60%  224K 47s\n[STDERR]   5450K .......... .......... .......... .......... .......... 61%  188K 46s\n[STDERR]   5500K .......... .......... .......... .......... .......... 62%  291K 45s\n[STDERR]   5550K .......... .......... .......... .......... .......... 62%  311K 44s\n[STDERR]   5600K .......... .......... .......... .......... .......... 63%  312K 43s\n[STDERR]   5650K .......... .......... .......... .......... .......... 63%  161K 42s\n[STDERR]   5700K .......... .......... .......... .......... .......... 64%  189M 41s\n[STDERR]   5750K .......... .......... .......... .......... .......... 64%  306K 40s\n[STDERR]   5800K .......... .......... .......... .......... .......... 65%  275K 39s\n[STDERR]   5850K .......... .......... .......... .......... .......... 65%  283K 38s\n[STDERR]   5900K .......... .......... .......... .......... .......... 66%  190K 38s\n[STDERR]   5950K .......... .......... .......... .......... .......... 67%  611K 37s\n[STDERR]   6000K .......... .......... .......... .......... .......... 67%  217K 36s\n[STDERR]   6050K .......... .......... .......... .......... .......... 68%  238K 35s\n[STDERR]   6100K .......... .......... .......... .......... .......... 68%  184K 34s\n[STDERR]   6150K .......... .......... .......... .......... .......... 69%  267K 34s\n[STDERR]   6200K .......... .......... .......... .......... .......... 69%  264K 33s\n[STDERR]   6250K .......... .......... .......... .......... .......... 70%  145K 32s\n[STDERR]   6300K .......... .......... .......... .......... .......... 70%  557K 31s\n[STDERR]   6350K .......... .......... .......... .......... .......... 71%  212K 31s\n[STDERR]   6400K .......... .......... .......... .......... .......... 72%  110K 30s\n[STDERR]   6450K .......... .......... .......... .......... .......... 72%  229K 29s\n[STDERR]   6500K .......... .......... .......... .......... .......... 73%  175K 28s\n[STDERR]   6550K .......... .......... .......... .......... .......... 73%  150K 28s\n[STDERR]   6600K .......... .......... .......... .......... .......... 74%  184K 27s\n[STDERR]   6650K .......... .......... .......... .......... .......... 74%  172K 26s\n[STDERR]   6700K .......... .......... .......... .......... .......... 75%  188K 26s\n[STDERR]   6750K .......... .......... .......... .......... .......... 76%  107K 25s\n[STDERR]   6800K .......... .......... .......... .......... .......... 76%  178K 24s\n[STDERR]   6850K .......... .......... .......... .......... .......... 77% 95.4K 24s\n[STDERR]   6900K .......... .......... .......... .......... .......... 77% 76.0K 23s\n[STDERR]   6950K .......... .......... .......... .......... .......... 78%  118K 23s\n[STDERR]   7000K .......... .......... .......... .......... .......... 78% 84.6K 22s\n[STDERR]   7050K .......... .......... .......... .......... .......... 79% 86.7K 21s\n[STDERR]   7100K .......... .......... .......... .......... .......... 79%  103K 21s\n[STDERR]   7150K .......... .......... .......... .......... .......... 80% 98.9K 20s\n[STDERR]   7200K .......... .......... .......... .......... .......... 81%  114K 20s\n[STDERR]   7250K .......... .......... .......... .......... .......... 81%  132K 19s\n[STDERR]   7300K .......... .......... .......... .......... .......... 82% 98.1K 18s\n[STDERR]   7350K .......... .......... .......... .......... .......... 82%  141K 18s\n[STDERR]   7400K .......... .......... .......... .......... .......... 83%  173K 17s\n[STDERR]   7450K .......... .......... .......... .......... .......... 83%  125K 17s\n[STDERR]   7500K .......... .......... .......... .......... .......... 84% 78.0K 16s\n[STDERR]   7550K .......... .......... .......... .......... .......... 84% 97.9K 15s\n[STDERR]   7600K .......... .......... .......... .......... .......... 85% 82.3K 15s\n[STDERR]   7650K .......... .......... .......... .......... .......... 86% 80.2K 14s\n[STDERR]   7700K .......... .......... .......... .......... .......... 86% 81.2K 14s\n[STDERR]   7750K .......... .......... .......... .......... .......... 87% 88.7K 13s\n[STDERR]   7800K .......... .......... .......... .......... .......... 87% 88.8K 13s\n[STDERR]   7850K .......... .......... .......... .......... .......... 88% 46.1K 12s\n[STDERR]   7900K .......... .......... .......... .......... .......... 88% 54.0K 12s\n[STDERR]   7950K .......... .......... .......... .......... .......... 89% 59.8K 11s\n[STDERR]   8000K .......... .......... .......... .......... .......... 89% 45.1K 10s\n[STDERR]   8050K .......... .......... .......... .......... .......... 90% 69.1K 10s\n[STDERR]   8100K .......... .......... .......... .......... .......... 91% 52.3K 9s\n[STDERR]   8150K .......... .......... .......... .......... .......... 91% 88.0K 9s\n[STDERR]   8200K .......... .......... .......... .......... .......... 92% 86.3K 8s\n[STDERR]   8250K .......... .......... .......... .......... .......... 92%  117K 8s\n[STDERR]   8300K .......... .......... .......... .......... .......... 93% 98.5K 7s\n[STDERR]   8350K .......... .......... .......... .......... .......... 93%  148K 6s\n[STDERR]   8400K .......... .......... .......... .......... .......... 94% 88.4K 6s\n[STDERR]   8450K .......... .......... .......... .......... .......... 95%  142K 5s\n[STDERR]   8500K .......... .......... .......... .......... .......... 95% 80.4K 5s\n[STDERR]   8550K .......... .......... .......... .......... .......... 96% 91.0K 4s\n[STDERR]   8600K .......... .......... .......... .......... .......... 96% 77.2K 3s\n[STDERR]   8650K .......... .......... .......... .......... .......... 97% 72.6K 3s\n[STDERR]   8700K .......... .......... .......... .......... .......... 97% 75.5K 2s\n[STDERR]   8750K .......... .......... .......... .......... .......... 98% 87.1K 2s\n[STDERR]   8800K .......... .......... .......... .......... .......... 98% 57.2K 1s\n[STDERR]   8850K .......... .......... .......... .......... .......... 99% 82.3K 1s\n[STDERR]   8900K .......... .......... .......... .......... ......    100%  117K=1m44s\n[STDERR] \n[STDERR] 2025-12-01 14:44:24 (85.7 KB/s) - ‘apache-maven-3.9.11-bin.tar.gz’ saved [9160848/9160848]\n[STDERR] \n\n========================================\n安装成功！\n========================================\n[SSH] 连接已关闭\n', NULL, '2025-12-01 14:42:35', '1', '2025-12-01 14:42:35', '2025-12-01 14:42:35', 0);

-- ----------------------------
-- Table structure for t_project
-- ----------------------------
DROP TABLE IF EXISTS `t_project`;
CREATE TABLE `t_project`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目名称',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '项目描述',
  `git_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'Git地址',
  `branch` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'master' COMMENT '分支',
  `git_username` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Git用户名',
  `git_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Git密码',
  `auto_deploy` tinyint(1) NULL DEFAULT 0 COMMENT '是否自动部署：0-否，1-是',
  `deploy_script` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '部署脚本',
  `deploy_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '/home/deploy/' COMMENT '部署路径',
  `app_port` int NULL DEFAULT NULL COMMENT '端口',
  `project_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目类型：JAVA/VUE',
  `build_command` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '构建命令',
  `build_dir` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产物路径',
  `server_id` bigint NULL DEFAULT NULL COMMENT '关联服务器ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NULL DEFAULT 0 COMMENT '删除标记',
  `env` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'development' COMMENT '环境（development/test/production等）',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `server_id`(`server_id` ASC) USING BTREE,
  INDEX `idx_project_env`(`env` ASC) USING BTREE,
  CONSTRAINT `t_project_ibfk_1` FOREIGN KEY (`server_id`) REFERENCES `t_server` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '项目表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_project
-- ----------------------------
INSERT INTO `t_project` VALUES (1, 'mars-boot-test', '测试', 'https://gitee.com/Marsfactory/mars-springboot-deploy.git', 'master', 'wqexpore@163.com', 'wq850994281', 1, '#!/bin/bash\n# Java 项目部署脚本\n\nAPP_PORT={{appPort}}\nDEPLOY_DIR=\"{{uploadPath}}\"\nLOG_FILE=\"$DEPLOY_DIR/app.log\"\n\necho \"========================================\"\necho \"开始部署Java应用\"\necho \"========================================\"\n\n# 1. 停止旧进程\necho \"[步骤1] 正在停止旧进程...\"\nPID=$(lsof -t -i:$APP_PORT 2>/dev/null)\nif [ ! -z \"$PID\" ]; then\n  kill -15 $PID\n  sleep 3\n  if ps -p $PID > /dev/null 2>&1; then\n    kill -9 $PID\n    echo \"已强制停止进程: $PID\"\n  else\n    echo \"已优雅停止进程: $PID\"\n  fi\nelse\n  echo \"未找到运行中的进程\"\nfi\n\nsleep 2\n\n# 2. 备份旧版本（上传新jar前可能已有旧jar在运行）\necho \"[步骤2] 备份旧版本...\"\n# 查找所有jar文件（按修改时间排序）\nJAR_FILES=($(ls -t $DEPLOY_DIR/*.jar 2>/dev/null | grep -v \'\\.bak$\'))\nJAR_COUNT=${#JAR_FILES[@]}\n\necho \"找到 $JAR_COUNT 个jar文件\"\n\nif [ $JAR_COUNT -gt 1 ]; then\n  # 有多个jar，备份除了最新的之外的所有jar\n  echo \"检测到多个jar文件，开始备份旧版本...\"\n  for ((i=1; i<$JAR_COUNT; i++)); do\n    OLD_JAR=\"${JAR_FILES[i]}\"\n    OLD_JAR_NAME=$(basename \"$OLD_JAR\")\n    BACKUP_NAME=\"${OLD_JAR_NAME%.jar}_$(date +%Y%m%d_%H%M%S).jar.bak\"\n    mv \"$OLD_JAR\" \"$DEPLOY_DIR/$BACKUP_NAME\"\n    echo \"已备份: $OLD_JAR_NAME -> $BACKUP_NAME\"\n  done\n  # 保留最近3个备份\n  ls -t $DEPLOY_DIR/*.jar.bak 2>/dev/null | tail -n +4 | xargs rm -f 2>/dev/null\nelif [ $JAR_COUNT -eq 1 ]; then\n  echo \"只有一个jar文件，无需备份\"\nelse\n  echo \"未找到jar文件，可能是首次部署\"\nfi\n\n# 3. 使用最新的jar\necho \"[步骤3] 准备新版本...\"\n# 重新查找jar文件（因为备份后可能只剩下最新的）\nJAR_FILE=$(ls -t $DEPLOY_DIR/*.jar 2>/dev/null | grep -v \'\\.bak$\' | head -n 1)\n\nif [ -z \"$JAR_FILE\" ] || [ ! -f \"$JAR_FILE\" ]; then\n  echo \"错误: 未找到可用的jar文件\"\n  exit 1\nfi\n\nJAR_NAME=$(basename \"$JAR_FILE\")\necho \"找到jar文件: $JAR_NAME\"\n\n# 4. 启动新应用\necho \"[步骤4] 正在启动应用...\"\ncd $DEPLOY_DIR\n\n# 清空旧日志\n> $LOG_FILE\n\n# 后台启动应用\nnohup java -jar -Xms512m -Xmx1024m -Dserver.port=$APP_PORT \"$JAR_FILE\" > $LOG_FILE 2>&1 &\nNEW_PID=$!\n\necho \"应用已启动，PID: $NEW_PID\"\necho \"JAR文件: $JAR_NAME\"\necho \"日志文件: $LOG_FILE\"\n\n# 5. 等待应用启动并实时显示日志\necho \"[步骤5] 等待应用启动...\"\necho \"----------------------------------------\"\necho \"应用启动日志：\"\necho \"----------------------------------------\"\n\n# 实时显示日志并检测启动成功\nSTART_TIME=$(date +%s)\nTIMEOUT=60\nSTARTED=false\n\n# 使用 tail -f 实时显示日志，同时检测启动状态\n(\n  tail -f $LOG_FILE &\n  TAIL_PID=$!\n  \n  while true; do\n    CURRENT_TIME=$(date +%s)\n    ELAPSED=$((CURRENT_TIME - START_TIME))\n    \n    # 检查超时\n    if [ $ELAPSED -gt $TIMEOUT ]; then\n      kill $TAIL_PID 2>/dev/null\n      echo \"\"\n      echo \"----------------------------------------\"\n      echo \"警告: 应用启动超时（60秒）\"\n      echo \"请检查日志文件: $LOG_FILE\"\n      exit 1\n    fi\n    \n    # 检查端口是否已监听\n    if lsof -t -i:$APP_PORT > /dev/null 2>&1; then\n      sleep 2\n      kill $TAIL_PID 2>/dev/null\n      STARTED=true\n      break\n    fi\n    \n    # 检查进程是否还在运行\n    if ! ps -p $NEW_PID > /dev/null 2>&1; then\n      kill $TAIL_PID 2>/dev/null\n      echo \"\"\n      echo \"----------------------------------------\"\n      echo \"错误: 应用进程已退出\"\n      echo \"请检查日志文件: $LOG_FILE\"\n      exit 1\n    fi\n    \n    sleep 1\n  done\n  \n  if [ \"$STARTED\" = true ]; then\n    echo \"\"\n    echo \"----------------------------------------\"\n    echo \"应用启动成功！\"\n    echo \"========================================\"\n    echo \"部署完成！\"\n    echo \"JAR文件: $JAR_NAME\"\n    echo \"应用端口: $APP_PORT\"\n    echo \"应用PID: $NEW_PID\"\n    echo \"日志文件: $LOG_FILE\"\n    echo \"========================================\"\n    exit 0\n  fi\n) || exit 1', '/home/deploy222/', 8888, 'JAVA', 'mvn clean package -DskipTests', 'target/*.jar', 1, '2025-11-28 11:37:12', '2025-11-28 15:54:19', 0, 'development');
INSERT INTO `t_project` VALUES (2, 'mars-test', '后台测试', 'https://gitee.com/Marsfactory/mars-springboot-deploy.git', 'master', 'wqexpore@163.com', 'wq850994281', 1, '#!/bin/bash\n# 自动生成的部署脚本\n\nAPP_NAME=\"app\"\nAPP_PORT={{appPort}}\nDEPLOY_DIR=\"{{uploadPath}}\"\nJAR_FILE=$(ls $DEPLOY_DIR/*.jar | grep -v \'\\.bak$\' | head -n 1)\nLOG_FILE=\"$DEPLOY_DIR/app.log\"\n\necho \"========================================\"\necho \"开始部署应用\"\necho \"========================================\"\n\n# 1. 停止旧进程\necho \"[步骤1] 正在停止旧进程...\"\nPID=$(lsof -t -i:$APP_PORT 2>/dev/null)\nif [ ! -z \"$PID\" ]; then\n  kill -15 $PID\n  sleep 3\n  if ps -p $PID > /dev/null 2>&1; then\n    kill -9 $PID\n    echo \"已强制停止进程: $PID\"\n  else\n    echo \"已优雅停止进程: $PID\"\n  fi\nelse\n  echo \"未找到运行中的进程\"\nfi\n\nsleep 2\n\n# 2. 备份旧版本\necho \"[步骤2] 备份旧版本...\"\nif [ -f \"$DEPLOY_DIR/app.jar\" ]; then\n  BACKUP_NAME=\"app_$(date +%Y%m%d_%H%M%S).jar.bak\"\n  mv $DEPLOY_DIR/app.jar $DEPLOY_DIR/$BACKUP_NAME\n  echo \"已备份为: $BACKUP_NAME\"\n  ls -t $DEPLOY_DIR/*.jar.bak 2>/dev/null | tail -n +4 | xargs rm -f 2>/dev/null\nfi\n\n# 3. 重命名新上传的jar\necho \"[步骤3] 准备新版本...\"\nif [ -f \"$JAR_FILE\" ]; then\n  cp $JAR_FILE $DEPLOY_DIR/app.jar\n  echo \"已准备新版本: app.jar\"\nelse\n  echo \"错误: 未找到jar文件\"\n  exit 1\nfi\n\n# 4. 启动新应用\necho \"[步骤4] 正在启动应用...\"\ncd $DEPLOY_DIR\n\n# 清空旧日志\n> $LOG_FILE\n\n# 后台启动应用\nnohup java -jar -Xms512m -Xmx1024m -Dserver.port=$APP_PORT app.jar > $LOG_FILE 2>&1 &\nNEW_PID=$!\n\necho \"应用已启动，PID: $NEW_PID\"\necho \"日志文件: $LOG_FILE\"\n\n# 5. 等待应用启动并实时显示日志\necho \"[步骤5] 等待应用启动...\"\necho \"----------------------------------------\"\necho \"应用启动日志：\"\necho \"----------------------------------------\"\n\n# 实时显示日志并检测启动成功\nSTART_TIME=$(date +%s)\nTIMEOUT=60\nSTARTED=false\n\n# 使用 tail -f 实时显示日志，同时检测启动状态\n(\n  tail -f $LOG_FILE &\n  TAIL_PID=$!\n  \n  while true; do\n    CURRENT_TIME=$(date +%s)\n    ELAPSED=$((CURRENT_TIME - START_TIME))\n    \n    # 检查超时\n    if [ $ELAPSED -gt $TIMEOUT ]; then\n      kill $TAIL_PID 2>/dev/null\n      echo \"\"\n      echo \"----------------------------------------\"\n      echo \"警告: 应用启动超时（60秒）\"\n      echo \"请检查日志文件: $LOG_FILE\"\n      exit 1\n    fi\n    \n    # 检查端口是否已监听\n    if lsof -t -i:$APP_PORT > /dev/null 2>&1; then\n      sleep 2\n      kill $TAIL_PID 2>/dev/null\n      STARTED=true\n      break\n    fi\n    \n    # 检查进程是否还在运行\n    if ! ps -p $NEW_PID > /dev/null 2>&1; then\n      kill $TAIL_PID 2>/dev/null\n      echo \"\"\n      echo \"----------------------------------------\"\n      echo \"错误: 应用进程已退出\"\n      echo \"请检查日志文件: $LOG_FILE\"\n      exit 1\n    fi\n    \n    sleep 1\n  done\n  \n  if [ \"$STARTED\" = true ]; then\n    echo \"\"\n    echo \"----------------------------------------\"\n    echo \"应用启动成功！\"\n    echo \"========================================\"\n    echo \"部署完成！\"\n    echo \"应用端口: $APP_PORT\"\n    echo \"应用PID: $NEW_PID\"\n    echo \"日志文件: $LOG_FILE\"\n    echo \"========================================\"\n    exit 0\n  fi\n) || exit 1', '/home/deploy/', 8888, 'JAVA', 'mvn clean package -DskipTests', 'target/*.jar', 1, '2025-11-28 16:01:11', '2025-12-01 17:00:55', 1, 'development');
INSERT INTO `t_project` VALUES (3, 'mars-vue', '前端项目', 'https://gitee.com/Marsfactory/mars-vue-deploy.git', 'master', 'wqexpore@163.com', 'wq850994281', 0, '#!/bin/bash\n# 自动生成的部署脚本\n\nAPP_NAME=\"app\"\nAPP_PORT={{appPort}}\nDEPLOY_DIR=\"{{uploadPath}}\"\nJAR_FILE=$(ls $DEPLOY_DIR/*.jar | grep -v \'\\.bak$\' | head -n 1)\nLOG_FILE=\"$DEPLOY_DIR/app.log\"\n\necho \"========================================\"\necho \"开始部署应用\"\necho \"========================================\"\n\n# 1. 停止旧进程\necho \"[步骤1] 正在停止旧进程...\"\nPID=$(lsof -t -i:$APP_PORT 2>/dev/null)\nif [ ! -z \"$PID\" ]; then\n  kill -15 $PID\n  sleep 3\n  if ps -p $PID > /dev/null 2>&1; then\n    kill -9 $PID\n    echo \"已强制停止进程: $PID\"\n  else\n    echo \"已优雅停止进程: $PID\"\n  fi\nelse\n  echo \"未找到运行中的进程\"\nfi\n\nsleep 2\n\n# 2. 备份旧版本\necho \"[步骤2] 备份旧版本...\"\nif [ -f \"$DEPLOY_DIR/app.jar\" ]; then\n  BACKUP_NAME=\"app_$(date +%Y%m%d_%H%M%S).jar.bak\"\n  mv $DEPLOY_DIR/app.jar $DEPLOY_DIR/$BACKUP_NAME\n  echo \"已备份为: $BACKUP_NAME\"\n  ls -t $DEPLOY_DIR/*.jar.bak 2>/dev/null | tail -n +4 | xargs rm -f 2>/dev/null\nfi\n\n# 3. 重命名新上传的jar\necho \"[步骤3] 准备新版本...\"\nif [ -f \"$JAR_FILE\" ]; then\n  cp $JAR_FILE $DEPLOY_DIR/app.jar\n  echo \"已准备新版本: app.jar\"\nelse\n  echo \"错误: 未找到jar文件\"\n  exit 1\nfi\n\n# 4. 启动新应用\necho \"[步骤4] 正在启动应用...\"\ncd $DEPLOY_DIR\n\n# 清空旧日志\n> $LOG_FILE\n\n# 后台启动应用\nnohup java -jar -Xms512m -Xmx1024m -Dserver.port=$APP_PORT app.jar > $LOG_FILE 2>&1 &\nNEW_PID=$!\n\necho \"应用已启动，PID: $NEW_PID\"\necho \"日志文件: $LOG_FILE\"\n\n# 5. 等待应用启动并实时显示日志\necho \"[步骤5] 等待应用启动...\"\necho \"----------------------------------------\"\necho \"应用启动日志：\"\necho \"----------------------------------------\"\n\n# 实时显示日志并检测启动成功\nSTART_TIME=$(date +%s)\nTIMEOUT=60\nSTARTED=false\n\n# 使用 tail -f 实时显示日志，同时检测启动状态\n(\n  tail -f $LOG_FILE &\n  TAIL_PID=$!\n  \n  while true; do\n    CURRENT_TIME=$(date +%s)\n    ELAPSED=$((CURRENT_TIME - START_TIME))\n    \n    # 检查超时\n    if [ $ELAPSED -gt $TIMEOUT ]; then\n      kill $TAIL_PID 2>/dev/null\n      echo \"\"\n      echo \"----------------------------------------\"\n      echo \"警告: 应用启动超时（60秒）\"\n      echo \"请检查日志文件: $LOG_FILE\"\n      exit 1\n    fi\n    \n    # 检查端口是否已监听\n    if lsof -t -i:$APP_PORT > /dev/null 2>&1; then\n      sleep 2\n      kill $TAIL_PID 2>/dev/null\n      STARTED=true\n      break\n    fi\n    \n    # 检查进程是否还在运行\n    if ! ps -p $NEW_PID > /dev/null 2>&1; then\n      kill $TAIL_PID 2>/dev/null\n      echo \"\"\n      echo \"----------------------------------------\"\n      echo \"错误: 应用进程已退出\"\n      echo \"请检查日志文件: $LOG_FILE\"\n      exit 1\n    fi\n    \n    sleep 1\n  done\n  \n  if [ \"$STARTED\" = true ]; then\n    echo \"\"\n    echo \"----------------------------------------\"\n    echo \"应用启动成功！\"\n    echo \"========================================\"\n    echo \"部署完成！\"\n    echo \"应用端口: $APP_PORT\"\n    echo \"应用PID: $NEW_PID\"\n    echo \"日志文件: $LOG_FILE\"\n    echo \"========================================\"\n    exit 0\n  fi\n) || exit 1', '/home/deploy/', 8080, 'VUE', 'npm install && npm run build', 'dist', 1, '2025-11-28 16:07:30', '2025-11-28 16:21:01', 1, 'development');
INSERT INTO `t_project` VALUES (4, 'mars-vue', '', 'https://gitee.com/Marsfactory/mars-vue-deploy.git', 'master', 'wqexpore@163.com', 'wq850994281', 1, '#!/bin/bash\n# Vue 项目部署脚本\n\nDEPLOY_DIR=\"{{uploadPath}}\"\nWEB_ROOT=\"/www/wwwroot\"\nPROJECT_NAME=\"{{projectName}}\"\nTARGET_DIR=\"$WEB_ROOT/$PROJECT_NAME\"\nBACKUP_DIR=\"$WEB_ROOT/backup\"\n\necho \"========================================\"\necho \"开始部署Vue项目\"\necho \"========================================\"\n\n# 1. 备份旧版本\necho \"[步骤1] 备份旧版本...\"\nif [ -d \"$TARGET_DIR\" ]; then\n  mkdir -p $BACKUP_DIR\n  BACKUP_NAME=\"${PROJECT_NAME}_$(date +%Y%m%d_%H%M%S)\"\n  mv $TARGET_DIR $BACKUP_DIR/$BACKUP_NAME\n  echo \"已备份为: $BACKUP_NAME\"\n  \n  # 保留最近3个备份\n  ls -t $BACKUP_DIR | grep \"^${PROJECT_NAME}_\" | tail -n +4 | xargs -I {} rm -rf $BACKUP_DIR/{}\nfi\n\n# 2. 部署新版本\necho \"[步骤2] 部署新版本...\"\nmkdir -p $TARGET_DIR\n\n# 检查是否为压缩包\nif [ -f \"$DEPLOY_DIR/dist.zip\" ]; then\n  echo \"检测到 dist.zip 文件\"\n  # 先解压到临时目录\n  cd $DEPLOY_DIR\n  unzip -o -q dist.zip\n  \n  # 检查解压后的结构\n  if [ -d \"$DEPLOY_DIR/dist\" ]; then\n    # 解压后有 dist 目录，复制其内容\n    cp -r $DEPLOY_DIR/dist/* $TARGET_DIR/\n    echo \"已解压 dist.zip 并复制到 $TARGET_DIR\"\n  else\n    # 解压后直接是文件，移动到目标目录\n    mv $DEPLOY_DIR/* $TARGET_DIR/ 2>/dev/null || true\n    echo \"已解压 dist.zip 到 $TARGET_DIR\"\n  fi\nelif [ -f \"$DEPLOY_DIR/dist.tar.gz\" ]; then\n  tar -xzf $DEPLOY_DIR/dist.tar.gz -C $DEPLOY_DIR\n  cp -r $DEPLOY_DIR/dist/* $TARGET_DIR/\n  echo \"已解压 dist.tar.gz 到 $TARGET_DIR\"\nelif [ -d \"$DEPLOY_DIR/dist\" ]; then\n  cp -r $DEPLOY_DIR/dist/* $TARGET_DIR/\n  echo \"已复制 dist 目录到 $TARGET_DIR\"\nelse\n  echo \"错误: 未找到构建产物（dist目录或压缩包）\"\n  exit 1\nfi\n\n# 3. 设置文件权限\necho \"[步骤3] 设置文件权限...\"\nchmod -R 755 $TARGET_DIR\n\necho \"========================================\"\necho \"部署完成！\"\necho \"部署目录: $TARGET_DIR\"\necho \"访问路径: http://your-domain/$PROJECT_NAME\"\necho \"========================================\"', '/home/deploy/', 8080, 'VUE', 'npm install && npm run build', 'dist', 1, '2025-11-28 16:21:51', '2025-11-28 16:53:21', 0, 'development');
INSERT INTO `t_project` VALUES (5, '12', '23', '12', '23', '23', '23', 0, '#!/bin/bash\n# Java 项目部署脚本\n\nAPP_PORT={{appPort}}\nDEPLOY_DIR=\"{{uploadPath}}\"\nLOG_FILE=\"$DEPLOY_DIR/app.log\"\n\necho \"========================================\"\necho \"开始部署Java应用\"\necho \"========================================\"\n\n# 1. 停止旧进程\necho \"[步骤1] 正在停止旧进程...\"\nPID=$(lsof -t -i:$APP_PORT 2>/dev/null)\nif [ ! -z \"$PID\" ]; then\n  kill -15 $PID\n  sleep 3\n  if ps -p $PID > /dev/null 2>&1; then\n    kill -9 $PID\n    echo \"已强制停止进程: $PID\"\n  else\n    echo \"已优雅停止进程: $PID\"\n  fi\nelse\n  echo \"未找到运行中的进程\"\nfi\n\nsleep 2\n\n# 2. 查找新上传的jar（备份操作已在上传前完成）\necho \"[步骤2] 查找jar文件...\"\nJAR_FILE=$(ls -t $DEPLOY_DIR/*.jar 2>/dev/null | grep -v \'\\.bak$\' | head -n 1)\n\nif [ -z \"$JAR_FILE\" ] || [ ! -f \"$JAR_FILE\" ]; then\n  echo \"错误: 未找到可用的jar文件\"\n  exit 1\nfi\n\nJAR_NAME=$(basename \"$JAR_FILE\")\necho \"找到jar文件: $JAR_NAME\"\n\n# 3. 启动新应用\necho \"[步骤3] 正在启动应用...\"\ncd $DEPLOY_DIR\n\n# 清空旧日志\n> $LOG_FILE\n\n# 后台启动应用\nnohup java -jar -Xms512m -Xmx1024m -Dserver.port=$APP_PORT \"$JAR_FILE\" > $LOG_FILE 2>&1 &\nNEW_PID=$!\n\necho \"应用已启动，PID: $NEW_PID\"\necho \"JAR文件: $JAR_NAME\"\necho \"日志文件: $LOG_FILE\"\n\n# 4. 等待应用启动并实时显示日志\necho \"[步骤4] 等待应用启动...\"\necho \"----------------------------------------\"\necho \"应用启动日志：\"\necho \"----------------------------------------\"\n\n# 实时显示日志并检测启动成功\nSTART_TIME=$(date +%s)\nTIMEOUT=60\nSTARTED=false\n\n# 使用 tail -f 实时显示日志，同时检测启动状态\n(\n  tail -f $LOG_FILE &\n  TAIL_PID=$!\n  \n  while true; do\n    CURRENT_TIME=$(date +%s)\n    ELAPSED=$((CURRENT_TIME - START_TIME))\n    \n    # 检查超时\n    if [ $ELAPSED -gt $TIMEOUT ]; then\n      kill $TAIL_PID 2>/dev/null\n      echo \"\"\n      echo \"----------------------------------------\"\n      echo \"警告: 应用启动超时（60秒）\"\n      echo \"请检查日志文件: $LOG_FILE\"\n      exit 1\n    fi\n    \n    # 检查端口是否已监听\n    if lsof -t -i:$APP_PORT > /dev/null 2>&1; then\n      sleep 2\n      kill $TAIL_PID 2>/dev/null\n      STARTED=true\n      break\n    fi\n    \n    # 检查进程是否还在运行\n    if ! ps -p $NEW_PID > /dev/null 2>&1; then\n      kill $TAIL_PID 2>/dev/null\n      echo \"\"\n      echo \"----------------------------------------\"\n      echo \"错误: 应用进程已退出\"\n      echo \"请检查日志文件: $LOG_FILE\"\n      exit 1\n    fi\n    \n    sleep 1\n  done\n  \n  if [ \"$STARTED\" = true ]; then\n    echo \"\"\n    echo \"----------------------------------------\"\n    echo \"应用启动成功！\"\n    echo \"========================================\"\n    echo \"部署完成！\"\n    echo \"JAR文件: $JAR_NAME\"\n    echo \"应用端口: $APP_PORT\"\n    echo \"应用PID: $NEW_PID\"\n    echo \"日志文件: $LOG_FILE\"\n    echo \"========================================\"\n    exit 0\n  fi\n) || exit 1', '/home/deploy/', 8080, 'JAVA', 'mvn clean package -DskipTests', 'target/*.jar', NULL, '2025-12-02 14:16:07', '2025-12-02 14:16:07', 0, 'test');
INSERT INTO `t_project` VALUES (6, '1212', '23', '23', '23', '23', '23', 0, '#!/bin/bash\n# Java 项目部署脚本\n\nAPP_PORT={{appPort}}\nDEPLOY_DIR=\"{{uploadPath}}\"\nLOG_FILE=\"$DEPLOY_DIR/app.log\"\n\necho \"========================================\"\necho \"开始部署Java应用\"\necho \"========================================\"\n\n# 1. 停止旧进程\necho \"[步骤1] 正在停止旧进程...\"\nPID=$(lsof -t -i:$APP_PORT 2>/dev/null)\nif [ ! -z \"$PID\" ]; then\n  kill -15 $PID\n  sleep 3\n  if ps -p $PID > /dev/null 2>&1; then\n    kill -9 $PID\n    echo \"已强制停止进程: $PID\"\n  else\n    echo \"已优雅停止进程: $PID\"\n  fi\nelse\n  echo \"未找到运行中的进程\"\nfi\n\nsleep 2\n\n# 2. 查找新上传的jar（备份操作已在上传前完成）\necho \"[步骤2] 查找jar文件...\"\nJAR_FILE=$(ls -t $DEPLOY_DIR/*.jar 2>/dev/null | grep -v \'\\.bak$\' | head -n 1)\n\nif [ -z \"$JAR_FILE\" ] || [ ! -f \"$JAR_FILE\" ]; then\n  echo \"错误: 未找到可用的jar文件\"\n  exit 1\nfi\n\nJAR_NAME=$(basename \"$JAR_FILE\")\necho \"找到jar文件: $JAR_NAME\"\n\n# 3. 启动新应用\necho \"[步骤3] 正在启动应用...\"\ncd $DEPLOY_DIR\n\n# 清空旧日志\n> $LOG_FILE\n\n# 后台启动应用\nnohup java -jar -Xms512m -Xmx1024m -Dserver.port=$APP_PORT \"$JAR_FILE\" > $LOG_FILE 2>&1 &\nNEW_PID=$!\n\necho \"应用已启动，PID: $NEW_PID\"\necho \"JAR文件: $JAR_NAME\"\necho \"日志文件: $LOG_FILE\"\n\n# 4. 等待应用启动并实时显示日志\necho \"[步骤4] 等待应用启动...\"\necho \"----------------------------------------\"\necho \"应用启动日志：\"\necho \"----------------------------------------\"\n\n# 实时显示日志并检测启动成功\nSTART_TIME=$(date +%s)\nTIMEOUT=60\nSTARTED=false\n\n# 使用 tail -f 实时显示日志，同时检测启动状态\n(\n  tail -f $LOG_FILE &\n  TAIL_PID=$!\n  \n  while true; do\n    CURRENT_TIME=$(date +%s)\n    ELAPSED=$((CURRENT_TIME - START_TIME))\n    \n    # 检查超时\n    if [ $ELAPSED -gt $TIMEOUT ]; then\n      kill $TAIL_PID 2>/dev/null\n      echo \"\"\n      echo \"----------------------------------------\"\n      echo \"警告: 应用启动超时（60秒）\"\n      echo \"请检查日志文件: $LOG_FILE\"\n      exit 1\n    fi\n    \n    # 检查端口是否已监听\n    if lsof -t -i:$APP_PORT > /dev/null 2>&1; then\n      sleep 2\n      kill $TAIL_PID 2>/dev/null\n      STARTED=true\n      break\n    fi\n    \n    # 检查进程是否还在运行\n    if ! ps -p $NEW_PID > /dev/null 2>&1; then\n      kill $TAIL_PID 2>/dev/null\n      echo \"\"\n      echo \"----------------------------------------\"\n      echo \"错误: 应用进程已退出\"\n      echo \"请检查日志文件: $LOG_FILE\"\n      exit 1\n    fi\n    \n    sleep 1\n  done\n  \n  if [ \"$STARTED\" = true ]; then\n    echo \"\"\n    echo \"----------------------------------------\"\n    echo \"应用启动成功！\"\n    echo \"========================================\"\n    echo \"部署完成！\"\n    echo \"JAR文件: $JAR_NAME\"\n    echo \"应用端口: $APP_PORT\"\n    echo \"应用PID: $NEW_PID\"\n    echo \"日志文件: $LOG_FILE\"\n    echo \"========================================\"\n    exit 0\n  fi\n) || exit 1', '/home/deploy/', 8080, 'JAVA', 'mvn clean package -DskipTests', 'target/*.jar', NULL, '2025-12-02 14:16:47', '2025-12-02 14:20:32', 1, 'production');

-- ----------------------------
-- Table structure for t_project_member
-- ----------------------------
DROP TABLE IF EXISTS `t_project_member`;
CREATE TABLE `t_project_member`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '项目ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'MEMBER' COMMENT '角色类型：OWNER-拥有者，DEVELOPER-开发者，MEMBER-成员',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_project_user`(`project_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `t_project_member_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `t_project` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `t_project_member_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `t_user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '项目成员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_project_member
-- ----------------------------
INSERT INTO `t_project_member` VALUES (2, 2, 1, 'OWNER', '2025-11-28 16:01:11');
INSERT INTO `t_project_member` VALUES (3, 3, 1, 'OWNER', '2025-11-28 16:07:30');
INSERT INTO `t_project_member` VALUES (4, 4, 1, 'OWNER', '2025-11-28 16:21:51');
INSERT INTO `t_project_member` VALUES (5, 1, 2, 'DEVELOPER', '2025-12-02 12:14:08');
INSERT INTO `t_project_member` VALUES (6, 5, 1, 'OWNER', '2025-12-02 14:16:07');
INSERT INTO `t_project_member` VALUES (7, 6, 1, 'OWNER', '2025-12-02 14:16:47');

-- ----------------------------
-- Table structure for t_project_server
-- ----------------------------
DROP TABLE IF EXISTS `t_project_server`;
CREATE TABLE `t_project_server`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '项目ID',
  `server_id` bigint NOT NULL COMMENT '服务器ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_project_server`(`project_id` ASC, `server_id` ASC) USING BTREE,
  INDEX `server_id`(`server_id` ASC) USING BTREE,
  CONSTRAINT `t_project_server_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `t_project` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `t_project_server_ibfk_2` FOREIGN KEY (`server_id`) REFERENCES `t_server` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '项目服务器关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_project_server
-- ----------------------------
INSERT INTO `t_project_server` VALUES (2, 2, 1, '2025-11-28 18:21:21');
INSERT INTO `t_project_server` VALUES (3, 3, 1, '2025-11-28 18:21:21');
INSERT INTO `t_project_server` VALUES (12, 4, 2, '2025-12-02 12:12:39');
INSERT INTO `t_project_server` VALUES (14, 5, 2, '2025-12-02 14:16:07');
INSERT INTO `t_project_server` VALUES (15, 6, 2, '2025-12-02 14:16:47');
INSERT INTO `t_project_server` VALUES (17, 1, 2, '2025-12-02 14:21:22');

-- ----------------------------
-- Table structure for t_role
-- ----------------------------
DROP TABLE IF EXISTS `t_role`;
CREATE TABLE `t_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色编码',
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '角色描述',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NULL DEFAULT 0 COMMENT '删除标记',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE,
  UNIQUE INDEX `code`(`code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_role
-- ----------------------------
INSERT INTO `t_role` VALUES (1, '系统管理员', 'ADMIN', '拥有系统所有权限', '2025-11-28 14:42:58', '2025-11-28 14:42:58', 0);
INSERT INTO `t_role` VALUES (2, '项目管理员', 'PROJECT_ADMIN', '管理所有项目', '2025-11-28 14:42:58', '2025-11-28 14:42:58', 0);
INSERT INTO `t_role` VALUES (3, '开发者', 'DEVELOPER', '可以查看和触发构建', '2025-11-28 14:42:58', '2025-11-28 14:42:58', 0);
INSERT INTO `t_role` VALUES (4, '普通用户', 'USER', '只能查看分配给自己的项目', '2025-11-28 14:42:58', '2025-11-28 14:42:58', 0);

-- ----------------------------
-- Table structure for t_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `t_role_menu`;
CREATE TABLE `t_role_menu`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_role_menu`(`role_id` ASC, `menu_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 76 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_role_menu
-- ----------------------------
INSERT INTO `t_role_menu` VALUES (16, 2, 1, '2025-11-28 15:11:28');
INSERT INTO `t_role_menu` VALUES (17, 2, 2, '2025-11-28 15:11:28');
INSERT INTO `t_role_menu` VALUES (18, 2, 3, '2025-11-28 15:11:28');
INSERT INTO `t_role_menu` VALUES (19, 2, 4, '2025-11-28 15:11:28');
INSERT INTO `t_role_menu` VALUES (26, 4, 1, '2025-11-28 15:11:28');
INSERT INTO `t_role_menu` VALUES (27, 4, 2, '2025-11-28 15:11:28');
INSERT INTO `t_role_menu` VALUES (47, 1, 1, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (48, 1, 2, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (49, 1, 3, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (50, 1, 4, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (51, 1, 5, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (52, 1, 6, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (53, 1, 7, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (54, 1, 8, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (55, 1, 9, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (56, 1, 10, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (57, 1, 11, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (58, 1, 13, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (59, 1, 12, '2025-12-01 18:32:02');
INSERT INTO `t_role_menu` VALUES (67, 3, 1, '2025-12-01 19:36:04');
INSERT INTO `t_role_menu` VALUES (68, 3, 2, '2025-12-01 19:36:04');
INSERT INTO `t_role_menu` VALUES (69, 3, 3, '2025-12-01 19:36:04');
INSERT INTO `t_role_menu` VALUES (70, 3, 4, '2025-12-01 19:36:04');
INSERT INTO `t_role_menu` VALUES (71, 3, 9, '2025-12-01 19:36:04');
INSERT INTO `t_role_menu` VALUES (72, 3, 10, '2025-12-01 19:36:04');
INSERT INTO `t_role_menu` VALUES (73, 3, 11, '2025-12-01 19:36:04');
INSERT INTO `t_role_menu` VALUES (74, 3, 13, '2025-12-01 19:36:04');
INSERT INTO `t_role_menu` VALUES (75, 3, 12, '2025-12-01 19:36:04');

-- ----------------------------
-- Table structure for t_server
-- ----------------------------
DROP TABLE IF EXISTS `t_server`;
CREATE TABLE `t_server`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '服务器名称',
  `host` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '服务器地址',
  `port` int NULL DEFAULT 22 COMMENT '端口',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `auth_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'PASSWORD' COMMENT '认证类型：PASSWORD/SSH_KEY',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '密码',
  `private_key` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT 'SSH私钥',
  `upload_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '/opt/deploy' COMMENT '上传目录',
  `start_cmd` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '启动命令',
  `stop_cmd` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '停止命令',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'OFFLINE' COMMENT '状态：ONLINE/OFFLINE',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NULL DEFAULT 0 COMMENT '删除标记',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_server
-- ----------------------------
INSERT INTO `t_server` VALUES (1, '测试服务器', '101.201.55.110', 22, 'root', 'PASSWORD', '123456', '', '/opt/deploy', '', '', 'ONLINE', '2025-11-28 11:31:23', '2025-12-01 16:58:33', 1);
INSERT INTO `t_server` VALUES (2, '101.201.55.110', '101.201.55.110', 22, 'root', 'PASSWORD', '123456', '', '/opt/deploy', NULL, NULL, 'ONLINE', '2025-12-01 16:59:03', '2025-12-01 16:59:03', 0);
INSERT INTO `t_server` VALUES (3, '121', '23', 22, 'root', 'PASSWORD', '112', '', '/opt/deploy', NULL, NULL, 'OFFLINE', '2025-12-01 17:03:25', '2025-12-01 17:06:14', 1);
INSERT INTO `t_server` VALUES (4, '12', '23', 22, 'root', 'PASSWORD', '1212', '', '/opt/deploy', NULL, NULL, 'OFFLINE', '2025-12-01 18:57:12', '2025-12-01 19:19:17', 1);

-- ----------------------------
-- Table structure for t_system_log
-- ----------------------------
DROP TABLE IF EXISTS `t_system_log`;
CREATE TABLE `t_system_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户名',
  `operation` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '方法',
  `params` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '参数',
  `ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'IP地址',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_system_log
-- ----------------------------

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '昵称',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '电话',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NULL DEFAULT 0 COMMENT '删除标记',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_user
-- ----------------------------
INSERT INTO `t_user` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '管理员', 'wqexpore@163.com', NULL, 1, '2025-11-28 11:24:05', '2025-11-28 11:24:05', 0);
INSERT INTO `t_user` VALUES (2, 'mars', 'e10adc3949ba59abbe56e057f20f883e', 'mars', '111@qq.com', '18888888888', 1, '2025-11-28 14:58:34', '2025-11-28 15:19:38', 0);

-- ----------------------------
-- Table structure for t_user_role
-- ----------------------------
DROP TABLE IF EXISTS `t_user_role`;
CREATE TABLE `t_user_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_role`(`user_id` ASC, `role_id` ASC) USING BTREE,
  INDEX `role_id`(`role_id` ASC) USING BTREE,
  CONSTRAINT `t_user_role_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `t_user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `t_user_role_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `t_role` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_user_role
-- ----------------------------
INSERT INTO `t_user_role` VALUES (1, 1, 1, '2025-11-28 14:42:58');
INSERT INTO `t_user_role` VALUES (3, 2, 3, '2025-11-28 15:19:13');

SET FOREIGN_KEY_CHECKS = 1;

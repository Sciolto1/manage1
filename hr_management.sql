/*
 Navicat Premium Data Transfer

 Source Server         : manage
 Source Server Type    : MySQL
 Source Server Version : 80044 (8.0.44)
 Source Host           : localhost:3306
 Source Schema         : hr_management

 Target Server Type    : MySQL
 Target Server Version : 80044 (8.0.44)
 File Encoding         : 65001

 Date: 22/06/2026 10:07:22
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for assessment
-- ----------------------------
DROP TABLE IF EXISTS `assessment`;
CREATE TABLE `assessment`  (
  `assess_id` int NOT NULL AUTO_INCREMENT COMMENT '考核记录ID',
  `emp_id` int NOT NULL COMMENT '职工ID',
  `assess_date` date NOT NULL COMMENT '考核日期',
  `attendance_score` decimal(5, 1) NULL DEFAULT NULL COMMENT '出勤得分',
  `quality_score` decimal(5, 1) NULL DEFAULT NULL COMMENT '工作质量得分',
  `attitude_score` decimal(5, 1) NULL DEFAULT NULL COMMENT '工作态度得分',
  `total_score` decimal(5, 1) NOT NULL DEFAULT 0.0 COMMENT '考核总分',
  `assess_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '考核类型',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`assess_id`) USING BTREE,
  INDEX `idx_emp_id`(`emp_id` ASC) USING BTREE,
  INDEX `idx_assess_date`(`assess_date` ASC) USING BTREE,
  CONSTRAINT `fk_assessment_emp` FOREIGN KEY (`emp_id`) REFERENCES `employee` (`emp_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '职工考核表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of assessment
-- ----------------------------

-- ----------------------------
-- Table structure for attendance
-- ----------------------------
DROP TABLE IF EXISTS `attendance`;
CREATE TABLE `attendance`  (
  `attendance_id` int NOT NULL AUTO_INCREMENT COMMENT '考勤ID',
  `emp_id` int NOT NULL COMMENT '职工ID',
  `attendance_date` date NOT NULL COMMENT '考勤日期',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '考勤状态:1-正常,2-迟到,3-早退,4-缺勤,5-病假,6-产假',
  `work_hours` decimal(5, 1) NULL DEFAULT NULL COMMENT '工作时长',
  `overtime_hours` decimal(5, 1) NULL DEFAULT NULL COMMENT '加班时长',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`attendance_id`) USING BTREE,
  INDEX `idx_emp_id`(`emp_id` ASC) USING BTREE,
  INDEX `idx_attendance_date`(`attendance_date` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  CONSTRAINT `fk_attendance_emp` FOREIGN KEY (`emp_id`) REFERENCES `employee` (`emp_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '考勤表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of attendance
-- ----------------------------

-- ----------------------------
-- Table structure for department
-- ----------------------------
DROP TABLE IF EXISTS `department`;
CREATE TABLE `department`  (
  `dept_id` int NOT NULL AUTO_INCREMENT COMMENT '部门编码',
  `dept_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '部门名称',
  `parent_id` int NULL DEFAULT NULL COMMENT '上级部门ID',
  `dept_remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '部门备注',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE,
  INDEX `idx_dept_name`(`dept_name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '部门信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of department
-- ----------------------------

-- ----------------------------
-- Table structure for employee
-- ----------------------------
DROP TABLE IF EXISTS `employee`;
CREATE TABLE `employee`  (
  `emp_id` int NOT NULL AUTO_INCREMENT COMMENT '职工编号',
  `emp_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '职工工号',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '姓名',
  `age` int NULL DEFAULT NULL COMMENT '年龄',
  `gender` tinyint(1) NOT NULL DEFAULT 1 COMMENT '性别:1-男,0-女',
  `birth_date` date NULL DEFAULT NULL COMMENT '出生日期',
  `nation` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '民族',
  `political_status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '政治面貌',
  `marital_status` tinyint(1) NOT NULL DEFAULT 0 COMMENT '婚否:1-已婚,0-未婚',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '职称',
  `major` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '专业',
  `education` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '学历',
  `school` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '毕业学校',
  `graduation_date` date NULL DEFAULT NULL COMMENT '毕业时间',
  `base_salary` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '基本工资',
  `id_card` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '身份证号',
  `dept_id` int NULL DEFAULT NULL COMMENT '部门ID',
  `position` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '岗位',
  `team` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '班组',
  `entry_date` date NULL DEFAULT NULL COMMENT '入厂时间',
  `work_date` date NULL DEFAULT NULL COMMENT '参加工作时间',
  `emp_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '工人' COMMENT '类别:工人/干部/临时工',
  `contract_start` date NULL DEFAULT NULL COMMENT '合同开始时间',
  `contract_end` date NULL DEFAULT NULL COMMENT '合同结束时间',
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '家庭住址',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '联系方式',
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '照片路径',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态:1-在职,0-离退,-1-除名',
  `other_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '其他信息',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`emp_id`) USING BTREE,
  UNIQUE INDEX `uk_emp_no`(`emp_no` ASC) USING BTREE,
  UNIQUE INDEX `uk_id_card`(`id_card` ASC) USING BTREE,
  INDEX `idx_dept_id`(`dept_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_name`(`name` ASC) USING BTREE,
  CONSTRAINT `fk_employee_dept` FOREIGN KEY (`dept_id`) REFERENCES `department` (`dept_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '人员档案表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of employee
-- ----------------------------

-- ----------------------------
-- Table structure for employee_transfer
-- ----------------------------
DROP TABLE IF EXISTS `employee_transfer`;
CREATE TABLE `employee_transfer`  (
  `transfer_id` int NOT NULL AUTO_INCREMENT COMMENT '调动记录ID',
  `emp_id` int NOT NULL COMMENT '职工ID',
  `transfer_type` tinyint(1) NOT NULL COMMENT '调动类型:1-公司内调,2-公司外调,3-离职,4-除名',
  `from_dept_id` int NULL DEFAULT NULL COMMENT '原部门ID',
  `to_dept_id` int NULL DEFAULT NULL COMMENT '新部门ID',
  `from_position` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '原岗位',
  `to_position` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '新岗位',
  `transfer_date` date NOT NULL COMMENT '调动日期',
  `reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '调动原因',
  `operator` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '操作人',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`transfer_id`) USING BTREE,
  INDEX `idx_emp_id`(`emp_id` ASC) USING BTREE,
  INDEX `idx_transfer_date`(`transfer_date` ASC) USING BTREE,
  INDEX `fk_transfer_from_dept`(`from_dept_id` ASC) USING BTREE,
  INDEX `fk_transfer_to_dept`(`to_dept_id` ASC) USING BTREE,
  CONSTRAINT `fk_transfer_emp` FOREIGN KEY (`emp_id`) REFERENCES `employee` (`emp_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_transfer_from_dept` FOREIGN KEY (`from_dept_id`) REFERENCES `department` (`dept_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_transfer_to_dept` FOREIGN KEY (`to_dept_id`) REFERENCES `department` (`dept_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '人员调动表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of employee_transfer
-- ----------------------------

-- ----------------------------
-- Table structure for fund_account
-- ----------------------------
DROP TABLE IF EXISTS `fund_account`;
CREATE TABLE `fund_account`  (
  `fund_id` int NOT NULL AUTO_INCREMENT COMMENT '公积金账户ID',
  `emp_id` int NOT NULL COMMENT '职工ID',
  `fund_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公积金账号',
  `personal_pay` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '个人缴额',
  `company_pay` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '单位缴额',
  `original_balance` decimal(12, 2) NOT NULL DEFAULT 0.00 COMMENT '原始余额',
  `current_balance` decimal(12, 2) NOT NULL DEFAULT 0.00 COMMENT '当前余额',
  `is_closed` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否封户:1-是',
  `open_date` date NULL DEFAULT NULL COMMENT '开户日期',
  `close_date` date NULL DEFAULT NULL COMMENT '封户日期',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`fund_id`) USING BTREE,
  UNIQUE INDEX `uk_emp_id`(`emp_id` ASC) USING BTREE,
  UNIQUE INDEX `uk_fund_no`(`fund_no` ASC) USING BTREE,
  INDEX `idx_is_closed`(`is_closed` ASC) USING BTREE,
  CONSTRAINT `fk_fund_emp` FOREIGN KEY (`emp_id`) REFERENCES `employee` (`emp_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '公积金账户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of fund_account
-- ----------------------------

-- ----------------------------
-- Table structure for fund_transaction
-- ----------------------------
DROP TABLE IF EXISTS `fund_transaction`;
CREATE TABLE `fund_transaction`  (
  `trans_id` int NOT NULL AUTO_INCREMENT COMMENT '账务记录ID',
  `fund_id` int NOT NULL COMMENT '公积金账户ID',
  `trans_date` date NOT NULL COMMENT '日期',
  `debit_amount` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '借方金额',
  `credit_amount` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '贷方金额',
  `balance` decimal(12, 2) NOT NULL DEFAULT 0.00 COMMENT '余额',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`trans_id`) USING BTREE,
  INDEX `idx_fund_id`(`fund_id` ASC) USING BTREE,
  INDEX `idx_trans_date`(`trans_date` ASC) USING BTREE,
  CONSTRAINT `fk_trans_fund` FOREIGN KEY (`fund_id`) REFERENCES `fund_account` (`fund_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '公积金账务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of fund_transaction
-- ----------------------------

-- ----------------------------
-- Table structure for insurance
-- ----------------------------
DROP TABLE IF EXISTS `insurance`;
CREATE TABLE `insurance`  (
  `insurance_id` int NOT NULL AUTO_INCREMENT COMMENT '保险ID',
  `emp_id` int NOT NULL COMMENT '职工ID',
  `insurance_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '保险类型',
  `insurance_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '保险编号',
  `personal_rate` decimal(5, 2) NOT NULL DEFAULT 0.00 COMMENT '个人缴费比例',
  `company_rate` decimal(5, 2) NOT NULL DEFAULT 0.00 COMMENT '单位缴费比例',
  `personal_amount` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '个人缴费金额',
  `company_amount` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '单位缴费金额',
  `start_date` date NULL DEFAULT NULL COMMENT '参保开始日期',
  `end_date` date NULL DEFAULT NULL COMMENT '参保结束日期',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态:1-正常参保,0-停保',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`insurance_id`) USING BTREE,
  UNIQUE INDEX `uk_emp_id`(`emp_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  CONSTRAINT `fk_insurance_emp` FOREIGN KEY (`emp_id`) REFERENCES `employee` (`emp_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '劳动保险表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of insurance
-- ----------------------------

-- ----------------------------
-- Table structure for permission
-- ----------------------------
DROP TABLE IF EXISTS `permission`;
CREATE TABLE `permission`  (
  `perm_id` int NOT NULL AUTO_INCREMENT COMMENT '权限ID',
  `perm_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '权限名称',
  `perm_code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '权限编码',
  `module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '所属模块',
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '权限描述',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`perm_id`) USING BTREE,
  UNIQUE INDEX `uk_perm_code`(`perm_code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of permission
-- ----------------------------
INSERT INTO `permission` VALUES (1, '部门管理', 'dept_manage', '部门管理', '部门信息的增删改查', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (2, '人员管理', 'emp_manage', '人员管理', '人员档案的增删改查', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (3, '工资管理', 'salary_manage', '工资管理', '工资数据的录入和计算', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (4, '工资分析', 'salary_analysis', '工资管理', '工资统计分析', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (5, '调动管理', 'transfer_manage', '调动管理', '人员调动申请和审批', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (6, '公积金管理', 'fund_manage', '公积金管理', '公积金账户管理', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (7, '公积金账务', 'fund_trans', '公积金管理', '公积金账务处理', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (8, '培训管理', 'training_manage', '培训管理', '培训计划和记录管理', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (9, '考核管理', 'assessment_manage', '考核管理', '职工考核管理', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (10, '考勤管理', 'attendance_manage', '考勤管理', '考勤记录管理', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (11, '保险管理', 'insurance_manage', '保险管理', '劳动保险管理', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (12, '用户管理', 'user_manage', '系统管理', '用户信息管理', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `permission` VALUES (13, '角色管理', 'role_manage', '系统管理', '角色权限管理', '2026-06-22 10:06:43', '2026-06-22 10:06:43');

-- ----------------------------
-- Table structure for role
-- ----------------------------
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role`  (
  `role_id` int NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色名称',
  `role_code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色编码',
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色描述',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`role_id`) USING BTREE,
  UNIQUE INDEX `uk_role_name`(`role_name` ASC) USING BTREE,
  UNIQUE INDEX `uk_role_code`(`role_code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of role
-- ----------------------------
INSERT INTO `role` VALUES (1, '超级管理员', 'admin', '系统最高权限管理员', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `role` VALUES (2, '劳资管理员', 'labor', '负责工资核算和人员调动', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `role` VALUES (3, '公积金管理员', 'fund', '负责公积金管理', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `role` VALUES (4, '部门管理员', 'dept', '负责部门人员管理', '2026-06-22 10:06:43', '2026-06-22 10:06:43');
INSERT INTO `role` VALUES (5, '普通员工', 'employee', '普通员工查询权限', '2026-06-22 10:06:43', '2026-06-22 10:06:43');

-- ----------------------------
-- Table structure for role_permission
-- ----------------------------
DROP TABLE IF EXISTS `role_permission`;
CREATE TABLE `role_permission`  (
  `role_perm_id` int NOT NULL AUTO_INCREMENT COMMENT '关联ID',
  `role_id` int NOT NULL COMMENT '角色ID',
  `perm_id` int NOT NULL COMMENT '权限ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`role_perm_id`) USING BTREE,
  UNIQUE INDEX `uk_role_perm`(`role_id` ASC, `perm_id` ASC) USING BTREE,
  INDEX `idx_role_id`(`role_id` ASC) USING BTREE,
  INDEX `idx_perm_id`(`perm_id` ASC) USING BTREE,
  CONSTRAINT `fk_role_perm_perm` FOREIGN KEY (`perm_id`) REFERENCES `permission` (`perm_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_role_perm_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`role_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '角色权限关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of role_permission
-- ----------------------------
INSERT INTO `role_permission` VALUES (1, 1, 1, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (2, 1, 2, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (3, 1, 3, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (4, 1, 4, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (5, 1, 5, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (6, 1, 6, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (7, 1, 7, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (8, 1, 8, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (9, 1, 9, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (10, 1, 10, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (11, 1, 11, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (12, 1, 12, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (13, 1, 13, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (14, 2, 2, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (15, 2, 3, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (16, 2, 4, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (17, 2, 5, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (18, 2, 9, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (19, 2, 10, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (20, 3, 6, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (21, 3, 7, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (22, 4, 2, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (23, 4, 8, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (24, 4, 9, '2026-06-22 10:06:43');
INSERT INTO `role_permission` VALUES (25, 4, 10, '2026-06-22 10:06:43');

-- ----------------------------
-- Table structure for salary
-- ----------------------------
DROP TABLE IF EXISTS `salary`;
CREATE TABLE `salary`  (
  `salary_id` int NOT NULL AUTO_INCREMENT COMMENT '工资记录ID',
  `emp_id` int NOT NULL COMMENT '职工ID',
  `salary_month` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '工资月份:YYYY-MM',
  `salary_card_no` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '工资卡号',
  `position_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '岗位类型',
  `staff_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '人员类别',
  `original_base_salary` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '原基本工资',
  `base_salary` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '基础工资',
  `work_years` int NOT NULL DEFAULT 0 COMMENT '工龄',
  `seniority_allowance` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '工龄津贴',
  `food_subsidy` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '副食补贴',
  `work_hour_rate` decimal(5, 2) NOT NULL DEFAULT 100.00 COMMENT '工时完成率',
  `quality_factor` decimal(5, 2) NOT NULL DEFAULT 1.00 COMMENT '质量否决权系数',
  `attendance_days` decimal(5, 1) NOT NULL DEFAULT 21.0 COMMENT '出勤天数',
  `should_base_salary` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '应发基本工资',
  `work_subsidy` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '工回补贴',
  `house_subsidy` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '房补',
  `health_allowance` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '保健费',
  `night_meal` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '夜餐费',
  `overtime_pay` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '加班费',
  `sick_leave_deduct` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '病产假扣款',
  `flexible_subsidy` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '弹补',
  `flexible_deduct` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '弹扣',
  `team_leader_allowance` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '班组长补助',
  `gross_salary` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '应发工资',
  `insurance_pay` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '保险金',
  `fund_pay` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '公积金(个人)',
  `tax` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '所得税',
  `other_deduct` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '其他扣款',
  `house_fee` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '房费',
  `water_fee` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '水费',
  `net_salary` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '实发额',
  `is_archived` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已归档:1-是',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`salary_id`) USING BTREE,
  INDEX `idx_emp_id`(`emp_id` ASC) USING BTREE,
  INDEX `idx_salary_month`(`salary_month` ASC) USING BTREE,
  CONSTRAINT `fk_salary_emp` FOREIGN KEY (`emp_id`) REFERENCES `employee` (`emp_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '工资明细表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of salary
-- ----------------------------

-- ----------------------------
-- Table structure for salary_item
-- ----------------------------
DROP TABLE IF EXISTS `salary_item`;
CREATE TABLE `salary_item`  (
  `item_id` int NOT NULL AUTO_INCREMENT COMMENT '项目ID',
  `item_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '项目名称',
  `item_code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '项目编码',
  `item_type` tinyint(1) NOT NULL DEFAULT 1 COMMENT '项目类型:1-收入项,2-扣款项',
  `is_custom` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否可自定义:1-是,0-否',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序顺序',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`item_id`) USING BTREE,
  UNIQUE INDEX `uk_item_name`(`item_name` ASC) USING BTREE,
  UNIQUE INDEX `uk_item_code`(`item_code` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '工资项目配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of salary_item
-- ----------------------------

-- ----------------------------
-- Table structure for training_plan
-- ----------------------------
DROP TABLE IF EXISTS `training_plan`;
CREATE TABLE `training_plan`  (
  `plan_id` int NOT NULL AUTO_INCREMENT COMMENT '培训计划ID',
  `plan_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '计划名称',
  `plan_date` date NOT NULL COMMENT '培训时间',
  `location` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '培训地点',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '培训内容',
  `participant_count` int NULL DEFAULT NULL COMMENT '参加人数',
  `requirements` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '培训要求',
  `status` tinyint(1) NOT NULL DEFAULT 0 COMMENT '状态:0-计划中,1-已执行,2-已完成',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`plan_id`) USING BTREE,
  INDEX `idx_plan_date`(`plan_date` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '培训计划表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of training_plan
-- ----------------------------

-- ----------------------------
-- Table structure for training_record
-- ----------------------------
DROP TABLE IF EXISTS `training_record`;
CREATE TABLE `training_record`  (
  `record_id` int NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `plan_id` int NOT NULL COMMENT '培训计划ID',
  `emp_id` int NOT NULL COMMENT '职工ID',
  `actual_date` date NULL DEFAULT NULL COMMENT '实际培训时间',
  `teacher` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '培训老师',
  `score` decimal(5, 1) NULL DEFAULT NULL COMMENT '学习成绩',
  `evaluation` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '学习评价',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`record_id`) USING BTREE,
  INDEX `idx_plan_id`(`plan_id` ASC) USING BTREE,
  INDEX `idx_emp_id`(`emp_id` ASC) USING BTREE,
  CONSTRAINT `fk_record_emp` FOREIGN KEY (`emp_id`) REFERENCES `employee` (`emp_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_record_plan` FOREIGN KEY (`plan_id`) REFERENCES `training_plan` (`plan_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '培训执行记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of training_record
-- ----------------------------

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `user_id` int NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '真实姓名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `role_id` int NOT NULL COMMENT '角色ID',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态:1-启用,0-禁用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE,
  INDEX `idx_role_id`(`role_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '管理员', NULL, NULL, 1, 1, '2026-06-22 10:06:43', '2026-06-22 10:06:43');

SET FOREIGN_KEY_CHECKS = 1;

-- =====================================================================
--  班级学生成绩管理系统 —— 演示数据
--  说明：本脚本只在 t_student 表为空（全新数据库）时自动执行一次。
--       学生/课程的 id 由自增主键顺序生成，因此请勿单独重排下面的插入顺序。
--       学生信息全部为虚构数据（虚拟学号/姓名/班级），不对应任何真实人员。
-- =====================================================================

DELETE FROM t_score_audit;
DELETE FROM t_score;
DELETE FROM t_user;
DELETE FROM t_student;
DELETE FROM t_course;

-- 1. 学生（软件2301班 / 软件2302班，共 16 人，均为虚构数据）
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024001', '赵云帆', '男', '软件2301班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024002', '钱雨桐', '女', '软件2301班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024003', '孙嘉禾', '男', '软件2301班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024004', '李思齐', '女', '软件2301班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024005', '周予安', '男', '软件2301班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024006', '吴清越', '女', '软件2301班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024007', '郑星辰', '男', '软件2301班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024008', '王沐橙', '女', '软件2301班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024009', '冯子墨', '男', '软件2302班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024010', '陈亦舒', '女', '软件2302班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024011', '褚长歌', '男', '软件2302班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024012', '卫云舒', '女', '软件2302班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024013', '蒋一诺', '女', '软件2302班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024014', '沈望舒', '男', '软件2302班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024015', '韩知夏', '女', '软件2302班');
INSERT INTO t_student (sno, sname, gender, class_name) VALUES ('2024016', '杨景行', '男', '软件2302班');

-- 2. 课程（5 门）
INSERT INTO t_course (cname, credit) VALUES ('Java Web开发', 3.5);
INSERT INTO t_course (cname, credit) VALUES ('数据库系统概论', 4.0);
INSERT INTO t_course (cname, credit) VALUES ('软件测试技术', 2.5);
INSERT INTO t_course (cname, credit) VALUES ('Web前端设计', 3.0);
INSERT INTO t_course (cname, credit) VALUES ('操作系统原理', 3.5);

-- 3. 登录账号（密码统一为 SHA-256 摘要：教师 teacher123 / 学生 123456）
INSERT INTO t_user (username, password, role, student_id, display_name) VALUES
('admin', 'cde383eee8ee7a4400adf7a15f716f179a2eb97646b37e089eb8d6d04e663416', 'TEACHER', NULL, '周明远');
INSERT INTO t_user (username, password, role, student_id, display_name)
SELECT sno, '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'STUDENT', id, sname FROM t_student;

-- 4. 成绩（共 75 条，少量记录故意留空用于演示）
INSERT INTO t_score (student_id, course_id, score) VALUES
(1, 1, 77),
(1, 2, 95),
(1, 3, 60),
(1, 4, 78),
(1, 5, 96.5),
(2, 2, 55),
(2, 3, 74),
(2, 4, 93.5),
(2, 5, 59),
(3, 1, 48),
(3, 2, 68),
(3, 3, 88.5),
(3, 4, 55),
(3, 5, 75),
(4, 1, 60),
(4, 3, 49),
(4, 4, 70),
(4, 5, 91),
(5, 1, 72.5),
(5, 2, 94),
(5, 3, 63),
(5, 4, 85),
(5, 5, 54),
(6, 1, 84),
(6, 2, 54),
(6, 4, 100),
(6, 5, 70),
(7, 1, 96),
(7, 2, 67),
(7, 3, 91),
(7, 4, 62),
(7, 5, 86.5),
(8, 1, 55),
(8, 2, 80),
(8, 3, 52),
(8, 5, 49),
(9, 1, 67),
(9, 2, 93),
(9, 3, 66.5),
(9, 4, 92),
(9, 5, 65),
(10, 1, 79),
(10, 2, 53.5),
(10, 3, 80),
(10, 4, 54),
(10, 5, 81),
(11, 1, 91.5),
(11, 2, 66),
(11, 3, 94),
(11, 4, 69),
(11, 5, 97),
(12, 1, 50),
(12, 2, 79),
(12, 3, 55),
(12, 4, 84),
(12, 5, 60),
(13, 1, 62),
(13, 2, 92),
(13, 3, 69),
(13, 4, 99),
(13, 5, 76.5),
(14, 1, 74),
(14, 2, 52),
(14, 3, 83),
(14, 4, 61.5),
(14, 5, 92),
(15, 1, 86),
(15, 2, 65),
(15, 3, 97.5),
(15, 4, 76),
(15, 5, 55),
(16, 1, 98),
(16, 2, 78.5),
(16, 3, 58),
(16, 4, 91);

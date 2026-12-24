# 班级学生成绩管理（教师录入、学生查询、平均分、及格率）

> 《Java EE及高级开发课程设计》课程设计项目 —— Java EE 8 / `javax.servlet` / Tomcat 9 / JDK 8 / Maven / MySQL 8

## 0. 题目信息

| 项目 | 内容 |
| --- | --- |
| 题目名称 | 班级学生成绩管理（教师录入、学生查询、平均分、及格率） |
| 题目类别 | 教务与校园服务 |
| 学生 | 韦黄宇　学号 24110741003　班级 24 软件工程 1 班 |

## 1. 技术栈

| 层次 | 选型 | 说明 |
| --- | --- | --- |
| 语言 / 运行时 | **Java 8** | `pom.xml` 中 `source/target` 固定 1.8 |
| Web 规范 | **JavaEE 8（`javax.servlet.*`）** | Servlet 4.0 / JSP 2.3 / JSTL 1.2 |
| Web 容器 | **Tomcat 9（9.0.x）** | ❌ 不使用 Tomcat 10+，❌ 不出现 `jakarta.*` |
| 构建 | **Maven 3.8+** | `war` 打包，产物 `target/grade-manager.war` |
| 持久层 | **JDBC + DAO 分层** | `PreparedStatement` 防注入、try-with-resources 关资源 |
| 数据库 | **MySQL 8** | 库名 `grade_db`，字符集 `utf8mb4` |
| 视图 | JSP + JSTL/EL | 全部置于 `/WEB-INF/views`，禁止在 JSP 中写 Java 脚本 |
| 前端 | 原生 HTML + 手写 CSS | 无框架、无 CDN 依赖 |

## 2. 运行步骤（快速开始）

```bash
# 1) 建库（字符集必须是 utf8mb4）
mysql -uroot -p -e "CREATE DATABASE IF NOT EXISTS grade_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"

# 2) 初始化表与数据（二选一：手工执行脚本，或让应用启动时自动初始化）
mysql -uroot -p grade_db < db/schema.sql
mysql -uroot -p grade_db < db/data.sql

# 3) 配置数据库连接（密码不进仓库，见第 3 节）
set GRADE_DB_USER=root
set GRADE_DB_PASSWORD=你的密码

# 4) 打包
mvn clean package -DskipTests
#   产物：target/grade-manager.war

# 5) 部署到 Tomcat 9（两种常用方式，详见 DEPLOY.md）
#   方式 A：把 WAR 复制到 webapps 后执行 bin/startup.bat
#   方式 B：IDEA 配置 Tomcat Server → Local，Deployment 选 grade-manager:war exploded，Application context 填 /grade-manager
```

浏览器访问 <http://localhost:8080/grade-manager/>，演示账号：

| 角色 | 账号 | 密码 | 说明 |
| --- | --- | --- | --- |
| 教师 | `admin` | `teacher123` | 管理学生、课程、成绩，查看统计与变更记录 |
| 学生 | `2024001` … `2024016` | `123456` | 只能查看本人成绩 |

部署前可先运行环境自检：`tools\check-env.bat`（检查 JDK、Tomcat 是否提供 `javax.servlet`、3306 端口等）。

## 3. 数据库初始化说明

- **脚本位置**：`db/schema.sql`（5 张表：`t_user`、`t_student`、`t_course`、`t_score`、`t_score_audit`）与 `db/data.sql`（16 名学生、5 门课程、75 条成绩）；`src/main/resources/db/` 下是同名脚本的 classpath 副本，供自动初始化使用。
- **自动初始化**：`db.properties` 中 `db.autoInit=true` 时，启动时若检测到 `t_student` 表不存在，会自动执行这两个脚本（幂等：`CREATE TABLE IF NOT EXISTS`）。
- **配置外置**：`db.properties` 中连接项为占位符 `${GRADE_DB_URL:...}`、`${GRADE_DB_USER:...}`、`${GRADE_DB_PASSWORD:}`，优先 JVM 系统属性，其次环境变量，最后默认值。本机开发可用 `db-local.properties`（已 `.gitignore`）直接填密码。

```properties
# src/main/resources/db-local.properties（已被 .gitignore 排除，仅本机用）
db.username=root
db.password=你的数据库密码
```

或通过环境变量注入：`GRADE_DB_URL` / `GRADE_DB_USER` / `GRADE_DB_PASSWORD`（示例见 `db/README.md`）。

## 4. 目录说明

```text
Javaee课程设计/
├─ src/main/java/com/grade/
│   ├─ model/        实体与统计视图对象（11 个）
│   ├─ dao/          数据访问层（UserDao/StudentDao/CourseDao/ScoreDao/ScoreAuditDao）
│   ├─ service/      业务层（AuthService/StudentService/CourseService/ScoreService/StatService）
│   ├─ web/          控制层（12 个 Servlet：登录、学生、课程、成绩、统计、审计、健康检查等）
│   ├─ filter/       EncodingFilter（编码）、AuthFilter（登录与角色拦截）
│   ├─ listener/     AppContextListener（启动初始化 + 停止清理）
│   └─ util/         DbUtil、PasswordUtil、NumFmt、Page、DataAccessException
├─ src/main/resources/
│   ├─ db.properties、db-local.properties（本机私有，不入库）
│   └─ db/schema.sql、db/data.sql（自动初始化用）
├─ src/main/webapp/
│   ├─ WEB-INF/web.xml、WEB-INF/views/**（JSP 视图，不可直接访问）
│   └─ css/style.css
├─ db/               建库脚本与初始化数据脚本
├─ docs/             需求 / 设计 / 测试 / 答辩 文档与图片
├─ tools/check-env.bat  部署前环境自检
├─ docker-compose.yml、Dockerfile（备选部署工件）
├─ DEPLOY.md         部署说明
├─ AI_LOG.md         AI 协作记录
├─ pom.xml
└─ README.md
```

## 5. 文档索引

| 文档 | 位置 |
| --- | --- |
| 需求规格说明书 | `docs/需求/需求规格说明书.docx` |
| 架构设计说明书 | `docs/设计/架构设计说明书.docx` |
| 数据库设计说明书 | `docs/设计/数据库设计说明书.docx` |
| 接口清单 | `docs/设计/接口清单.docx` |
| 测试用例集 | `docs/测试/测试用例集.docx` |
| 测试报告 | `docs/测试/测试报告.docx` |
| 缺陷登记与回归记录 | `docs/测试/缺陷登记与回归记录.docx` |
| 答辩 PPT | `docs/答辩/答辩PPT.pptx` |
| 演示脚本 | `docs/答辩/演示脚本.docx` |
| AI 使用说明 | `docs/答辩/AI使用说明.docx` |
| 工程总结报告 | `docs/工程总结报告.docx` |
| 部署说明 | `DEPLOY.md` |
| AI 协作记录 | `AI_LOG.md` |

## 6. AI 工具使用声明

本项目使用 **DeepSeek Harness（DeepSeek 模型）** 作为 AI 编程助手，参与范围与每条协作的采纳/修改情况见 `AI_LOG.md`。
AI 参与：代码骨架与重构方案、文档框架、测试脚本、报错排查；本人负责业务规则确认、设计取舍、代码阅读与修改、测试执行与结果核对、部署与验证。
未采纳的主要建议：升级 Tomcat 10 / 改用 Spring Boot + JPA（与课程基线冲突）。

## 7. 常见问题

| 现象 | 原因 | 处理 |
| --- | --- | --- |
| `Address already in use: 8080` | 端口被占用 | 停掉占用进程或改 `conf/server.xml` 端口 |
| `/health` 返回 503 / 日志 `Access denied for user` | 数据库密码错或未注入 | 设置 `GRADE_DB_PASSWORD`，或用 `db-local.properties` |
| 启动失败并报 `NoClassDefFoundError: javax/servlet/...` | 用了 Tomcat 10/11（只有 jakarta） | 换回 Tomcat 9.0.x；先跑 `tools\check-env.bat` 自查 |
| 页面中文乱码 | 数据库字符集不是 utf8mb4 | 按第 2 节重建库 |
| 修改成绩后「变更记录」为空 | 缺 `t_score_audit` 表 | 重新执行 `db/schema.sql`，或删库让自动初始化重建 |

更完整的部署与故障分支见 `DEPLOY.md`。

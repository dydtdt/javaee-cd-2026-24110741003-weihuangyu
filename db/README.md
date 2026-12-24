# db/ —— 建库脚本与初始化数据

| 文件 | 作用 |
| --- | --- |
| `schema.sql` | 建表脚本：`t_user`、`t_student`、`t_course`、`t_score`、`t_score_audit` 五张表，含主键、唯一键、索引与外键 |
| `data.sql` | 初始化数据：16 名学生、5 门课程、75 条成绩；不含审计记录 |

## 一键建库（MySQL 8）

```sql
-- 1) 建库（字符集必须是 utf8mb4，否则中文乱码）
CREATE DATABASE IF NOT EXISTS grade_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
```

```bash
# 2) 执行脚本
mysql -uroot -p grade_db < db/schema.sql
mysql -uroot -p grade_db < db/data.sql

# 3) 验证
mysql -uroot -p grade_db -e "select count(*) from t_student; select count(*) from t_score;"
# 期望：16 与 75
```

> 说明：应用启动时（`db.autoInit=true` 且检测到 `t_student` 表不存在）也会自动执行同样的两个脚本，
> 因此手工执行与自动初始化二选一即可。`src/main/resources/db/` 下是同名脚本的 classpath 副本，供自动初始化使用。

## 数据库连接配置示例（不要把密码写进 README / 仓库）

### 方式 A：环境变量（推荐）

```bat
set GRADE_DB_URL=jdbc:mysql://127.0.0.1:3306/grade_db?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true
set GRADE_DB_USER=root
set GRADE_DB_PASSWORD=你的数据库密码
```

### 方式 B：本机私有覆盖文件（不提交到 Git）

在 `src/main/resources/` 下新建 `db-local.properties`（该文件名已写入 `.gitignore`，不会入库）：

```properties
db.username=root
db.password=你的数据库密码
```

> 注意：README 与仓库中只放占位符（`你的数据库密码`），真实密码只存在于本机环境变量或未入库的 `db-local.properties` 中。

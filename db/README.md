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

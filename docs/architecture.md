# 架构与目录

## 1. 技术栈

| 层 | 技术 |
|---|---|
| 后端 | Java 21、Spring Boot 3.5、MyBatis-Plus、SQLite |
| 浏览器自动化 | Playwright Java + patchright（Node driver） |
| 前端 | Next.js 16、React 19、Tailwind CSS |
| 通知 | 企业微信机器人 Webhook |
| 构建 | Gradle 9.x、Gradle Wrapper |

## 2. 端口

| 端口 | 用途 |
|---|---|
| `9527` | 后端 API 和管理页面，前端静态资源由后端提供 |
| `6866` | 前端开发服务器（仅 `npm run dev` 时使用） |

## 3. 目录

```text
DamnJob/
├─ src/main/java/com/getjobs/
│  ├─ application/          # 配置、控制器、服务、实体、Mapper
│  └─ worker/               # 各招聘平台 Worker、Playwright 管理
├─ src/main/resources/
│  ├─ application.yaml      # 端口、SQLite、日志
│  ├─ defaults/             # 新库默认页面配置
│  ├─ mapper/               # MyBatis XML
│  └─ dist/                 # 已构建前端静态资源
├─ front/                   # Next.js 前端源码
├─ db/
│  ├─ getjobs.db.template   # 脱敏数据库模板
│  └─ getjobs.db            # 运行时数据库（不提交）
├─ docs/                    # 文档
└─ start.bat / start-local.ps1
```

## 4. 数据流（以 Boss 为例）

```text
管理页配置
   ↓
BossConfig / 页面接口
   ↓
BossWorker 读取关键词、城市、薪资
   ↓
PlaywrightManager 启动 Edge/Chrome
   ↓
打开职位列表，抓取岗位卡片
   ↓
AI 匹配 + 生成打招呼语（可选）
   ↓
发送消息 / 图片简历
   ↓
写入 boss_data、更新黑名单与去重
   ↓
企业微信通知
```

## 5. 数据库

主要表：

| 表 | 用途 |
|---|---|
| `config` | AI、通知等全局配置 |
| `boss_config` / `liepin_config` / `job51_config` / `zhilian_config` | 各平台搜索条件 |
| `cookie` | 各平台登录 Cookie |
| `boss_data` / `liepin_data` / `job51_data` / `zhilian_data` | 投递记录 |
| `boss_blacklist` | 黑名单 |
| `boss_option` 等 | 平台字典数据 |
| `ai` | AI 提示词和技能介绍 |
| `default_page_config_seed` | 默认页面配置种子 |

数据库是 SQLite 单文件，没有 Flyway/Liquibase 迁移。修改表结构时必须同时修改 SQLite 文件、实体类、Mapper、`page-config.json` 和模板库。

## 6. 关键代码

| 文件 | 作用 |
|---|---|
| `GetJobsApplication.java` | Spring Boot 启动类 |
| `StartupRunner.java` | 启动后打开管理页、静态资源探测 |
| `PlaywrightManager.java` | 浏览器启动、通道隔离、登录检测 |
| `AiService.java` | AI 请求、Responses API 兼容与降级 |
| `Boss` / `Liepin` Worker | 各平台投递流程 |
| `front/app/` | 管理页页面和组件 |
| `front/server.config.js` | 前端应用名、版本、API 地址 |

## 7. 内部命名说明

仓库对外品牌是 **DamnJob**，但以下内部标识保留上游命名，避免大面积改动：

- Java 包名：`com.getjobs`
- 启动类：`GetJobsApplication`
- 数据库文件：`getjobs.db`
- 默认端口：`9527`

这些不影响使用；如需彻底重命名，建议单独做一次重构并完整回归。

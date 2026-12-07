<div align="center">

# 💼 DamnJob

**求职投递助手 · 本地增强分支**

[![License](https://img.shields.io/badge/license-PolyForm%20Noncommercial%201.0.0-blue)](LICENSE)
[![Java](https://img.shields.io/badge/Java-21-orange)](https://adoptium.net/temurin/releases/?version=21)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.5-green)](https://spring.io/projects/spring-boot)
[![Next.js](https://img.shields.io/badge/Next.js-16-black)](https://nextjs.org/)
[![Patchright](https://img.shields.io/badge/Patchright-1.62-red)](https://github.com/Kaliiiiiiiiii-Vinyzu/patchright)

基于 [@loks666](https://github.com/loks666) 的 [get_jobs](https://github.com/loks666/get_jobs) 二次开发的**非官方**分支。

</div>

> **非官方分支声明**：本项目不是 get_jobs 官方项目，与上游作者无隶属关系。上游协议为 PolyForm Noncommercial 1.0.0，本项目同样仅限非商业使用。商业使用请联系上游作者。

## 这是什么

DamnJob 是一个本地运行的求职投递助手。它用浏览器自动化在 Boss 直聘、猎聘等平台按关键词、城市、薪资筛选岗位，用 AI 判断岗位匹配度并生成打招呼语，记录投递结果，支持企业微信通知。配置、Cookie、投递记录都保存在本机 SQLite，不上传云端。

## 功能

- 图形化管理界面，浏览器里完成配置和启动
- Boss 直聘、猎聘等平台自动投递
- AI 岗位匹配与个性化打招呼语
- 图片简历自动发送（Boss）
- 不活跃 HR、猎头、薪资范围过滤
- 企业微信实时通知
- 黑名单、重复投递控制、重复沟通开关
- 本地 SQLite 持久化，登录态可复用
- Windows 优先：默认 Microsoft Edge，也支持 Chrome

## 与上游的差异

| 改动 | 说明 |
|---|---|
| 构建镜像 | Gradle 插件和 Maven 依赖优先走阿里云，`mavenCentral` 兜底 |
| JDK 工具链 | 使用 foojay resolver，本机没有 JDK 21 时可自动下载 |
| 网络参数 | 默认 IPv4 优先；移除硬编码代理配置 |
| 浏览器 | 默认 `msedge` 通道，按通道隔离 profile，增加登录 Cookie 检测 |
| AI 接口 | 识别 OpenAI Responses API，失败时降级到 Chat Completions |
| 启动页 | 优先用 Edge 打开管理页，增加静态资源探测 |
| 启动脚本 | 不依赖内置 JDK 目录；首次运行从模板创建数据库 |
| 仓库清理 | 移除上游个人收款码、公众号二维码、第三方截图和本机路径配置 |

## 环境要求

| 组件 | 要求 |
|---|---|
| JDK | 21（推荐 Eclipse Temurin） |
| Node.js | 20.9+（推荐 22 LTS） |
| 浏览器 | Microsoft Edge 或 Google Chrome |
| 系统 | Windows 10/11（其他系统未验证） |

JDK 和 Node.js 都要在 `PATH` 里，或者设置 `JAVA_HOME`。Node.js 自带 npm，首次启动会用它安装 patchright 驱动。

## 快速开始

```bat
git clone https://github.com/huakai-gath/DamnJob.git
cd DamnJob
start.bat
```

首次启动会：

1. 从 `db/getjobs.db.template` 创建 `db/getjobs.db`；
2. 下载 Gradle、Maven 依赖和 patchright 驱动；
3. 启动后端并打开 `http://127.0.0.1:9527/`。

首次运行通常需要 5 到 15 分钟，取决于网络。不要关闭 `DamnJob` 服务窗口。

手动启动：

```bat
copy db\getjobs.db.template db\getjobs.db
.\gradlew.bat bootRun
```

也可以使用 PowerShell：

```powershell
.\start-local.ps1
```

## 配置

- **AI**：管理页填写 `API_KEY`、`BASE_URL`、`MODEL`。`BASE_URL` 用 OpenAI 兼容地址，按需带 `/v1`；代码会拼接 `/chat/completions` 或 `/responses`。
- **平台**：Boss、猎聘为主要支持平台；51job、智联保留入口，上游维护减少，以实际运行结果为准。
- **登录**：在管理页扫码登录。Cookie 存在本机 SQLite，过期后重新扫码。
- **图片简历**：Boss 专用，在管理页上传；文件只保存在本机 `data/boss/resume/`。
- **数据库**：`db/getjobs.db` 是运行时文件，已被 `.gitignore` 忽略；不要提交。

## 目录结构

```text
DamnJob/
├─ src/main/java/com/getjobs/        # Spring Boot 后端
├─ src/main/resources/
│  ├─ application.yaml               # 端口 9527、SQLite、日志
│  ├─ defaults/page-config.json      # 新库首次启动的默认页面配置
│  └─ dist/                          # 已构建的前端静态资源
├─ front/                            # Next.js 16 前端源码
├─ db/getjobs.db.template            # 脱敏数据库模板
├─ docs/                             # 项目文档
├─ start.bat                         # Windows 启动器
├─ start-local.ps1                   # PowerShell 启动脚本
└─ gradlew.bat                       # Gradle Wrapper
```

## 开发

```bat
.\gradlew.bat test
.\gradlew.bat bootRun

cd front
npm install
npm run dev
npm run build:prod
```

`npm run dev` 启动前端开发服务器；`npm run build:prod` 构建并复制到 `src/main/resources/dist`。

修改前端后要重新执行 `npm run build:prod`，否则 `src/main/resources/dist` 里仍是旧页面。

更多：[docs/development.md](docs/development.md)

## 文档

- [安装与启动](docs/install.md)
- [配置说明](docs/configuration.md)
- [架构与目录](docs/architecture.md)
- [常见问题](docs/troubleshooting.md)
- [开发与构建](docs/development.md)
- [合规、隐私与许可](docs/compliance.md)

## 许可证与致谢

本项目基于 GET JOBS（https://github.com/loks666/get_jobs）二次开发，上游作者 [@loks666](https://github.com/loks666)。

- 许可证：PolyForm Noncommercial License 1.0.0
- Required Notice: Copyright (c) 2024-2026 GET JOBS (https://github.com/loks666/get_jobs)
- 本项目仅限非商业使用；商业使用需联系上游作者获得授权。
- 修改部分：Copyright (c) 2026 huakai-gath。

完整协议见 [LICENSE](LICENSE)，来源声明见 [NOTICE](NOTICE)。

## 风险提示

自动化投递可能违反招聘平台用户协议，存在账号风控风险。请只用个人账号、控制频率、不要批量注册。项目不保证任何平台长期可用，使用前请自行评估。

## 致谢

感谢上游作者 @loks666 及 get_jobs 的贡献者。上游项目：https://github.com/loks666/get_jobs

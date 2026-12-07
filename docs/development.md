# 开发与构建

## 1. 环境

- JDK 21（Temurin）
- Node.js 20.9+（推荐 22 LTS）
- Node.js 自带 npm；前端依赖也可用 corepack + pnpm
- Windows 10/11

## 2. 后端

```bat
.\gradlew.bat test
.\gradlew.bat bootRun
```

只编译不启动：

```bat
.\gradlew.bat build -x test
```

打包 jar：

```bat
.\gradlew.bat bootJar
```

产物：`build/libs/damnjob-2.0.1-fork.1.jar`

运行 jar 前确保 `db/getjobs.db` 存在：

```bat
copy db\getjobs.db.template db\getjobs.db
java -jar build\libs\damnjob-2.0.1-fork.1.jar
```

## 3. 前端

前端在 `front/`，Next.js 16 静态导出。

```bat
cd front
npm install
npm run dev
```

开发服务器默认在 `http://127.0.0.1:6866/`，后端 API 在 `9527`。

构建并复制到后端静态资源目录：

```bat
npm run build:prod
```

或者用 Gradle 任务：

```bat
.\gradlew.bat buildFrontend -PrebuildFrontend
```

`buildFrontend` 会检查 `front/node_modules/next`，不存在时用 `corepack pnpm install` 安装依赖，然后执行 `next build` 和 `scripts/copy-dist.mjs`。  
不要直接用 `pnpm run build:prod`，pnpm 的依赖检查会拦截本项目（sharp/unrs-resolver 构建脚本被忽略），详见 `build.gradle.kts` 注释。

修改前端后必须重新构建，否则 `src/main/resources/dist` 里还是旧页面。

## 4. Patchright 驱动

Java 的 Playwright 客户端本身不带浏览器驱动，项目用 patchright 的 Node driver：

- 版本：`patchright-core@1.62.1`
- 安装任务：`installPatchrightDriver`
- 目录：`build/patchright-driver/package/cli.js`
- Node 路径通过 `PLAYWRIGHT_NODEJS_PATH` 传给 Java 客户端

清理驱动后重装：

```bat
rmdir /s /q build\patchright-driver
.\gradlew.bat bootRun
```

## 5. 代码结构

```text
src/main/java/com/getjobs/
├─ application/
│  ├─ config/       # Spring 配置、启动器
│  ├─ controller/   # REST API
│  ├─ entity/       # 数据库实体
│  ├─ mapper/       # MyBatis Mapper
│  └─ service/      # 业务逻辑
└─ worker/
   ├─ boss/         # Boss 直聘
   ├─ liepin/       # 猎聘
   ├─ job51/        # 前程无忧
   ├─ zhilian/      # 智联招聘
   └─ manager/      # PlaywrightManager 等
```

## 6. 增加或修改平台

1. 在 `worker/<platform>/` 下实现 Worker。
2. 在对应 `*_config` 页面/接口增加配置字段。
3. 在 `page-config.json` 和数据库模板中补默认值。
4. 在 `PlaywrightManager` 中确认浏览器通道和 profile 隔离。
5. 用真实账号小流量验证，记录选择器和页面结构。

招聘网站改版会导致选择器失效，优先把选择器集中管理，避免散落在业务代码里。

## 7. 本地改动说明

相对上游 get_jobs v2.0.1，本仓库保留了以下本地改动：

1. `build.gradle.kts`：阿里云 Maven 仓库优先，`mavenCentral` 兜底。
2. `settings.gradle`：`pluginManagement` 阿里云镜像 + foojay toolchain resolver。
3. `gradle.properties`：IPv4 优先；移除硬编码代理。
4. `StartupRunner.java`：优先 Edge 打开管理页、静态资源探测。
5. `AiService.java`：Responses API 识别与降级。
6. `PlaywrightManager.java`：默认 `msedge` 通道、按通道分 profile、单线程调度、登录 Cookie 检测。
7. `start-local.ps1` / `start.bat`：JDK 21 回退、首次复制数据库模板。
8. 仓库清理：移除上游个人收款码、公众号二维码、第三方截图和本机路径配置。

## 8. 提交前检查

- `.\gradlew.bat test` 通过。
- 前端改过时，`npm run build:prod` 通过，`src/main/resources/dist` 已更新。
- 不提交 `db/getjobs.db`、`browser-data*`、`target/`、`build/`、`*.log`、API Key、Cookie、简历图片。
- 新代码不引入个人路径、个人邮箱、手机号。
- 修改许可证或上游署名相关内容前先读 `docs/compliance.md`。

## 9. 与上游同步

上游仓库：https://github.com/loks666/get_jobs

```bat
git remote add upstream https://github.com/loks666/get_jobs.git
git fetch upstream
git log --oneline HEAD..upstream/main
```

合并上游改动前先备份数据库和浏览器登录态；上游若改动表结构，需要同步更新数据库模板、实体、Mapper 和 `page-config.json`。

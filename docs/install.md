# 安装与启动

## 1. 环境要求

| 组件 | 要求 | 检查命令 |
|---|---|---|
| JDK | 21，推荐 Eclipse Temurin | `java -version` |
| Node.js | 20.9+，推荐 22 LTS | `node -v` |
| npm | 随 Node.js 安装 | `npm -v` |
| 浏览器 | Microsoft Edge 或 Google Chrome | 打开浏览器确认 |
| 系统 | Windows 10/11 | `winver` |

下载地址：

- JDK 21：https://adoptium.net/temurin/releases/?version=21
- Node.js：https://nodejs.org/

安装后重新打开命令行，确认版本。JDK 要能被 `java` 命令找到，或者设置 `JAVA_HOME` 指向 JDK 21 目录。

## 2. 获取代码

```bat
git clone https://github.com/huakai-gath/DamnJob.git
cd DamnJob
```

没有 git 时，也可以在 GitHub 页面下载源码压缩包后解压。

## 3. 启动

双击 `start.bat`，或在命令行执行：

```bat
start.bat
```

PowerShell：

```powershell
.\start-local.ps1
```

首次启动会：

1. 如果 `db/getjobs.db` 不存在，从 `db/getjobs.db.template` 复制一份；
2. 下载 Gradle 和 Maven 依赖；
3. 安装 patchright 驱动；
4. 启动后端，监听 `127.0.0.1:9527`；
5. 打开 `http://127.0.0.1:9527/`。

首次运行可能需要 5 到 15 分钟。服务窗口标题是 `DamnJob`，不要关闭。

## 4. 手动启动

如果启动器有问题，可以手动执行：

```bat
if not exist db\getjobs.db copy db\getjobs.db.template db\getjobs.db
.\gradlew.bat bootRun
```

PowerShell：

```powershell
if (-not (Test-Path db/getjobs.db)) { Copy-Item db/getjobs.db.template db/getjobs.db }
.\gradlew.bat bootRun
```

## 5. 成功标准

- 控制台出现 `Started GetJobsApplication` 或 `Tomcat started on port 9527`。
- 浏览器能打开 `http://127.0.0.1:9527/`。
- 页面显示 DamnJob 管理界面。
- `target/logs/damnjob.log` 没有 ERROR。

## 6. 停止服务

- 关闭标题为 `DamnJob` 的命令行窗口。
- 或在窗口里按 `Ctrl+C`。
- 确认端口释放：

```powershell
Get-NetTCPConnection -LocalPort 9527 -State Listen
```

没有输出表示已停止。

## 7. 彻底重置

1. 停止服务。
2. 删除 `db/getjobs.db`。
3. 如果还要清除浏览器登录态，删除 `browser-data-msedge`、`browser-data`（会丢登录态）。
4. 重新复制模板：

```bat
copy db\getjobs.db.template db\getjobs.db
```

5. 重新启动并扫码登录。

## 8. 关于 JDK

仓库不内置 JDK，也不分发 Oracle JDK。请自行安装 Eclipse Temurin 21，并确保 `java -version` 输出 21。  
如果本机只有其他版本，Gradle 的 foojay resolver 会尝试自动下载 JDK 21；网络不通时请手动安装 Temurin。

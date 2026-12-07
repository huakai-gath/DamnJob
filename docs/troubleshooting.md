# 常见问题

日志位置：`target/logs/damnjob.log`。排错时先看最后 100 行。

## 1. 双击启动器后窗口一闪而过

用命令行运行，才能看到报错：

```bat
start.bat
```

常见原因：

- 没有安装 JDK 21 或 `JAVA_HOME` 指向错误。
- 没有安装 Node.js/npm。
- `db/getjobs.db` 和 `db/getjobs.db.template` 都不存在。

## 2. 提示 `Java not found` 或 `JDK 21 not found`

1. 安装 Eclipse Temurin 21：https://adoptium.net/temurin/releases/?version=21
2. 确认：

```bat
java -version
```

输出应包含 `21`。

3. 如果装了多个 JDK，设置 `JAVA_HOME` 指向 JDK 21，并把 `%JAVA_HOME%\bin` 放到 `PATH` 前面。
4. 重新打开命令行或双击启动器。

## 3. 提示 `Node.js not found` 或 `npm not found`

安装 Node.js 20.9+（推荐 22 LTS）：https://nodejs.org/  
安装后重新打开命令行，确认：

```bat
node -v
npm -v
```

## 4. Gradle 下载失败（超时/SSL）

- 确认网络能访问 Maven 仓库；项目已优先使用阿里云镜像。
- 如果开了全局代理，先关闭代理再试。
- 删除损坏的缓存后重试：

```bat
rmdir /s /q "%USERPROFILE%\.gradle\caches"
```

- 仍然失败时，检查系统时间是否正确，以及公司网络是否拦截 HTTPS。

## 5. `npm install` 或 patchright 驱动安装失败

首次启动会安装 `patchright-core@1.62.1`。失败时：

1. 确认 `node -v`、`npm -v` 正常。
2. 清理驱动目录后重试：

```bat
rmdir /s /q build\patchright-driver
.\gradlew.bat bootRun
```

3. 如果 npm 源很慢，可临时设置镜像：

```bat
npm config set registry https://registry.npmmirror.com
```

4. 安装完成后可改回：

```bat
npm config delete registry
```

## 6. 端口 9527 被占用

查看占用进程：

```powershell
Get-NetTCPConnection -LocalPort 9527 -State Listen
Get-Process -Id (Get-NetTCPConnection -LocalPort 9527 -State Listen).OwningProcess
```

结束进程：

```powershell
Stop-Process -Id <PID> -Force
```

或者修改 `src/main/resources/application.yaml` 的 `server.port`，同时修改 `front/server.config.js` 的 `api.baseUrl` 和启动脚本里的端口。

## 7. 页面能打开，但点“开始投递”没反应

1. 看 `target/logs/damnjob.log` 最后 50 行。
2. 确认对应平台已登录；登录态过期会重新弹扫码。
3. 确认日志里有 `Playwright引擎已启动`、`浏览器已启动`。
4. 确认没有被系统代理拦截；招聘站点建议直连。
5. 确认关键词、城市、薪资等筛选条件不是空值。

## 8. 浏览器没有自动打开

- 程序会优先尝试用 Edge 打开管理页；没有 Edge 时用默认浏览器。
- 也可以手动打开：`http://127.0.0.1:9527/`。
- 如果端口已监听但页面空白，确认 `src/main/resources/dist/index.html` 存在；不存在时执行：

```bat
.\gradlew.bat buildFrontend -PrebuildFrontend
```

## 9. 没有 Edge，想用 Chrome

在 Boss/平台配置里把浏览器通道改为 `chrome`，或修改 `PlaywrightManager` 的默认通道。  
不同通道使用不同的浏览器 profile 目录，切换后需要重新扫码登录。

## 10. AI 报 401 / 404 / 空回复

- `401`：`API_KEY` 错误或没填。
- `404`：`BASE_URL` 少了 `/v1`，或者多写了 `/chat/completions`；代码会自动拼接。
- 空回复：模型不支持当前端点；换模型或改用标准 OpenAI 兼容地址。
- 不配置 AI 时，把平台配置里的“启用 AI”关闭。

## 11. 中文乱码

- 启动器已执行 `chcp 65001`。
- 日志文件用支持 UTF-8 的编辑器打开。
- `application.yaml` 里日志编码是 UTF-8。
- 如果控制台仍是乱码，检查系统区域设置和终端字体。

## 12. 想彻底重置

1. 停止服务。
2. 删除 `db/getjobs.db`（会丢配置和投递记录）。
3. 删除 `browser-data-msedge` / `browser-data`（会丢登录态）。
4. 重新复制模板：

```bat
copy db\getjobs.db.template db\getjobs.db
```

5. 重新启动并扫码。

## 13. 如何反馈问题

提 issue 时请附上：

- 操作系统版本
- `java -version`、`node -v`、`npm -v`
- 复现步骤
- `target/logs/damnjob.log` 最后 100 行（先删除 Cookie、API Key、手机号等隐私信息）

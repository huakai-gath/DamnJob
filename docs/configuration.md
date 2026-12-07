# 配置说明

管理页面地址：`http://127.0.0.1:9527/`。所有配置保存在本机 SQLite 数据库 `db/getjobs.db`，不会上传到服务器。

## 1. AI 配置

在管理页填写：

| 字段 | 说明 |
|---|---|
| `API_KEY` | 模型服务的 API Key。只填在本机，不要写进 README、截图或日志。 |
| `BASE_URL` | OpenAI 兼容地址。一般是 `https://api.openai.com/v1`；也支持兼容服务。 |
| `MODEL` | 模型名称，例如 `gpt-4o-mini` 或服务商提供的模型名。 |

代码会按配置拼接：

- Chat Completions：`{BASE_URL}/chat/completions`
- Responses API：`{BASE_URL}/responses`

如果报 404，先检查 `BASE_URL` 是否多了或少了 `/v1`，以及末尾是否多了 `/chat/completions`。

不配置 AI 时，把 Boss 配置里的“启用 AI”关闭，程序仍可投递，只是不会生成个性化打招呼语。

## 2. 平台配置

在对应平台页面填写：

- 关键词
- 城市
- 薪资范围
- 经验、学历、行业等筛选条件
- 打招呼语
- 是否启用 AI
- 是否发送图片简历（Boss）
- 是否过滤不活跃 HR、猎头
- 是否允许重复沟通

Boss、猎聘是主要支持平台。51job、智联保留入口，上游维护减少，选择器和页面结构可能失效，以实际运行结果为准。

## 3. 登录

1. 打开管理页的登录/平台页面。
2. 点击扫码登录。
3. 用对应 App 扫码。
4. 登录成功后 Cookie 会写入本机 SQLite。

Cookie 有效期因平台而异，通常每周需要重新扫码一次。登录态过期时程序会重新弹出扫码页面。

## 4. 图片简历（Boss）

在 Boss 配置页上传图片简历。文件保存在本机：

```text
data/boss/resume/
```

该目录已被 `.gitignore` 忽略，不要提交。图片简历只对 Boss 生效。

## 5. 企业微信通知

在环境配置/通知页面填写企业微信机器人 Webhook：

```text
https://qyapi.weixin.qq.com/cgi-bin/webhook/send?key=你的key
```

`HOOK_URL` 只保存在本机数据库，不要提交到仓库。投递成功或失败时，程序会发送通知。

## 6. 黑名单与去重

- 黑名单：按公司、岗位、猎头过滤，避免重复投递。
- 去重：已投递的岗位会记录在数据库。
- 重复沟通：默认关闭；开启后会向已沟通过的 Boss 再次发送消息。

## 7. 数据库

| 文件 | 用途 |
|---|---|
| `db/getjobs.db.template` | 脱敏模板，随仓库发布 |
| `db/getjobs.db` | 运行时数据库，首次启动从模板复制，已被 `.gitignore` 忽略 |

数据库包含 Cookie、投递记录、配置和 AI 密钥，属于隐私文件：

- 不要上传网盘、发群或提交 Git。
- 不要把 `db/getjobs.db` 发给别人。
- 分享项目时只分享源码和模板。

## 8. 配置文件

`src/main/resources/application.yaml` 包含：

- 端口：`9527`
- 数据库：`jdbc:sqlite:./db/getjobs.db`
- 日志：`./target/logs/damnjob.log`

`src/main/resources/defaults/page-config.json` 是全新数据库首次启动时的默认页面配置，不包含个人数据。

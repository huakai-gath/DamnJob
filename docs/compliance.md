# 合规、隐私与许可

## 1. 许可证

本项目基于 GET JOBS（https://github.com/loks666/get_jobs）二次开发，沿用上游协议：

**PolyForm Noncommercial License 1.0.0**

协议要点：

- 允许非商业使用、修改和分发。
- 禁止商业使用；商业授权需联系上游作者。
- 分发时必须让接收者拿到协议全文或协议链接。
- 必须保留以下 Required Notice：

```text
Required Notice: Copyright (c) 2024-2026 GET JOBS (https://github.com/loks666/get_jobs)
```

完整协议见仓库根目录 [LICENSE](../LICENSE)。

## 2. 本项目可以做什么

- 个人学习、研究、自用。
- 非商业地复制、修改、分发。
- 基于本项目做非商业的二改，但必须保留协议和 Required Notice。
- 在 README、NOTICE 中注明来源和修改。

## 3. 本项目不能做什么

- 商业使用，包括收费服务、付费代投、商业推广、挂收款码/赞助等。
- 把代码改成 MIT、Apache 或其他协议再发布。
- 删除或修改 `LICENSE` 中的 Required Notice。
- 使用上游作者的名字、邮箱、收款码、公众号二维码做宣传或背书。
- 声称本项目是 get_jobs 官方项目，或与上游作者存在隶属关系。
- 批量注册账号、绕过平台风控、大规模骚扰 HR。

如果要做商业使用，必须联系上游作者获得书面授权。

## 4. 平台规则

自动投递可能违反招聘网站的用户协议，存在账号被限制、封禁或风控的风险。使用前请自行评估：

- 只使用个人账号。
- 控制投递频率，不要批量注册。
- 不要绕过验证码、风控或访问限制。
- 平台页面改版可能导致功能失效，项目不保证长期可用。

## 5. 隐私

本项目的数据库、Cookie、简历图片、AI Key 都保存在本机：

| 文件/目录 | 内容 | 是否提交 |
|---|---|---|
| `db/getjobs.db` | Cookie、投递记录、配置、API Key | 否 |
| `db/getjobs.db.template` | 脱敏模板 | 是 |
| `browser-data*` | 浏览器登录态 | 否 |
| `data/boss/resume/` | 个人图片简历 | 否 |
| `target/logs/damnjob.log` | 运行日志 | 否 |
| `.env`、`cookie.json`、`cookies/` | 密钥/登录态 | 否 |

提 issue、发日志、截图前，先删除 Cookie、API Key、手机号、邮箱、简历内容等隐私信息。

## 6. JDK 与第三方组件

- 仓库不包含 Oracle JDK，也不分发 JDK。请自行安装 Eclipse Temurin 21。
- 项目依赖第三方开源库，各自遵循其许可证；分发时保留依赖声明。
- 上游项目中的个人收款码、公众号二维码、第三方手机号截图已从本仓库移除，不在本仓库分发。

## 7. 安全

- 不要把 API Key 写进代码、README、截图或日志。
- 不要把 `db/getjobs.db`、`browser-data*` 上传网盘或发群。
- 发现仓库中有泄露的密钥或个人信息，请立即删除并轮换密钥。

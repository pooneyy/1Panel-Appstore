## 产品介绍

**Multica** 是面向研发团队的 Agent 工作台，把 Antigravity、Claude Code、Codex 等编码智能体接入同一张共享任务看板。支持自托管，不绑定模型厂商。

## 主要功能

- **共享任务看板**：像给同事派活一样向智能体指派任务，集中查看执行过程、评论与代码改动。
- **后台定时任务**：按计划或 webhook 自动运行分诊、巡检与依赖升级等重复性工作。
- **自有机器运行**：智能体可运行在团队掌控的机器上，复用已有的工具账号与订阅。

## 单端口网关与实时同步

安装包内置轻量 `nginx:alpine` 网关作为唯一对外入口（1Panel 安装参数 `PANEL_APP_PORT_HTTP`，容器内 80），`frontend` 与 `backend` 不映射宿主机端口，仅经 `1panel-network` 内网通信。网关按路径分流：

| 路径 | 转发目标 | 用途 |
| --- | --- | --- |
| `/ws`、`/collab` | 后端容器 8080 | 浏览器实时消息与协同编辑（WebSocket 升级） |
| `/api/daemon/ws`、`/health`、`/readyz`、`/api/**`、`/v1/**`、`/auth/**`、`/oauth/**`、`/mcp`、`/w/<slug>/mcp`、`/.well-known/**` | 后端容器 8080 | daemon 长连接、健康检查、API 与认证 |
| `/auth/callback`、`/auth/hg-sso/callback` 及其余路径 | 前端容器 3000 | 页面、静态资源与前端自处理回调 |

网关透传 WebSocket `Upgrade` / `Connection` 头与客户端原始 `Host`、`X-Forwarded-*`，因此浏览器实时同步与 daemon 连接均与页面同源；无需在 1Panel 网站中额外配置子路径反代，若绑定 1Panel 网站，网站反代指向网关端口即可。`FRONTEND_ORIGIN` 与 `MULTICA_APP_URL` 填浏览器实际访问地址（含端口），CLI 与 daemon 也使用该地址。网关上传体积上限 110 MiB（后端单文件上限 100 MiB）。

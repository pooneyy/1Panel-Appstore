## 产品介绍

**Hindsight** 是一个开源的智能体长期记忆系统，通过 retain（保留）、recall（召回）、reflect（反思）三种核心操作，让 AI 智能体从交互中持续学习，而不仅仅是记住对话历史。

## 主要功能

- **长期记忆引擎**：支持 retain / recall / reflect 记忆操作，以及观察（observations）、心智模型（mental models）与记忆库（memory banks）。
- **事实提取与实体解析**：自动从对话与文档中提取事实、解析实体并维护时间关系。
- **25+ LLM 提供商**：支持 OpenAI、Anthropic、Gemini、DeepSeek、Groq、Ollama、LM Studio 等云端与本地模型。
- **Web 控制台与 API**：内置 Control Plane 管理界面与 REST API，通过 Nginx 网关在单一 HTTP 端口上提供：Web 控制台位于根路径 `/`，REST API 位于 `/hindsight` 子路径。
- **丰富集成**：提供多语言 SDK、MCP Server 以及主流智能体框架的集成。
- **开箱即用**：单容器内置嵌入式 PostgreSQL（pg0），数据持久化到安装目录的 data 目录。

## 配置说明

- **HTTP 端口**：唯一对外暴露的端口（默认 9999）。Nginx 将根路径转发到 Control Plane，将 `/hindsight/` 转发到 REST API；Hindsight 容器内部的 8888 与 9999 端口不对外暴露。
- **LLM Provider / LLM API Key / LLM Model**：Hindsight 使用外部 LLM 完成事实提取与回答生成，首次安装时请按所用服务填写。默认提供的 `openai` / `gpt-6-luna` 为 OpenAI 示例配置；其他云端或本地提供商（如 `anthropic`、`gemini`、`deepseek`、`groq`、`ollama`、`lmstudio`）可参考[配置文档](https://hindsight.ai/oss/developer/configuration)。
- **LLM Base URL**：使用 Ollama、LM Studio 或自建 OpenAI 兼容端点时填写其地址。容器已将 `host.docker.internal` 指向宿主机，例如 `http://host.docker.internal:11434/v1`。
- **LLM API Key**：使用无需 API Key 的提供商（如 `ollama`）时可留空；若使用不校验密钥的 OpenAI 兼容端点，请填写任意非空值（如 `not-needed`）。
- **Database URL**：默认 `pg0` 使用容器内置的嵌入式 PostgreSQL，数据保存在安装目录的 `data` 目录；如需外部 PostgreSQL，请填写 PostgreSQL 14+ 且启用 pgvector 扩展的连接串。
- **访问地址**：安装完成后，通过 `http://服务器IP:9999/` 打开 Control Plane Web 控制台；API 基础地址为 `http://服务器IP:9999/hindsight`，Swagger 文档位于 `http://服务器IP:9999/hindsight/docs`，健康检查为 `http://服务器IP:9999/hindsight/health`。使用 SDK 或客户端接入时，请将 API 地址填写为带 `/hindsight` 前缀的地址。完整镜像内置本地嵌入与重排模型，建议至少分配 2 GB 内存。

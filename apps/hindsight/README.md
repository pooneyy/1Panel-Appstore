## 产品介绍

**Hindsight** 是一个开源的智能体长期记忆系统，通过 retain（保留）、recall（召回）、reflect（反思）三种核心操作，让 AI 智能体从交互中持续学习，而不仅仅是记住对话历史。

## 主要功能

- **长期记忆引擎**：支持 retain / recall / reflect 记忆操作，以及观察（observations）、心智模型（mental models）与记忆库（memory banks）。
- **事实提取与实体解析**：自动从对话与文档中提取事实、解析实体并维护时间关系。
- **25+ LLM 提供商**：支持 OpenAI、Anthropic、Gemini、DeepSeek、Groq、Ollama、LM Studio 等云端与本地模型。
- **Web 控制台与 API**：内置 Control Plane 管理界面与 REST API，通过 Nginx 网关在单一 HTTP 端口上提供：Web 控制台位于根路径 `/`，REST API 位于 `/hindsight` 子路径。
- **丰富集成**：提供多语言 SDK、MCP Server 以及主流智能体框架的集成。

## 配置说明

- **HTTP 端口**：唯一对外暴露的端口（默认 9999）。Nginx 将根路径转发到 Control Plane，将 `/hindsight/` 转发到 REST API；Hindsight 容器内部的 8888 与 9999 端口不对外暴露。
- **pgvector 数据库服务**：Hindsight 需要 PostgreSQL 14+ 且支持 pgvector 扩展。请先在 1Panel 应用商店安装并启动 `pgvector` 数据库应用（建议选择 PostgreSQL 16/17/18 版本，例如 `1.0.0-pg16`），再在安装 Hindsight 时选择该服务实例。
- **LLM**：Hindsight 使用外部 LLM 完成事实提取与回答生成，首次安装时请按所用服务填写，可参考[配置文档](https://hindsight.ai/oss/developer/configuration#llm-provider)。`LLM Base URL` 留空时将使用 [LLM Provider 默认的 Base URL](https://github.com/hindsightai/hindsight/blob/14fb5c5b0eb5cb9adf256fa2766f7d4327af6dac/hindsight-api-slim/hindsight_api/engine/providers/openai_compatible_llm.py#L1077-L1105)，提供商分 Global / China 提供服务，或接入第三方 OpenAI 兼容端点（如 Ollama、LM Studio 等）时，请填写该端点的 Base URL，同时 `LLM 提供商` 选择 `OpenAI (Chat Completions)`。
- **LLM API Key**：使用无需 API Key 的提供商（如 `ollama`）时可留空；若使用不校验密钥的 OpenAI 兼容端点，请填写任意非空值（如 `not-needed`）。
- **访问地址**：安装完成后，通过 `http://服务器IP:9999/` 打开 Control Plane Web 控制台；API 基础地址为 `http://服务器IP:9999/hindsight`，Swagger 文档位于 `http://服务器IP:9999/hindsight/docs`，健康检查为 `http://服务器IP:9999/hindsight/health`。使用 SDK 或客户端接入时，请将 API 地址填写为带 `/hindsight` 前缀的地址。完整镜像内置本地嵌入与重排模型，建议至少分配 2 GB 内存。

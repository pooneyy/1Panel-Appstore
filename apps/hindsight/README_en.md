## Introduction

**Hindsight** is an open-source agent memory system. Through three core operations — retain, recall, and reflect — it lets AI agents learn over time instead of merely remembering conversation history.

## Features

- **Long-Term Memory Engine**: Supports retain, recall, and reflect operations, along with observations, mental models, and memory banks.
- **Fact Extraction and Entity Resolution**: Automatically extracts facts from conversations and documents, resolves entities, and maintains temporal relationships.
- **25+ LLM Providers**: Works with hosted and local models including OpenAI, Anthropic, Gemini, DeepSeek, Groq, Ollama, and LM Studio.
- **Web Console and API**: Includes a built-in Control Plane web console and REST API, both exposed through a single HTTP port via the bundled Nginx gateway: the console is served at `/` and the API under `/hindsight`.
- **Rich Integrations**: Provides multi-language SDKs, an MCP server, and integrations for popular agent frameworks.

## Configuration

- **HTTP Port**: The single exposed port (default 9999). Nginx routes `/` to the Control Plane and `/hindsight/` to the REST API; the internal Hindsight ports 8888 and 9999 are not published.
- **pgvector Database Service**: Hindsight requires PostgreSQL 14+ with the pgvector extension. Install and start the `pgvector` database application in 1Panel first (PostgreSQL 16/17/18 is recommended, e.g. `1.0.0-pg16`), then select that service instance when installing Hindsight. 1Panel creates the database and user configured below on the selected instance, and that user has the privileges needed to create extensions such as `vector`. Hindsight creates the extension and runs database migrations automatically on first start, so no manual initialization is required.
- **LLM Provider / LLM API Key / LLM Model**: Hindsight uses an external LLM for fact extraction and answer generation; set these according to the service you use. The defaults (`openai` / `gpt-6-luna`) show an OpenAI setup. See the [configuration docs](https://hindsight.ai/oss/developer/configuration) for `anthropic`, `gemini`, `deepseek`, `groq`, `ollama`, `lmstudio`, and other providers.
- **LLM Base URL**: Set this for Ollama, LM Studio, or a custom OpenAI-compatible endpoint. The container maps `host.docker.internal` to the host, e.g. `http://host.docker.internal:11434/v1`.
- **LLM API Key**: Leave empty for providers that do not require a key (such as `ollama`); when using an OpenAI-compatible endpoint that does not validate keys, set any non-empty value (e.g. `not-needed`).
- **Access**: Open the Control Plane web console at `http://<server-ip>:9999/`. The API base URL is `http://<server-ip>:9999/hindsight`, with Swagger docs at `http://<server-ip>:9999/hindsight/docs` and the health endpoint at `http://<server-ip>:9999/hindsight/health`. When configuring an SDK or client, use the API URL including the `/hindsight` prefix. The full image bundles local embedding and reranker models; 2 GB RAM or more is recommended.

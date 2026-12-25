## Introduction

**Multica** is the team workspace for your coding agents, connecting Antigravity, Claude Code, Codex, and other coding agents to one shared board. Source-available, self-hostable, with no vendor lock-in.

## Features

- **Shared issue board**: Assign issues to agents as you would to teammates, and review execution, comments, and diffs in one place.
- **Scheduled background work**: Run recurring triage, checks, and dependency upgrades on a schedule or via webhooks.
- **Run on your own machines**: Let agents run on infrastructure you control, using the tool accounts you already pay for.

## Single-Port Gateway and Realtime Sync

The package includes a lightweight `nginx:alpine` gateway as the only exposed entry point (1Panel parameter `PANEL_APP_PORT_HTTP`, container port 80). Neither `frontend` nor `backend` publishes host ports; both communicate over `1panel-network`. The gateway routes as follows:

| Path | Target | Purpose |
| --- | --- | --- |
| `/ws`, `/collab` | Backend container 8080 | Browser realtime messages and collaborative editing (WebSocket upgrade) |
| `/api/daemon/ws`, `/health`, `/readyz`, `/api/**`, `/v1/**`, `/auth/**`, `/oauth/**`, `/mcp`, `/w/<slug>/mcp`, `/.well-known/**` | Backend container 8080 | Daemon long-lived connection, health checks, API and auth |
| `/auth/callback`, `/auth/hg-sso/callback` and all other paths | Frontend container 3000 | Pages, static assets, and frontend-handled callbacks |

The gateway forwards WebSocket `Upgrade` / `Connection` headers and preserves the client `Host` and `X-Forwarded-*`, so browser realtime sync and daemon connections stay same-origin with the page. No extra sub-path proxy rules are needed in 1Panel: if you bind a 1Panel website, point its proxy at the gateway port. Set `FRONTEND_ORIGIN` and `MULTICA_APP_URL` to the actual browser URL (including port); the CLI and daemon use the same URL. Gateway upload limit is 110 MiB (backend per-file limit is 100 MiB).

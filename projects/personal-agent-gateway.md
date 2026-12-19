# 🛰️ Personal Agent Gateway

> A personal AI agent stack I run for myself, reached from Telegram. Private repositories, so no links.

---

## Overview

| Field | Value |
|-------|-------|
| **Type** | Personal agent stack |
| **Team** | One person |
| **Status** | Running (phases 1 and 2) |

---

## How it flows

```
Telegram message
  │
  └── Cloudflare Workers gateway (two tiers)
        ├── Llama on Groq
        └── heavy worker: Flask on Render
```

---

## Stack by layer

| Layer | Tool | Role |
|-------|------|------|
| Entry | Telegram bot | Where I talk to it |
| Gateway | Cloudflare Workers | Two-tier routing |
| Inference | Groq (Llama) | Model calls |
| Heavy work | Render (Flask) | Heavy-worker jobs |
| Secrets | Private agent-vault repository, token rotation tooling | Credentials and their rotation |

---

## Rules

- Claude stays in interactive Claude Code and claude.ai. Any automated path uses Codex or free local models instead.

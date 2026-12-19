# 🎲 Game of Options

> An options-trading education game at [gameofoptions.com](https://gameofoptions.com), built and run by one person with coding agents.
> This page is about how it is run, not about trading.

---

## Overview

| Field | Value |
|-------|-------|
| **Type** | Consumer web product, multilingual (seven languages, including right-to-left Hebrew) |
| **Team** | One person, plus coding agents |
| **VCS** | GitHub, trunk-based, every change through a pull request |
| **Agent workflow** | [Shnitzel mode](https://github.com/amitrintzler/shnitzel-mode) on [pstack](../domains/ai-llm.md#pstack-poteto-mode) |
| **Status** | Live |

---

## How the work flows

```
Jira backlog (label: ready-for-dev)
  │
  └── scheduled agent pickup, a few times a day
        ├── at most 2 items per run, at most 3 open at once
        ├── one branch and one pull request per Jira key
        └── GitHub Actions checks + automated AI review
              ├── bug fix, all checks green  → merges on its own
              └── feature                    → waits for my review
                    │
                    └── scheduled production deploy, twice a day
```

The rule that makes this safe: agents may merge only what is small, labelled as a bug and fully green. Everything that changes what a user sees waits for a human.

---

## Daily content pipeline

| Step | What happens |
|------|--------------|
| Market events | A scheduled job turns the day's market events into a short brief and lesson stories |
| Story pictures | An image model draws each page; a vision model checks every page and asks for up to two redraws |
| Video and podcast | Daily episodes made in NotebookLM and published to the site's YouTube channel |

---

## Watching it without watching it

Scheduled, read-only agent runs look at the live site and post only when something is new:

- a media and site check twice a day: missing pictures, broken videos, briefs that did not publish
- a daily security check of the live site
- a cost guard that speaks only when a threshold is crossed

Read-only is deliberate. A check that can fix things can also break them at 3 a.m. Fixes go through the same pull request flow as everything else.

---

## Stack by layer

| Layer | Tool | Role |
|-------|------|------|
| Hosting and functions | [Netlify](../domains/product-platform.md#netlify) | The site and its server functions |
| Database | [Netlify DB](../domains/product-platform.md#netlify-db) | Postgres for the site (Neon before November 2026) |
| Chat access | [MCP server with its own OAuth](../domains/product-platform.md#model-context-protocol-server-with-its-own-oauth) | The site's services inside ChatGPT, Claude and other MCP clients, with in-chat widgets |
| Domain, DNS, media storage | [Cloudflare (DNS, R2)](../domains/product-platform.md#cloudflare-dns-r2) | Domain, DNS and story media |
| Sign-in | [Auth0](../domains/product-platform.md#auth0) | Google login |
| CI | [GitHub Actions](../domains/cicd-devops.md#github-actions) | Checks, end-to-end tests, scheduled jobs |
| Backlog | [Jira](../domains/product-platform.md#jira) | One queue that both I and the agents read |
| Agent workflow | [Shnitzel mode](../domains/ai-llm.md#shnitzel-mode) | Effort follows risk; tokens are measured per feature |

---

## Lessons

**Build minutes and deploy credits are a budget, not a utility.** Deploying on every merge ran out the hosting provider's monthly build credits days before the cycle reset, and end-to-end runs used most of the free Actions minutes. Production deploys now run on a schedule twice a day, and a cost guard speaks up when a threshold is crossed.

**Image models write text into pictures.** Book titles, shop signs and prices came out garbled. The fix was two parts: prompts that ask for no text at all, and a vision check on every page with a bounded number of redraws, so a bad picture is replaced rather than hidden.

**Never make a human the bottleneck for routine approvals.** Picture approval first waited on me, and stories waited with it. The vision check replaced that step, and my review is now reserved for changes that need judgment.

**Absence of data is not success.** Two days of daily briefs failed to publish, and nothing failed loudly. The scheduled site check caught it because it looks for what should be there, not only for errors.

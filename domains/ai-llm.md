# 🤖 AI / LLM Tooling

> Code generation, autonomous agents, PR review, observability, orchestration, and the agent workflow I run on top of them.

---

## Tools

---

### Claude Code

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [claude.ai/code](https://claude.ai/code) |
| **Projects** | [Multi-cloud SaaS Platform](../projects/gcp-saas-platform.md), [Game of Options](../projects/game-of-options.md), [PlugScout](../projects/plugscout.md), [Shnitzel mode](https://github.com/amitrintzler/shnitzel-mode) |

**Why:** Best agentic coding tool available. Multi-file edits, MCP-aware, understands large codebases via context window. Highest ROI on complex tasks: spec-to-code, refactors, architecture scaffolding.

**My Pattern:**
- Feed OpenAPI / proto specs as input → generate service skeletons
- Use with `CLAUDE.md` in repo root to inject project conventions
- Combine with MCP servers for GitHub, GCP, and internal tools
- Sessions everywhere: cloud sessions, local sessions on my Mac, and Remote Control between them, all through [Shnitzel mode](#shnitzel-mode)
- Long-lived sessions in tmux on a remote VM over VS Code Remote-SSH, so work survives a closed laptop
- Scheduled, non-interactive runs of the Claude Code CLI from macOS launchd, such as a daily brief written before I wake up
- Fan-out subagents with a critic loop for visual work: workers build in parallel, a reviewer agent checks screenshots and sends work back

**CLAUDE.md template (repo root):**
```markdown
# Project Context for Claude Code

## Stack
- Language: Go / TypeScript
- Platform: GCP (GKE Autopilot + Cloud Run)
- IaC: OpenTofu
- DB migrations: expand-contract pattern

## Conventions
- All PRs require unit + integration tests
- Use Workload Identity Federation — no static credentials
- Secrets via Secret Manager CSI driver only
- Follow trunk-based development — no long-lived branches
```

**Gotchas:**
- Context window has limits on very large monorepos — structure your CLAUDE.md to guide scope
- Don't use for security-sensitive code without human review gate

---

### Codex CLI

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [github.com/openai/codex](https://github.com/openai/codex) |
| **Projects** | [Shnitzel mode](https://github.com/amitrintzler/shnitzel-mode) |

**Why:** A second agent runtime next to Claude Code. Shnitzel installs into it as a plugin with the same admission rules, which is how I keep my workflow from depending on one vendor. It is also the fallback for any automated path where Claude stays interactive only.

**My Pattern:**
- Long-lived sessions in tmux on a remote VM, reached over VS Code Remote-SSH, side by side with Claude Code.
- `codex plugin marketplace add amitrintzler/shnitzel-mode` for the skills; `./install.sh --apply codex` from a checkout adds the admission block to `AGENTS.md` and the locked engine.

**Gotchas:**
- Codex does not hand token usage to a hook, so Shnitzel's per-feature cost ledger covers Claude Code only.

---

### Cursor

| Field | Value |
|-------|-------|
| **Radar** | 🟡 Trial |
| **Status** | Exploring |
| **Website** | [cursor.com](https://cursor.com) |
| **Projects** | [Shnitzel mode](https://github.com/amitrintzler/shnitzel-mode) |

**Why:** pstack itself is published as a Cursor plugin, so Cursor is its native home. Shnitzel links in next to it as a local Cursor plugin with an always-applied admission rule.

**Gotchas:**
- The Shnitzel integration is built and validated, but a live Cursor session has not been tested yet.

---

### Karpathy Skills

| Field | Value |
|-------|-------|
| **Radar** | 🟡 Trial |
| **Status** | Exploring |
| **Licence** | MIT |
| **Website** | [github.com/forrestchang/andrej-karpathy-skills](https://github.com/forrestchang/andrej-karpathy-skills) |
| **Projects** | [Multi-cloud SaaS Platform](../projects/gcp-saas-platform.md) |

**Why Evaluating:** Small, opinionated `CLAUDE.md` that codifies Andrej Karpathy's observations about common LLM coding failure modes into four rules — **Think Before Coding**, **Simplicity First**, **Surgical Changes**, **Goal-Driven Execution**. Installable as a Claude Code plugin or dropped straight into a repo. Low-cost way to reduce over-engineering and unrequested refactors in agentic edits. Pairs cleanly with [Claude Code](#claude-code).

**The Four Rules (at a glance):**

| Rule | What it enforces |
|------|------------------|
| 1. Think Before Coding | State assumptions, surface ambiguity, ask before picking an interpretation |
| 2. Simplicity First | No speculative abstractions, no unrequested flexibility, no error handling for impossible cases |
| 3. Surgical Changes | Edit only what the task requires; don't "improve" adjacent code or delete pre-existing dead code |
| 4. Goal-Driven Execution | Turn tasks into verifiable success criteria and loop until they pass (tests, checks) |

**My Pattern:**
- Use as a **baseline** `CLAUDE.md` on greenfield repos, then append project-specific conventions below it (stack, IaC, DB migration rules, etc.)
- On existing repos with a curated `CLAUDE.md`, cherry-pick rules 3 (Surgical) and 4 (Goal-Driven) — the biggest wins in agentic PRs
- Install as a plugin for **personal/exploratory repos** where pinning a file isn't worth it

**Install — Option A: Claude Code plugin (reusable across repos):**
```bash
# Inside a Claude Code session
/plugin marketplace add forrestchang/andrej-karpathy-skills
/plugin install andrej-karpathy-skills@karpathy-skills
```

**Install — Option B: drop into a new repo:**
```bash
# From repo root
curl -o CLAUDE.md https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md
```

**Install — Option C: append to an existing CLAUDE.md:**
```bash
echo "" >> CLAUDE.md
curl https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md >> CLAUDE.md
```

**Example — Goal-Driven rewrites in practice:**

The skill reframes vague asks into verifiable loops. Instead of:

> "Add validation to the signup endpoint."

…Claude is nudged to plan as:

```
1. Write failing tests for invalid inputs (empty email, bad format, weak password) → verify: tests fail
2. Add validator on POST /signup → verify: tests pass
3. Run full test suite → verify: no regressions
```

**Example — composing with our stack:**

```markdown
<!-- CLAUDE.md (repo root) -->

# (Contents of karpathy-skills CLAUDE.md pasted above this line)

---

## Project-Specific Guidelines

## Stack
- Language: Go / TypeScript
- Platform: GCP (GKE Autopilot + Cloud Run)
- IaC: OpenTofu
- DB migrations: expand-contract pattern

## Conventions
- All PRs require unit + integration tests
- Use Workload Identity Federation — no static credentials
- Secrets via Secret Manager CSI driver only
- Follow trunk-based development — no long-lived branches
```

**Gotchas:**
- The guidelines "bias toward caution over speed" (stated in the upstream README) — for trivial one-line fixes they can over-trigger clarifying questions. Tell Claude to skip Rule 1 for trivial tasks when needed.
- Rule 3 (Surgical Changes) conflicts with `simplify` / cleanup-style skills that *want* to touch adjacent code. Don't load both at once — pick per task.
- Upstream file is a living doc; pin a commit SHA in the `curl` URL if you need reproducible onboarding across a team.
- Plugin install path (`@karpathy-skills`) is the marketplace slug, not a version — there's no semver yet. Re-install to pick up updates.

**Alternatives Considered:**

| Tool | Why I didn't choose it (yet) |
|------|------------------------------|
| Hand-rolled `CLAUDE.md` | What I use today — Karpathy Skills is a structured baseline on top of it, not a replacement |
| Anthropic "Claude best practices" docs | More general; Karpathy Skills is tighter and enforcement-oriented |
| Cursor Rules / `.cursorrules` | IDE-specific; Karpathy Skills is tool-agnostic Markdown |

---

## Agent workflow

---

### pstack (poteto-mode)

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Licence** | MIT |
| **Website** | [cursor/plugins: pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan; cross-runtime port [michael-denyer/pstack-claude](https://github.com/michael-denyer/pstack-claude) |
| **Projects** | [Shnitzel mode](https://github.com/amitrintzler/shnitzel-mode) |

**Why:** A complete engineering workflow for coding agents, entered through `poteto-mode`: product and design documents, review panels with named roles, verification before handoff. It is the most disciplined agent workflow I have used, and it names model roles rather than vendors, so it survives runtime and model changes.

**My Pattern:**
- Run it through [Shnitzel mode](#shnitzel-mode), which keeps the full workflow for work that needs it and skips it for work that does not.
- Pin the engine to an exact port release and update it deliberately, never on whatever is newest that morning.
- Set reachable models per runtime once (`setup-pstack`), so its roles stop using upstream's defaults.

**Gotchas:**
- The name is poteto, Lauren Tan's handle. "Potato mode" does not exist and searching for it wastes an afternoon.
- Used directly, every request enters the full router. A one-line fix does not need a PRD, and it costs tokens as if it did.

---

### Shnitzel mode

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Licence** | MIT |
| **Website** | [amitrintzler/shnitzel-mode](https://github.com/amitrintzler/shnitzel-mode) (my own) |
| **Projects** | [Game of Options](../projects/game-of-options.md) |

**Why:** My overlay on pstack. It matches effort to risk (direct, focused, standard, deep), loads two entry skills by default instead of the whole catalogue, and records tokens and estimated cost per feature and per effort tier, so I can see where agent time goes.

**My Pattern:**
- Install from its own repository: `claude plugin marketplace add amitrintzler/shnitzel-mode`, then `claude plugin install shnitzel-mode@shnitzel-mode` and `setup-shnitzel-mode`.
- Same admission rules in Claude Code, Codex, Gemini CLI, Cursor, Cowork and local models.
- Read-only collectors gather state as JSON before a model judges it; scheduled runs never post.

**Gotchas:**
- Token cost is measured only in Claude Code; the other runtimes do not hand usage to a hook.
- Hard budgets stop before execution when the runtime cannot enforce them. It does not pretend to cap what it cannot see.

---

### orchkit

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready (v1.0.0, private) |
| **Licence** | Private |

**Why:** My local orchestration harness for Claude Code, built before Shnitzel: 16 agent personas, slash-command skills, and hooks, including a SubagentStop gate that checks a subagent's result before the parent accepts it.

**My Pattern:**
- Interactive connection graphs mark which practices are established and which are still unproven, so a new pattern does not get the same trust as an old one.

---

## Evaluated, not adopted

| What | Compared | Where I landed |
|------|----------|----------------|
| Agent frameworks | CrewAI, OpenHands, n8n, Dify, Flowise, Langflow, Claude Code worktrees | Start with Claude Code's own primitives (subagents, hooks, skills, worktrees) before adding a framework |
| Local agent runtime | Hermes (Nous Research) in a hardened Docker container | Explored locally in a hardened Docker setup |


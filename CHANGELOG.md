# Changelog

This file records changes to the repository itself. Shnitzel mode's changelog is in [its own repository](https://github.com/amitrintzler/shnitzel-mode/blob/HEAD/CHANGELOG.md).

## 2026-12-19

Content refresh of the radar, the first since April. Added a PlugScout project page with the security workflows it runs in public; CodeQL, GitHub Dependency Review and Syft SBOM to Code Quality & Security; Codex CLI and Cursor to AI / LLM as Trial; and a new domain, Running a product on my own (Netlify, Cloudflare, Auth0, Jira), from how Game of Options is run. GitHub Actions now notes release automation and schedules. Entries link to the projects that use them. The platform project page is now multi-cloud (AWS and GCP primary, with Azure, OpenStack, OpenShift and Oracle Cloud) with the team at 10, and the front page says the same.

Removed tools that are no longer part of the stack: LangGraph, LangSmith, Braintrust, Flux v2, Cloud Build, Terragrunt, Atlas, Binary Authorization and Renovate (all Trial since April), and GitHub Copilot and CodeRabbit. They are gone from the domains, the radar, the front page and the platform page, not moved to Hold.

Filled in the stack from how I actually work: Claude Code patterns (cloud, Mac and Remote Control sessions, tmux over Remote-SSH, scheduled launchd runs, fan-out subagents with a critic), Codex CLI to Adopt, orchkit, and the agent frameworks I compared but did not adopt. Game of Options gains Netlify DB, its MCP server with its own OAuth, NotebookLM and Veo entries. A personal agent gateway page (Cloudflare Workers, Groq, Render) and a note on evaluating GitOps beyond Kubernetes were added.

Removed leftovers: the empty `frontend-ui.md` scaffold, two auto-generated briefs from April in `docs/briefs/`, and a March design spec in `docs/superpowers/`. The HyperFrames samples stay.


Removed the copy of Shnitzel mode under `modes/shnitzel-mode/`. Shnitzel is maintained only in [amitrintzler/shnitzel-mode](https://github.com/amitrintzler/shnitzel-mode) now; the folder keeps a short README that points there, and the full copy stays in git history. The routing animation and actor step-through moved there too, to `docs/visuals/`.

The Claude Code marketplace entry stays, without a version number, so existing `shnitzel-mode@my-stack` installs keep updating from the new repository. The Codex and Cursor marketplace files were removed, since they pointed at the deleted copy; those runtimes install from the new repository.

`scripts/check-all.sh` now runs repository checks (JSON, shell syntax, relative links, home paths) instead of per-mode checks, and CI runs it plus strict validation of the marketplace. `CONTRIBUTING.md` and `docs/agent-modes.md` point Shnitzel contributions and installs to the new repository.

## 2026-12-05

Rewrote the root README as the front page of the repository: Shnitzel mode first, with what it does, a two-line install and clear credit to Lauren Tan's pstack and the pstack-claude port, then the working principles behind it, the other projects, and the tech radar. Version numbers moved out of the root README into the mode changelog, so a release no longer needs to edit it.

Added an Agent workflow section to the radar with pstack (poteto-mode) and Shnitzel mode, and a Game of Options page under `projects/` describing how a one-person product is run with coding agents.

Corrected the attribution line in the article and the social post: they said no pstack content was copied, which stopped being true when Shnitzel began building a derived engine. They now match NOTICE.

Fixed the mode guide: install from `amitrintzler/my-stack` rather than a placeholder path, and no stale version number.

## 2026-08-26

Restructured as a multi-mode repository. The kit that was a standalone tree is now `modes/shnitzel-mode/`, installable on its own or through the root marketplace file, which leaves room for a second mode without reshaping anything.

Added a root README aimed at someone arriving with no context, a contributing guide covering how to add a mode, `scripts/check-all.sh` to validate every mode with one command, and CI that runs it alongside two behavioural checks.

The article moved to `article/` with all nine figures rendered as images, plus square cards for sharing.

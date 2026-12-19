# 🔎 PlugScout

> An open-source CLI that finds AI plugins, Skills and MCP servers in one catalog and checks their risk before anything is installed.
> Repository: [amitrintzler/plugscout](https://github.com/amitrintzler/plugscout) · npm: `@shnitzel/plugscout`

---

## Overview

| Field | Value |
|-------|-------|
| **Type** | Open-source CLI (Node.js 20+) |
| **Licence** | MIT |
| **Team** | One person, plus coding agents |
| **Distribution** | npm (`npx @shnitzel/plugscout`), GitHub Releases |
| **Status** | Live |

---

## What it does

- One searchable catalog of Claude plugins and connectors, Copilot, Cursor and Gemini extensions, Skills and MCP servers.
- Trust-first ranking, with live checks against the OSV vulnerability database, npm deprecations, the VS Code Marketplace and GitHub repository health.
- Install gates from a whitelist and a quarantine list, so nothing is installed until it passes policy and you review it.
- Runs as an MCP tool inside Cursor, Gemini CLI, Claude Desktop and other clients.

---

## How the repository keeps itself safe

Every check below is a public GitHub Actions workflow in the repository.

| Workflow | Tool | When |
|----------|------|------|
| CI | Node tests and build | Every push and pull request |
| Secrets scan | [Gitleaks](../domains/code-quality-security.md#gitleaks) | Every push and pull request |
| Dependency review | [GitHub Dependency Review](../domains/code-quality-security.md#github-dependency-review) | Pull requests; fails on high-severity runtime dependencies |
| Code scanning | [CodeQL](../domains/code-quality-security.md#codeql) (JavaScript/TypeScript) | Weekly and on change |
| SBOM and image scan | [Syft SBOM](../domains/code-quality-security.md#syft-sbom) + [Trivy](../domains/code-quality-security.md#trivy), results to the Security tab as SARIF | On change |
| Daily security | Re-verifies the whitelist against live sources | Daily |
| Catalog sync | Refreshes every ecosystem's catalog | Daily |

---

## Stack by layer

| Layer | Tool | Role |
|-------|------|------|
| Runtime | Node.js 20+ | CLI and MCP tool |
| Vulnerability data | OSV.dev | Known vulnerabilities per package |
| CI and schedules | [GitHub Actions](../domains/cicd-devops.md#github-actions) | Checks, security scans, daily catalog sync |
| Agent workflow | [Shnitzel mode](https://github.com/amitrintzler/shnitzel-mode) | How the code itself is written |

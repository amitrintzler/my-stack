# my-stack

**How I run platform engineering with coding agents: the agent mode I use every day, the tools I trust, and the ones I dropped.**

I'm Amit Rintzler, a platform engineering manager. My day job is multi-tenant SaaS platforms across clouds, mostly AWS and GCP this year, alongside Azure, OpenStack, OpenShift and Oracle Cloud (Kubernetes, Kafka, Databricks, GitHub Actions, trunk-based development), with a global team of 10 engineers. After hours I build with agents: open-source tools and a production site I run on my own. This repository is where the methods from both end up, in a form you can install or copy.

[![check](https://github.com/amitrintzler/my-stack/actions/workflows/ci.yml/badge.svg)](https://github.com/amitrintzler/my-stack/actions/workflows/ci.yml)
![MIT](https://img.shields.io/badge/licence-MIT-blue)
![runtimes](https://img.shields.io/badge/runtimes-Claude%20Code%20%C2%B7%20Codex%20%C2%B7%20Gemini%20CLI%20%C2%B7%20Cursor%20%C2%B7%20local-555)

---

## Shnitzel mode

[Shnitzel](https://github.com/amitrintzler/shnitzel-mode) is an effort-aware overlay on **pstack** and its entry command **poteto-mode**, written by [Lauren Tan](https://github.com/poteto). pstack gives an agent a full engineering workflow: PRDs, designs, review panels, verification. Shnitzel decides how much of that a request actually needs.

| You ask for | Shnitzel does |
| --- | --- |
| A question, a status, some text | Answers directly, with evidence when it matters |
| A clear, bounded, reversible change | One agent, a targeted check, no PRD and no review panel |
| A normal feature | The relevant pstack workflow, with its required review |
| Architecture, migration, production risk | The deep path, with staged verification |

Before it writes code it offers the real alternatives in at most 120 words and waits for a choice. Risk outranks diff size, and no tier skips a required correctness check.

It is built to be **careful with tokens**. Only two entry skills load by default; everything else loads when a request needs it. Every Claude Code turn is recorded locally with its feature, effort tier, tokens and estimated cost, so you can see what each kind of work really costs (`bin/shnitzel-cost`, `bin/shnitzel-trace`). Prompts, code and tool output are never stored.

### Install

Shnitzel now lives in its own repository, [amitrintzler/shnitzel-mode](https://github.com/amitrintzler/shnitzel-mode), with its releases. In Claude Code:

```bash
claude plugin marketplace add amitrintzler/shnitzel-mode
claude plugin install shnitzel-mode@shnitzel-mode
```

If you installed it earlier as `shnitzel-mode@my-stack`, that keeps working: this repository's marketplace entry installs from the same place.

Then run `setup-shnitzel-mode` in your runtime. Codex, Gemini CLI, Cursor, Cowork and local models are covered in the [mode README](https://github.com/amitrintzler/shnitzel-mode#readme) and the [runtime adapters](https://github.com/amitrintzler/shnitzel-mode/blob/HEAD/docs/runtimes.md). On a Mac, the [Mac guide](https://github.com/amitrintzler/shnitzel-mode/blob/HEAD/docs/mac-setup.md) takes you from install to your first cost report.

### Read more

- [Architecture](https://github.com/amitrintzler/shnitzel-mode/blob/HEAD/docs/architecture.md): how it layers on pstack, what loads when, the engine lock.
- [What is verified, and what is not](https://github.com/amitrintzler/shnitzel-mode/blob/HEAD/docs/acceptance.md): contract tests do not prove that a model follows a skill, so behavioural runs and token comparisons are recorded separately, failures included.
- [Animated workflow](https://github.com/amitrintzler/shnitzel-mode/blob/HEAD/docs/visuals/shnitzel-animation.html) and [actor step-through](https://github.com/amitrintzler/shnitzel-mode/blob/HEAD/docs/visuals/shnitzel-actors.html): both simulate routing; neither monitors live agents.
- [Changelog](https://github.com/amitrintzler/shnitzel-mode/blob/HEAD/CHANGELOG.md) for the current version and the pinned engine.

### Credit

pstack and poteto-mode are by Lauren Tan, published in [cursor/plugins](https://github.com/cursor/plugins/tree/main/pstack) under MIT. The cross-runtime port is [michael-denyer/pstack-claude](https://github.com/michael-denyer/pstack-claude), also MIT. Shnitzel builds a pinned local engine from their exact released sources, adapts it, and keeps their licences and notices. It is an overlay, not a fork: upstream updates arrive with one command and are validated before they replace anything. Details are in [NOTICE](https://github.com/amitrintzler/shnitzel-mode/blob/HEAD/NOTICE.md).

---

## How I work with agents

These are the rules I keep relearning. Each one is in Shnitzel because something broke without it.

1. **Effort follows risk, not size.** A one-line change to a production auth path gets more care than a 300-line refactor of a test helper.
2. **Separate gathering from judgment.** Querying is not reasoning. Collectors are read-only shell scripts that emit JSON; the model reads the output. They cost nothing, they are reproducible and they cannot write back.
3. **Absence of data is never a value.** A missing field is not zero failures, an unparseable date is not a very old date, and a missing binary is not an empty string. A report must tell "nothing is wrong" apart from "I could not look". All three of those shipped silently in the first version.
4. **Name roles, not vendors.** No instruction file holds a model name. One mapping file, and the work survives every deprecation and runtime switch.
5. **Write the stop list as effects, not commands.** "No git push" does not stop a connected server from opening a pull request. Scope the token instead of trusting the prose.
6. **Knowledge has one home, and earns its scope.** A lesson starts in one project and moves up to the repository, then to global, only when a second case proves it.
7. **Measure what each feature costs.** Tokens per feature and per effort tier, measured rather than guessed, so effort goes where it pays.

The long version, with the three defects a review found before a user did, is [the article](article/index.html).

---

## What else I build

| Project | What it is |
| --- | --- |
| [PlugScout](https://github.com/amitrintzler/plugscout) | An open-source CLI that finds Claude plugins, Skills, Copilot extensions and MCP servers in one place, risk-scores them with OSV.dev, and installs nothing until you review it. `npx @shnitzel/plugscout` · [How it keeps itself safe](projects/plugscout.md) |
| [Game of Options](https://gameofoptions.com) | An options-trading education game, multilingual, that I build and run on my own with coding agents: product, infrastructure, CI/CD and a daily AI content pipeline. [How it is run](projects/game-of-options.md). |

---

## Tech radar

The tools I have used in production, the ones I am evaluating, and the ones I put on hold, with the reasons and the gotchas. Full lists: [Adopt](radar/adopt.md) · [Trial](radar/trial.md) · [Hold](radar/hold.md).

| Domain | 🟢 Adopt | 🟡 Trial | 🔴 Hold |
|--------|----------|---------|--------|
| **Agent workflow** | pstack (poteto-mode), Shnitzel mode, orchkit | Karpathy Skills | |
| **AI / LLM** | Claude Code, Codex CLI | Cursor | |
| **CI/CD** | GitHub Actions, Google Cloud Deploy | | Jenkins |
| **GCP Infra** | GKE Autopilot, Cloud Run, OpenTofu, Secret Manager | | Terraform, SA key files, VPC Connector |
| **Code Quality & Security** | Semgrep, Trivy, Checkov, Gitleaks, CodeQL, Dependency Review, Syft SBOM | | SonarQube |
| **Product platform** | Netlify, Netlify DB, MCP server with OAuth, Cloudflare (DNS, R2), Auth0, Jira, NotebookLM, Veo and Google Flow | | |
| **Video / Media** | FFmpeg, PyAV, MoviePy, Manim CE, Motion Canvas, Three.js, fluent-ffmpeg, D3.js, Anime.js, PixiJS, Video.js | Plyr, Shaka, MediaPipe, Revideo, HyperFrames, Skia-Python, GStreamer, Vispy, Movis, Matplotlib Animation, Lottie, p5.js, Rive, Editly | Remotion, LibOpenShot, ProjectM, Pytoon |

| Domain | File | Tools |
|--------|------|-------|
| AI / LLM and agent workflow | [domains/ai-llm.md](domains/ai-llm.md) | 7 |
| CI/CD & DevOps | [domains/cicd-devops.md](domains/cicd-devops.md) | 2 |
| GCP Infrastructure | [domains/gcp-infra.md](domains/gcp-infra.md) | 4 |
| Code Quality & Security | [domains/code-quality-security.md](domains/code-quality-security.md) | 7 |
| Running a product on my own | [domains/product-platform.md](domains/product-platform.md) | 8 |
| Video & Media | [domains/video-media.md](domains/video-media.md) | 29 |
| Frontend & UI _(scaffolding)_ | [frontend-ui.md](frontend-ui.md) | 7 |

Reference architectures: [Multi-cloud SaaS platform](projects/gcp-saas-platform.md) · [Game of Options](projects/game-of-options.md) · [PlugScout](projects/plugscout.md) · [Personal agent gateway](projects/personal-agent-gateway.md) · [Programmatic video tools](projects/programmatic-video-tools.md)

🟢 **Adopt**: proven in my context, my default. 🟡 **Trial**: promising, being evaluated. 🔴 **Hold**: avoid for new work, for the reason given. To add a tool, use [TEMPLATE.md](TEMPLATE.md).

---

## Repository map

```
domains/  radar/       the tech radar: one entry per tool, with the reasons
projects/              reference architectures the radar comes from
article/               the write-up of building Shnitzel's first version, with figures and social cards
.claude-plugin/        a marketplace entry that installs Shnitzel from its own repository
scripts/check-all.sh   repository checks; CI runs it on every push
```

Shnitzel's code, docs and releases are in [amitrintzler/shnitzel-mode](https://github.com/amitrintzler/shnitzel-mode).

Contributions are welcome, especially new radar entries. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Contact

Talks, questions and conversations about platform engineering and agent workflows are welcome. Open an [issue](https://github.com/amitrintzler/my-stack/issues), or find me on [LinkedIn](https://www.linkedin.com/in/amit-rintzler-94444535/).

MIT. See [LICENSE](LICENSE). Shnitzel's upstream attribution is in [NOTICE](https://github.com/amitrintzler/shnitzel-mode/blob/HEAD/NOTICE.md).

# 🚀 Running a Product on My Own

> Hosting, data, sign-in, MCP access, backlog and media for products run by one person with coding agents, mostly from [Game of Options](../projects/game-of-options.md).

---

## Tools

---

### Netlify

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [netlify.com](https://www.netlify.com) |
| **Projects** | [Game of Options](../projects/game-of-options.md) |

**Why:** Hosts the site and its server functions with no servers to run, and deploys from Git, so an agent's merged pull request is all it takes to ship.

**My Pattern:**
- Server code runs as Netlify Functions.
- Production deploys run on a schedule, twice a day (morning and evening), not on every merge.
- A cost guard speaks up when usage crosses a threshold.

**Gotchas:**
- Build minutes and deploy credits are a budget, not a utility. Deploying on every merge ran out the monthly build credits days before the cycle reset.

**Alternatives Considered:** Vercel and Cloudflare Workers, compared mainly on pricing and billing model.

---

### Netlify DB

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [netlify.com](https://www.netlify.com) |
| **Projects** | [Game of Options](../projects/game-of-options.md) |

**Why:** The site's Postgres database since November 2026, on the same platform as the functions that use it. Before that it was a separate Neon Postgres project.

---

### Model Context Protocol server, with its own OAuth

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [modelcontextprotocol.io](https://modelcontextprotocol.io) |
| **Projects** | [Game of Options](../projects/game-of-options.md) |

**Why:** People can use the site's services from inside ChatGPT, Claude and other MCP clients, not only on the website.

**My Pattern:**
- One `/mcp` endpoint served by the site itself.
- Its own OAuth 2.1 authorization server: PKCE with S256, dynamic client registration and client ID metadata documents, so a new chat client can connect without a manual setup.
- MCP Apps (`ui://` resources) render in-chat widgets that look like the site.

---

### Cloudflare (DNS, R2)

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [cloudflare.com](https://www.cloudflare.com) |
| **Projects** | [Game of Options](../projects/game-of-options.md) |

**Why:** One place for the domain, its DNS and the media storage. R2 holds the story pictures and media, separate from the site's deploys.

**My Pattern:**
- Domain registered and DNS hosted at Cloudflare, pointing at the Netlify site.
- Story media in R2, so a picture redraw never needs a site deploy.

---

### Auth0

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [auth0.com](https://auth0.com) |
| **Projects** | [Game of Options](../projects/game-of-options.md) |

**Why:** Google login without building or storing credentials myself.

---

### Jira

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [atlassian.com/software/jira](https://www.atlassian.com/software/jira) |
| **Projects** | [Game of Options](../projects/game-of-options.md) |

**Why:** One backlog that both I and the agents read. Items labelled ready for development are picked up by a scheduled agent run, one branch and one pull request per Jira key.

**My Pattern:**
- At most two items per run and three open at once, so review never falls behind.
- Agent pickup runs as a scheduled routine.
- Bug fixes that pass every check merge on their own; features wait for my review.

---

### NotebookLM to YouTube

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [notebooklm.google](https://notebooklm.google) |
| **Projects** | [Game of Options](../projects/game-of-options.md) |

**Why:** A daily video and podcast from the day's lesson material, published to the site's YouTube channel, with no editing work of my own.

---

### Veo and Google Flow

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [labs.google/flow](https://labs.google/flow) |
| **Projects** | [PlugScout](../projects/plugscout.md) |

**Why:** Generated promo video without a video team: the cinematic PlugScout trailer was made with Google Flow and Veo. For Game of Options I have tried the same workflow for game promos.


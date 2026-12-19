# 🚀 Running a Product on My Own

> Hosting, DNS, sign-in and backlog for a live consumer product run by one person with coding agents. These come from [Game of Options](../projects/game-of-options.md), where each choice had to be cheap, managed and scriptable by an agent.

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
- Production deploys run on a schedule, twice a day, not on every merge.
- A cost guard speaks up when usage crosses a threshold.

**Gotchas:**
- Build minutes and deploy credits are a budget, not a utility. Deploying on every merge ran out the monthly build credits days before the cycle reset.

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
- Bug fixes that pass every check merge on their own; features wait for my review.

# ⚙️ CI/CD & DevOps

> Pipeline orchestration, deployment strategies, and GitOps tooling.

---

## Tools

---

### GitHub Actions

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [github.com/features/actions](https://github.com/features/actions) |
| **Projects** | [Multi-cloud SaaS Platform](../projects/gcp-saas-platform.md), [PlugScout](../projects/plugscout.md), [Game of Options](../projects/game-of-options.md), [Shnitzel mode](https://github.com/amitrintzler/shnitzel-mode) |

**Why:** Best ecosystem for AI agent integration (Claude Code, Codex). Widest marketplace. Use for all PR-time workflows — lint, test, scan, review.

**My Pattern:**
```yaml
# .github/workflows/pr.yaml
on: [pull_request]
jobs:
  quality:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Semgrep scan
        uses: semgrep/semgrep-action@v1
      - name: Trivy scan
        uses: aquasecurity/trivy-action@master
        with:
          scan-type: fs
```

Beyond PR checks, I use Actions for release automation and schedules: in [Shnitzel mode](https://github.com/amitrintzler/shnitzel-mode) every merge that changes what an install gets is released automatically, with the version set from Conventional Commit subjects and the tag, changelog section and GitHub Release created by the workflow. [PlugScout](../projects/plugscout.md) runs daily catalog syncs and security re-checks on a cron.

**Gotchas:**
- Use `GITHUB_TOKEN` with least privilege — scope per job, not per workflow
- Cache dependencies aggressively; cold runs on large monorepos are slow
- Reusable workflows (`.github/workflows/reusable-*.yaml`) are underused — kill duplication early

**Alternatives Considered:**

| Tool | Why I didn't choose it |
|------|----------------------|
| GitLab CI | Vendor lock-in, team already on GitHub |
| CircleCI | Less GCP-native integration |
| Jenkins | Operational overhead not worth it for greenfield |

---

### Google Cloud Deploy

| Field | Value |
|-------|-------|
| **Radar** | 🟢 Adopt |
| **Status** | Production-ready |
| **Website** | [cloud.google.com/deploy](https://cloud.google.com/deploy) |
| **Projects** | [Multi-cloud SaaS Platform](../projects/gcp-saas-platform.md) |

**Why:** Managed progressive delivery with built-in canary/blue-green, approval gates, and rollback. Native GCP IAM — no extra auth layer. Integrates directly with GKE and Cloud Run.

**My Pattern:**
```yaml
# clouddeploy.yaml
apiVersion: deploy.cloud.google.com/v1
kind: DeliveryPipeline
metadata:
  name: my-service-pipeline
serialPipeline:
  stages:
    - targetId: staging
      profiles: [staging]
    - targetId: production
      profiles: [production]
      strategy:
        canary:
          runtimeConfig:
            kubernetes:
              gatewayServiceMesh:
                httpRoute: my-route
          canaryDeployment:
            percentages: [25, 50, 75]
            verify: true
```

**Gotchas:**
- `verify` step (post-deploy validation) needs a Skaffold verify config — plan this upfront
- Approval gates are per-target, not per-pipeline stage — model your environments accordingly
- Rollback is one CLI command but plan your DB migration strategy separately (expand-contract)

**Alternatives Considered:**

| Tool | Why I didn't choose it |
|------|----------------------|
| Spinnaker | Heavyweight, significant ops burden |
| ArgoRollouts | Viable but requires ArgoCD coupling |
| Manual kubectl | No auditability, no progressive delivery |

---

## Evaluating: GitOps beyond Kubernetes

For managed backing services such as EMR, Kafka and Databricks, I am comparing Argo CD with Crossplane and AWS Controllers for Kubernetes (ACK), Terraform runners, and each service's own declarative tooling. For local testing of AWS-side changes I looked at Floci alongside LocalStack.


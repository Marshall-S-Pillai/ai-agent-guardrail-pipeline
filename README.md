# AI Agent Guardrail Pipeline

A practical starter for treating AI coding agents like junior engineers: every change they propose must pass automated guardrails before it can be merged.

This is aligned with 2027 DevOps expectations around agent governance, verification gates, supply-chain checks, and human oversight.

## What this repo demonstrates
- GitHub Actions workflow that runs on PRs (including those opened by agents)
- Automated checks: lint, tests, security scan, SBOM generation, IaC plan review, basic cost estimate
- Policy-as-code style gates
- Clear audit trail and required human approval for higher-risk changes
- Example configuration you can extend

## Repository structure
```
.github/workflows/guardrail.yml   # Main CI workflow
policies/                         # Example policy checks
scripts/                          # Helper scripts for SBOM, cost estimate, etc.
examples/                         # Sample failing and passing changes
README.md
```

## Step-by-step setup

### 1. Clone the repository
```bash
git clone https://github.com/Marshall-S-Pillai/ai-agent-guardrail-pipeline.git
cd ai-agent-guardrail-pipeline
```

### 2. Review the workflow
Open `.github/workflows/guardrail.yml`. It runs on `pull_request` events and includes:
- Checkout + setup
- Lint / test placeholders
- Trivy / Syft-style security and SBOM steps
- A simple cost-estimate script
- A final “requires human review” comment or status

### 3. Customize the checks
- Replace the placeholder test/lint steps with your real language/tooling.
- Add your preferred scanners (Trivy, Grype, Semgrep, Checkov, etc.).
- Tune the cost-estimate script in `scripts/estimate-cost.sh` for your cloud provider.

### 4. Enable required status checks
In your GitHub repository settings → Branches → Branch protection rules for `main`:
- Require the `guardrail` (or whatever you name it) status check to pass
- Require a human review before merging

### 5. Test with a sample PR
- Create a branch and open a PR that touches infrastructure or application code.
- Watch the workflow run.
- Intentionally introduce a failing check (e.g., a high-severity vulnerability or missing test) to see the gate work.

### 6. Integrate with AI agents
- Give agents write access only to feature branches or via a bot account with limited permissions.
- Ensure every agent PR triggers this workflow.
- Add a rule that agents cannot self-approve or bypass the checks.

## Extending it
- Add Cosign signing of artifacts
- Integrate OPA/Conftest for policy checks on Terraform/Kubernetes manifests
- Emit an audit log (JSON) of every agent change for compliance
- Connect to your internal platform so agents can only request golden-path templates

## License
MIT — use and adapt freely.

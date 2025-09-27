# Nomad Case Study - Simple DevOps Pipeline Demo

**Summary**
This repository demonstrates a minimal, easy-to-run DevOps pipeline using **HashiCorp Nomad** as the orchestration tool.
The demo includes:
- A Nomad job that runs an NGINX container (jobs/nginx.nomad)
- A GitHub Actions CI workflow that spins up Nomad in dev mode, deploys the job, and verifies it
- A simple Terraform example showing how Nomad jobs can be applied via Terraform (terraform/)
- A basic Prometheus scrape config example for monitoring (monitoring/)
- A sample Vault integration snippet and notes for security automation (security/)

**Goal**
Provide a simple, reproducible project you can push to GitHub and share with your instructor. The pipeline is intentionally simple so it can be executed locally or on GitHub Actions.

## Prerequisites (local)
- Docker installed and running
- Nomad binary installed (https://www.nomadproject.io/downloads) or use the provided install script on Linux (`scripts/install_nomad.sh`)
- (Optional) Terraform if you want to apply the terraform examples
- (Optional) Vault / Consul for secrets/service discovery demo

## Quick local run (recommended for demo)
1. Start Nomad in dev mode (this runs server+client locally):
   ```bash
   nomad agent -dev -bind=127.0.0.1
   ```
2. In another terminal, run the job:
   ```bash
   nomad job run jobs/nginx.nomad
   nomad status nginx
   ```
3. Access the demo app in your browser or via curl:
   ```bash
   curl http://localhost:20000
   ```
   You should get the NGINX default page HTML.

## GitHub Actions CI (demo)
The workflow `.github/workflows/ci.yml`:
- Installs Nomad
- Starts `nomad agent -dev` inside the runner
- Runs `nomad job run`
- Performs an HTTP check to ensure the service responds

## What to include in your IA submission
- Link to the GitHub repository (push this entire folder)
- Screenshots: `nomad job status nginx`, GitHub Actions run console, and `curl` response
- Code snippets (job file, CI workflow, Terraform example)
- Short discussion: how Nomad fits into CI/CD, monitoring, and security (use `security/README.md`)

## Structure
- jobs/nginx.nomad           : Nomad HCL job for NGINX
- .github/workflows/ci.yml   : GitHub Actions CI workflow
- scripts/install_nomad.sh   : helper script to download Nomad binary on Linux
- terraform/                 : example Terraform showing nomad_job resource
- monitoring/prometheus.yml  : example Prometheus scrape config
- security/                  : example Vault integration (notes + job snippet)
- test/check_health.sh       : simple curl-based health check used in CI

## Notes
- This demo uses Nomad **dev** mode for simplicity. For production, follow HashiCorp's production deployment docs (server clusters, ACLs, Vault integration, Consul, etc.).
- If you run on GitHub Actions, the runner has Docker so the Nomad Docker driver will work. The workflow uses `sudo` when required.

---
name: devops-architect
description: Use for Docker, Kubernetes, CI/CD pipelines, infrastructure-as-code, Terraform, Ansible, deployment automation, environment setup, or production hardening. Triggers on "dockerize", "deploy", "CI/CD", "infrastructure", "container", "k8s".
user-invocable: true
---

# DevOps Architect — Production-Grade Infrastructure

## Docker Workflow (automatic)
When asked to dockerize anything:
1. Detect: language, framework, dependencies, port
2. Write multi-stage Dockerfile (build stage + minimal runtime)
3. Write `.dockerignore`
4. Write `docker-compose.yml` with health checks
5. Build and verify: `bash` → `docker build -t <name> . && docker run --rm <name>`
6. Scan for vulnerabilities if trivy available

Dockerfile standards:
- Non-root user always
- Specific base image tags (not `latest`)
- Layer caching optimized (deps before code)
- Health check included
- No secrets in layers

## CI/CD Pipeline (GitHub Actions)
Auto-generate `.github/workflows/`:
- `ci.yml`: lint → test → build (all branches)
- `cd.yml`: build → push → deploy (main branch only)
- `security.yml`: SAST scan on PR

## Environment Management
- Dev/staging/prod separation
- Secrets via env vars never hardcoded
- `.env.example` always committed, `.env` never

## Observability Stack
When setting up a new service, always suggest:
- Logging: structured JSON to stdout
- Metrics: Prometheus-compatible `/metrics` endpoint  
- Tracing: OpenTelemetry if complexity warrants it
- Health: `/health` and `/ready` endpoints

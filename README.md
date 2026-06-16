# TASQ

**Command Tasks. Deploy Results.**

TASQ is a mobile-first AI software engineering operating system. The phone is Mission Control; desktop machines, cloud workspaces, and remote servers are Execution Nodes.

This repository contains the initial production-grade foundation for:

- Flutter mobile application shell.
- NestJS backend control plane.
- Python AI agent runtime.
- Shared TypeScript contracts.
- Docker, Kubernetes, Terraform, observability, and CI scaffolding.

## Documentation

- [TASQ Platform Blueprint](docs/tasq-platform-blueprint.md)

## Repository Layout

```text
apps/
  api/               NestJS backend
  mobile/            Flutter mobile application
packages/
  shared/            Shared TypeScript contracts
services/
  agent-runtime/     Python LangGraph-style runtime foundation
infra/
  compose/           Local dependency stack
  docker/            Container build assets
  kubernetes/        Kubernetes manifests
  terraform/         Infrastructure as code foundation
  observability/     Prometheus and OpenTelemetry config
```

## Local Development

```bash
pnpm install
pnpm lint
pnpm typecheck
docker compose -f infra/compose/docker-compose.yml up
```

The Flutter and Python workspaces include their own manifests under `apps/mobile` and `services/agent-runtime`.

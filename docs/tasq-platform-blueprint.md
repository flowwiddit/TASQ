# TASQ Platform Blueprint

Tagline: **Command Tasks. Deploy Results.**

TASQ is a mobile-first AI software engineering operating system where the phone is Mission Control and desktop, cloud, and server environments are Execution Nodes.

## PHASE 1

### 1. Executive Summary

TASQ lets developers and organizations delegate software outcomes from a mobile device while AI agents perform implementation, testing, review, deployment, and maintenance work on trusted execution infrastructure. The product is not a mobile IDE clone; it is a task, agent, review, and deployment command surface optimized for decisions on the go.

The platform combines a Flutter mobile app, a NestJS SaaS backend, a Python LangGraph agent runtime, secure execution nodes, repository integrations, deployment integrations, realtime collaboration, and enterprise-grade governance.

### 2. Product Vision

TASQ gives software leaders and makers the ability to command work at the level of intent:

- Describe objectives, constraints, repositories, target branches, and acceptance criteria.
- Assign or auto-route work to specialized AI agents.
- Monitor reasoning, tools, costs, risks, and progress.
- Review diffs, comments, logs, tests, and deployments from mobile.
- Approve, reject, merge, deploy, rollback, or escalate.

The product promise is calm delegation: users should feel in control without being trapped in desktop-level operational detail.

### 3. Product Requirements Document

#### Goals

- Connect GitHub, GitLab, Bitbucket, local desktop workspaces, and cloud workspaces.
- Let users create TASQs from voice, text, templates, issues, incidents, or repository context.
- Orchestrate specialized agents across secure execution nodes.
- Provide mobile-native code review, terminal streaming, deployment monitoring, and approvals.
- Support teams, RBAC, audit logs, usage metering, and enterprise controls.

#### Non-goals for MVP

- Full parity with desktop IDE editing workflows.
- Arbitrary untrusted code execution on mobile.
- Marketplace extensibility before core orchestration is stable.
- Self-hosted enterprise deployment before security boundaries are proven.

#### Primary entities

- Organization, User, Team, Role, Workspace, Repository, Project, Branch, Pull Request.
- TASQ, Agent Run, Agent Step, Tool Call, Execution Node, Terminal Session.
- Review, Diff, Comment, Deployment, Notification, Audit Event.
- Model Provider, Model Policy, Usage Ledger, Billing Plan.

#### Quality attributes

- Mobile interaction latency: under 100 ms for local transitions.
- Realtime event fanout: under 500 ms p95 for agent status and notifications.
- Secure task isolation per workspace and per execution node.
- Auditability for every privileged action.
- Graceful degradation when an execution node disconnects.

### 4. User Personas

#### Independent Builder

Builds products solo, wants AI to handle repetitive implementation, tests, and deployment while they review on mobile.

#### Startup Technical Lead

Coordinates multiple repos and agents, cares about speed, code quality, cost visibility, and PR safety.

#### Agency Operator

Manages client workspaces, needs tenant separation, approvals, project status, and reusable task templates.

#### Enterprise Engineering Manager

Needs RBAC, audit logs, compliance, SSO, model governance, workspace isolation, and integration with existing SDLC tools.

#### On-call Engineer

Uses TASQ to investigate incidents, run diagnostics, patch services, watch deployments, and approve emergency fixes.

### 5. User Journeys

#### New TASQ from mobile

1. User taps "New TASQ".
2. Selects project, repository, branch policy, and target environment.
3. Dictates or types the objective.
4. Adds acceptance criteria and risk level.
5. TASQ recommends agent team, model route, expected tools, and cost guardrail.
6. User confirms.
7. Agents execute on a node and stream progress.
8. User reviews diff, tests, and deployment preview.
9. User approves PR, requests revisions, or deploys.

#### Production incident

1. Alert opens Deployment Detail.
2. User starts Investigation TASQ.
3. Research and Tester agents inspect logs, traces, metrics, and recent commits.
4. Coder agent proposes a patch.
5. Reviewer and Security agents verify blast radius.
6. User approves hotfix PR and deployment.
7. TASQ tracks rollback readiness and post-deploy health.

#### Team review flow

1. Agent completes work and requests review.
2. Mobile review groups changes by intent, risk, and file type.
3. User swipes through chunks, expands only when needed, and leaves comments by voice.
4. TASQ converts comments into revision tasks.
5. Agent updates branch and re-runs checks.

### 6. Competitive Analysis

| Product | Strength | Gap TASQ addresses |
| --- | --- | --- |
| Cursor | Excellent desktop AI coding | TASQ is mobile mission control, not a desktop IDE |
| GitHub Mobile | PR and issue access | TASQ provides agent orchestration, code execution, and deployment control |
| Linear | Fast task management | TASQ connects tasks directly to AI execution and repo changes |
| Replit | Cloud coding and deployment | TASQ supports existing repos, desktops, enterprise workflows, and mobile governance |
| Devin-like agents | Autonomous coding | TASQ offers mobile-first multi-agent management, approvals, and execution-node strategy |
| CI/CD dashboards | Deployment visibility | TASQ combines build, review, agent, and deploy decision workflows |

### 7. Feature Prioritization

#### P0

- Auth, organizations, RBAC foundation.
- GitHub repository connection.
- New TASQ creation and agent run tracking.
- Agent runtime with planner, coder, tester, reviewer stubs.
- Secure cloud execution node abstraction.
- Mobile home, agents, projects, deployments, profile shells.
- Realtime status, notifications, audit log.
- Review-ready diff model and PR creation path.

#### P1

- GitLab and Bitbucket integrations.
- Desktop execution node pairing.
- Live terminal sessions.
- Mobile diff approval and comment flows.
- Deployment integrations for Vercel, Cloudflare, Railway, Fly.io.
- Usage metering, cost dashboards, plan limits.

#### P2

- Voice-first command and review workflows.
- Code graph retrieval and semantic repository search.
- Enterprise SSO, SCIM, advanced audit exports.
- Kubernetes and Terraform deployment actions.
- Marketplace for agent tools and integrations.

### 8. MVP Definition

The MVP is a polished mobile mission-control loop:

- Sign in, create organization, connect GitHub repository.
- Create a TASQ with acceptance criteria.
- Execute a simulated or real agent run in a secure runtime.
- Stream agent steps, tool calls, terminal summaries, and cost metrics.
- Review generated diff metadata and test results.
- Create or link a pull request.
- Receive push/in-app notifications when approval is needed.

## PHASE 2

### 9. Complete System Architecture

```text
Flutter Mobile App
  | REST + WebSocket + Push
API Gateway / NestJS Backend
  | Auth, RBAC, Billing, Integrations, TASQ Control Plane
PostgreSQL + Redis + OpenSearch + Qdrant
  | Events + Jobs + Retrieval
Agent Orchestration Layer
  | LangGraph runtime, model router, tool registry, memory
Execution Nodes
  | Desktop Node, Cloud Node, Remote Server Node
Repositories + CI/CD + Deployment Providers
```

TASQ separates the control plane from the execution plane. The backend owns identity, policy, orchestration records, billing, audit, and realtime state. Execution nodes perform repository, terminal, Docker, and deployment actions under short-lived scoped credentials.

### 10. Service Architecture

#### Backend modules

- Identity: OAuth, passkeys, MFA, sessions.
- Organizations: tenants, members, teams, roles, invitations.
- Projects: repositories, workspaces, branches, PRs, issues.
- TASQs: objectives, acceptance criteria, lifecycle, reviews.
- Agents: runs, steps, tools, cost, status, collaboration.
- Nodes: registration, pairing, heartbeat, capabilities, leases.
- Realtime: WebSocket gateway, event subscriptions, presence.
- Notifications: push, email, in-app, routing preferences.
- Deployments: providers, environments, releases, rollbacks.
- Billing: plans, limits, metering, usage ledger.
- Audit: immutable security and governance events.

#### Runtime services

- Agent runner.
- Model router.
- Context indexer.
- Tool executor.
- Memory service.
- Policy evaluator.

### 11. Database Schema

Core tables:

- `users(id, email, display_name, avatar_url, created_at)`
- `accounts(id, user_id, provider, provider_user_id, scopes, created_at)`
- `organizations(id, name, slug, plan, created_at)`
- `memberships(id, organization_id, user_id, role, status)`
- `workspaces(id, organization_id, name, type, node_id)`
- `repositories(id, organization_id, provider, owner, name, default_branch, external_id)`
- `projects(id, organization_id, repository_id, name, status)`
- `tasqs(id, organization_id, project_id, creator_id, title, prompt, status, priority)`
- `agent_runs(id, tasq_id, type, status, model, branch, progress, cost_cents)`
- `agent_steps(id, agent_run_id, kind, title, payload_json, started_at, completed_at)`
- `tool_calls(id, agent_step_id, tool_name, input_json, output_json, status)`
- `execution_nodes(id, organization_id, kind, name, status, last_heartbeat_at)`
- `terminal_sessions(id, agent_run_id, node_id, status, transcript_uri)`
- `reviews(id, tasq_id, reviewer_id, status, summary)`
- `review_comments(id, review_id, file_path, line_start, line_end, body)`
- `deployments(id, project_id, provider, environment, status, version)`
- `notifications(id, user_id, type, title, body, read_at)`
- `audit_events(id, organization_id, actor_id, action, resource_type, resource_id, metadata_json)`
- `usage_ledger(id, organization_id, meter, quantity, cost_cents, occurred_at)`

Vector and search stores:

- Qdrant collections for repository chunks, symbols, issues, run memory.
- OpenSearch indexes for code text, logs, audit search, and task history.

### 12. Event Architecture

Events are append-only domain facts published through BullMQ and WebSockets.

#### Event families

- `tasq.created`, `tasq.started`, `tasq.blocked`, `tasq.completed`
- `agent.started`, `agent.step.created`, `agent.tool.called`, `agent.completed`, `agent.failed`
- `node.connected`, `node.heartbeat`, `node.disconnected`
- `review.requested`, `review.comment.created`, `review.approved`, `review.rejected`
- `deployment.started`, `deployment.succeeded`, `deployment.failed`, `deployment.rolled_back`
- `billing.usage.recorded`
- `security.audit.recorded`

#### Delivery rules

- PostgreSQL remains the system of record.
- Redis/BullMQ handles async work and retries.
- WebSocket channels deliver realtime state to subscribed mobile clients.
- Push notifications are generated from high-signal events only.

### 13. Security Architecture

- OAuth for GitHub, GitLab, Google, Apple, and Bitbucket.
- Passkeys and MFA for high-trust sessions.
- Organization-scoped RBAC with least-privilege defaults.
- Fine-grained repository and execution-node permissions.
- Short-lived node leases and scoped credentials.
- Encryption in transit through TLS 1.3.
- Encryption at rest for database, object storage, logs, and secrets.
- Secret references instead of raw secret exposure to agents.
- Audit logs for auth, permissions, code changes, deployments, billing, and admin actions.
- Workspace isolation through container, VM, namespace, or local OS sandbox policies.
- Enterprise policies for model allowlists, data retention, IP allowlists, and approval requirements.

### 14. AI Agent Architecture

#### Agent types

- Planner Agent: decomposes objectives, defines acceptance criteria, selects collaborators.
- Coder Agent: edits code, handles migrations, prepares commits.
- Reviewer Agent: reviews diffs for correctness, maintainability, and style.
- Tester Agent: runs tests, diagnoses failures, proposes verification plans.
- Deployment Agent: prepares releases, monitors rollout, manages rollback.
- Research Agent: collects external and internal context.
- Documentation Agent: writes docs, changelogs, and migration notes.
- Security Agent: threat-models changes and checks secrets, auth, and data paths.

#### Runtime loop

1. Load TASQ context and policy.
2. Retrieve repository and memory context.
3. Plan agent graph.
4. Execute tools under node lease.
5. Stream structured steps.
6. Verify outputs with tester/reviewer/security agents.
7. Summarize changes and request user decision.

### 15. Cloud Architecture

- Kubernetes hosts backend services, workers, WebSocket gateway, and runtime control plane.
- PostgreSQL is managed with PITR and read replicas.
- Redis backs BullMQ, cache, rate limits, and transient realtime state.
- OpenSearch stores logs, code text, and audit search.
- Qdrant stores embeddings for repository and memory retrieval.
- Object storage stores transcripts, artifacts, screenshots, diffs, and logs.
- Terraform provisions cloud resources.
- GitHub Actions runs lint, test, image build, IaC validation, and deployment promotion.
- Prometheus, Grafana, and OpenTelemetry provide metrics, traces, and logs.

## PHASE 3

### 16. Design System

The TASQ design system is OLED-first, premium, quiet, and decisive.

#### Color roles

- Primary: Obsidian Black `#050506`
- Surface: Graphite `#111217`
- Elevated: Smoked Glass `#1A1B22CC`
- Accent: Champagne Gold `#D8BE7F`
- Text primary: Ice White `#F7F7F2`
- Text secondary: Slate Gray `#9DA3AF`
- Success: Muted Emerald `#4FA37B`
- Warning: Amber `#D99A3D`
- Error: Ruby `#C94F5D`

### 17. UI Component Library

- MissionCard: glass card for key dashboard modules.
- AgentCard: status, progress, branch, runtime, cost.
- TasqComposer: text and voice objective creation.
- StatusPill: compact semantic status.
- MetricRail: token, cost, runtime, and test metrics.
- DiffChunkCard: swipeable approve/reject review unit.
- TerminalPane: streamed log and command output.
- DeploymentTimeline: release and health events.
- CommandSheet: bottom-sheet action launcher.
- SecureActionButton: MFA/passkey-aware destructive or privileged action.

### 18. Navigation Architecture

Primary bottom navigation:

1. Home
2. Agents
3. Projects
4. Deployments
5. Profile

Global FAB: "New TASQ".

Secondary navigation uses sheets, cards, and progressive disclosure:

- Tap card for detail.
- Long press for quick actions.
- Swipe for triage.
- Pull up for logs or timeline depth.

### 19. Screen-by-Screen UX

#### Home

Mission-control dashboard with active agents, running TASQs, recent projects, pending reviews, build and deployment status, recommendations, and quick actions.

#### Agents

Segmented states: active, queued, completed. Cards show name, avatar, task, branch, progress, status, runtime, token usage, and cost.

#### Agent Detail

Timeline of reasoning summaries, tool usage, file operations, git operations, terminal activity, logs, generated code, retrieval events, and diff previews. Controls: pause, resume, stop, retry, duplicate, fork, reassign.

#### Projects

Repository browser, branch manager, commits, pull requests, issues, wiki, analytics, and touch-first file explorer.

#### Review

Swipe through changes, switch unified/side-by-side views, approve or reject chunks, request revisions, leave comments, approve PRs, and merge where policy allows.

#### Deployments

Environment cards, provider status, release timeline, logs, metrics, alerts, deploy, rollback, and incident TASQ entry points.

#### Profile

Identity, organizations, plan, usage, settings, security, node pairing, integrations, notifications.

### 20. High-Fidelity UI Specifications

- Base background: full-screen obsidian gradient with subtle radial graphite highlights.
- Cards: 24 px radius, 1 px translucent border, blurred elevated surface.
- Primary actions: champagne fill, black label, 16 px radius.
- Destructive actions: ruby outline until confirmed.
- Typography: large display numbers for status and metrics; compact mono for code, branches, and commands.
- Touch targets: 44 px minimum, 52 px preferred.
- Spacing: 8 px base grid, 24 px section spacing, 32 px major screen gutters on tablets.
- Diff UI: syntax-colored mono text, sticky file header, chunk-level gesture controls.

### 21. Animation System

- Page transitions use depth-preserving fades and slight z-axis scale.
- Cards expand with spring animation and background blur continuity.
- FAB opens a command sheet with upward spring and backdrop dim.
- Agent progress uses calm shimmer and discrete milestones, not noisy loaders.
- Swipe review gestures include haptic thresholds.
- Realtime updates animate into place without layout jumps.

### 22. Design Tokens

Tokens are implemented as shared JSON and projected into Flutter theme constants:

- Colors: brand, surface, status, text, border.
- Typography: display, headline, title, body, caption, mono.
- Radius: sm, md, lg, xl, pill.
- Spacing: 4 through 64.
- Motion: fast, standard, slow, spring curves.
- Elevation: flat, raised, overlay, modal.

## PHASE 4

### 23. Flutter Project Structure

```text
apps/mobile/
  lib/
    main.dart
    app/
    core/design/
    core/navigation/
    features/home/
    features/agents/
    features/projects/
    features/deployments/
    features/profile/
    features/review/
    features/terminal/
```

### 24. Backend Project Structure

```text
apps/api/
  src/
    main.ts
    app.module.ts
    config/
    common/
    modules/auth/
    modules/organizations/
    modules/projects/
    modules/tasqs/
    modules/agents/
    modules/nodes/
    modules/realtime/
    modules/notifications/
    modules/deployments/
    modules/audit/
    modules/billing/
```

### 25. API Specifications

REST endpoints are versioned under `/v1`.

- `POST /v1/auth/oauth/:provider/start`
- `POST /v1/auth/oauth/:provider/callback`
- `GET /v1/me`
- `GET /v1/organizations`
- `POST /v1/organizations`
- `GET /v1/projects`
- `POST /v1/projects`
- `GET /v1/repositories`
- `POST /v1/repositories/connect`
- `GET /v1/tasqs`
- `POST /v1/tasqs`
- `GET /v1/tasqs/:id`
- `POST /v1/tasqs/:id/start`
- `POST /v1/tasqs/:id/cancel`
- `GET /v1/agents/runs`
- `GET /v1/agents/runs/:id`
- `POST /v1/agents/runs/:id/control`
- `GET /v1/deployments`
- `POST /v1/deployments/:id/rollback`

### 26. WebSocket Specifications

Namespace: `/realtime`

#### Client subscribes

```json
{ "type": "subscribe", "channel": "organization:{organizationId}" }
```

#### Server events

```json
{
  "id": "evt_123",
  "type": "agent.step.created",
  "occurredAt": "2026-06-16T15:03:00.000Z",
  "payload": {}
}
```

Channels:

- `user:{userId}`
- `organization:{organizationId}`
- `tasq:{tasqId}`
- `agent_run:{agentRunId}`
- `deployment:{deploymentId}`

### 27. Agent Runtime Structure

```text
services/agent-runtime/
  tasq_runtime/
    main.py
    config.py
    graph.py
    agents/
    tools/
    memory/
    routing/
    events/
```

### 28. Infrastructure Structure

```text
infra/
  docker/
  compose/
  kubernetes/
  terraform/
  observability/
  github-actions/
```

## PHASE 5

### 29. Development Roadmap

1. Platform foundation: monorepo, auth, tenancy, design system, local environment.
2. Core TASQ loop: task creation, agent run state, realtime timeline, notifications.
3. Repository integration: GitHub app, branch operations, PR metadata, diffs.
4. Runtime execution: LangGraph agents, cloud node, secure tool execution.
5. Review and deployment: mobile diff review, comments, approvals, deployment providers.
6. Enterprise readiness: SSO, audit exports, policy engine, admin controls.

### 30. Sprint Plan

#### Sprint 1

- Monorepo foundation, CI, Docker compose, lint/typecheck scripts.
- Backend health, config, auth skeleton, Prisma schema.
- Flutter shell, navigation, theme, dashboard mock data.
- Agent runtime graph skeleton and event contract.

#### Sprint 2

- Organizations, memberships, repositories, projects, TASQs APIs.
- WebSocket gateway and event fanout.
- Agent run lifecycle and BullMQ workers.
- Mobile Home, Agents, Agent Detail connected to API contracts.

#### Sprint 3

- GitHub OAuth/App integration.
- Runtime node lease model.
- Review data model and mobile diff screens.
- Notification preferences and in-app inbox.

#### Sprint 4

- Deployment provider abstraction.
- Usage ledger and plan enforcement.
- Audit log UI and exports.
- Security hardening and policy checks.

### 31. Technical Milestones

- Control plane compiles and exposes `/v1/health`.
- Mobile app boots with TASQ theme and primary navigation.
- Agent runtime can run a planner-to-reviewer graph and emit events.
- PostgreSQL schema supports tenant-safe core workflow.
- WebSocket clients receive agent and deployment updates.
- CI validates TypeScript, Python, Flutter analysis, and IaC formatting.
- First GitHub-backed TASQ creates a reviewable branch and PR.

### 32. Launch Strategy

- Private design partner cohort with solo developers and startup teams.
- Start with GitHub and cloud execution nodes.
- Measure TASQ creation-to-review completion rate, acceptance rate, failure recovery, agent cost per accepted change, and review latency.
- Gate higher-risk actions like merge and production deploy behind explicit approvals.
- Publish premium mobile-first positioning and workflow demos.

### 33. Scaling Strategy

- Separate API, workers, WebSocket gateway, and runtime control plane horizontally.
- Partition tenant-heavy tables by organization or time as volume grows.
- Move transcripts, logs, and artifacts to object storage.
- Use queue isolation for high-cost agent jobs.
- Add regional execution-node routing for latency, compliance, and data residency.
- Cache repository metadata and search indexes aggressively.

### 34. Enterprise Expansion Strategy

- SAML/OIDC SSO, SCIM, domain capture, and advanced MFA policy.
- Custom model routing, no-training guarantees, retention controls.
- Private cloud execution nodes and VPC connectivity.
- Approval policies by environment, repository, file path, and risk level.
- Audit log streaming to SIEM.
- Enterprise billing, usage commitments, support SLAs, and compliance documentation.

## Monetization Tiers

| Tier | Target | Included |
| --- | --- | --- |
| Free | Evaluation and hobby use | 1 user, 1 workspace, limited agent minutes, community models, GitHub public repos |
| Pro | Individual professionals | More workspaces, private repos, premium models, deployment integrations, higher limits |
| Team | Startups and agencies | Shared org, RBAC, team usage, multiple nodes, review workflows, priority queues |
| Enterprise | Regulated and large organizations | SSO, SCIM, audit streaming, private nodes, custom model policy, dedicated support |

## Initial Implementation Principles

- Keep the repository runnable locally with Docker compose.
- Use typed contracts across backend, mobile, and runtime.
- Treat auditability and tenant isolation as core primitives.
- Make mobile screens useful with mock data before integrations are complete.
- Prefer explicit workflow states over ambiguous free-form status strings.

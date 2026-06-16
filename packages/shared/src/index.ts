export type ID = string;
export type ISODateTime = string;

export type OrganizationPlan = "free" | "pro" | "team" | "enterprise";
export type RepositoryProvider = "github" | "gitlab" | "bitbucket" | "local";
export type WorkspaceKind = "desktop" | "cloud" | "remote-server";
export type TasqStatus = "draft" | "queued" | "running" | "blocked" | "review" | "completed" | "failed" | "cancelled";
export type AgentType =
  | "planner"
  | "coder"
  | "reviewer"
  | "tester"
  | "deployment"
  | "research"
  | "documentation"
  | "security";
export type AgentStatus = "queued" | "running" | "paused" | "waiting_for_approval" | "completed" | "failed" | "cancelled";
export type DeploymentStatus = "idle" | "queued" | "deploying" | "succeeded" | "failed" | "rolling_back" | "rolled_back";
export type ReviewDecision = "pending" | "approved" | "rejected" | "revision_requested";
export type EventType =
  | "tasq.created"
  | "tasq.started"
  | "tasq.blocked"
  | "tasq.completed"
  | "agent.started"
  | "agent.step.created"
  | "agent.tool.called"
  | "agent.completed"
  | "agent.failed"
  | "node.connected"
  | "node.heartbeat"
  | "node.disconnected"
  | "review.requested"
  | "review.comment.created"
  | "review.approved"
  | "review.rejected"
  | "deployment.started"
  | "deployment.succeeded"
  | "deployment.failed"
  | "deployment.rolled_back"
  | "billing.usage.recorded"
  | "security.audit.recorded";

export interface Organization {
  id: ID;
  name: string;
  slug: string;
  plan: OrganizationPlan;
  createdAt: ISODateTime;
}

export interface RepositoryRef {
  id: ID;
  organizationId: ID;
  provider: RepositoryProvider;
  owner: string;
  name: string;
  defaultBranch: string;
  externalId?: string;
}

export interface Project {
  id: ID;
  organizationId: ID;
  repositoryId: ID;
  name: string;
  status: "active" | "archived";
}

export interface Tasq {
  id: ID;
  organizationId: ID;
  projectId: ID;
  creatorId: ID;
  title: string;
  prompt: string;
  status: TasqStatus;
  priority: "low" | "normal" | "high" | "urgent";
  acceptanceCriteria: string[];
  createdAt: ISODateTime;
}

export interface AgentRun {
  id: ID;
  tasqId: ID;
  type: AgentType;
  status: AgentStatus;
  model: string;
  branch?: string;
  progress: number;
  costCents: number;
  runtimeSeconds: number;
}

export interface AgentStep {
  id: ID;
  agentRunId: ID;
  kind: "reasoning" | "tool" | "file" | "git" | "terminal" | "diff" | "review";
  title: string;
  summary: string;
  payload: Record<string, unknown>;
  startedAt: ISODateTime;
  completedAt?: ISODateTime;
}

export interface ExecutionNode {
  id: ID;
  organizationId: ID;
  kind: WorkspaceKind;
  name: string;
  status: "online" | "offline" | "leased" | "degraded";
  capabilities: string[];
  lastHeartbeatAt?: ISODateTime;
}

export interface Review {
  id: ID;
  tasqId: ID;
  reviewerId: ID;
  decision: ReviewDecision;
  summary?: string;
}

export interface Deployment {
  id: ID;
  projectId: ID;
  provider: "vercel" | "cloudflare" | "aws" | "gcp" | "azure" | "railway" | "fly" | "render" | "netlify";
  environment: string;
  status: DeploymentStatus;
  version: string;
}

export interface DomainEvent<TPayload extends Record<string, unknown> = Record<string, unknown>> {
  id: ID;
  type: EventType;
  organizationId: ID;
  actorId?: ID;
  occurredAt: ISODateTime;
  payload: TPayload;
}

export interface UsageLimit {
  meter: "agent_minutes" | "premium_tokens" | "workspaces" | "execution_nodes";
  included: number;
  overageCents?: number;
}

export interface PlanDefinition {
  plan: OrganizationPlan;
  name: string;
  limits: UsageLimit[];
  features: string[];
}

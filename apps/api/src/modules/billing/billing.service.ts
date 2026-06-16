import { Injectable } from "@nestjs/common";
import { PlanDefinition } from "@tasq/shared";
import { PrismaService } from "../database/prisma.service";

export const PLAN_DEFINITIONS: PlanDefinition[] = [
  {
    plan: "free",
    name: "Free",
    limits: [
      { meter: "agent_minutes", included: 120 },
      { meter: "workspaces", included: 1 },
      { meter: "execution_nodes", included: 1 }
    ],
    features: ["public_repositories", "community_models", "mobile_dashboard"]
  },
  {
    plan: "pro",
    name: "Pro",
    limits: [
      { meter: "agent_minutes", included: 1200, overageCents: 5 },
      { meter: "premium_tokens", included: 5000000, overageCents: 2 },
      { meter: "workspaces", included: 5 }
    ],
    features: ["private_repositories", "premium_models", "deployments", "voice_commands"]
  },
  {
    plan: "team",
    name: "Team",
    limits: [
      { meter: "agent_minutes", included: 6000, overageCents: 4 },
      { meter: "premium_tokens", included: 25000000, overageCents: 2 },
      { meter: "execution_nodes", included: 10 }
    ],
    features: ["rbac", "shared_workspaces", "review_policies", "priority_queues"]
  },
  {
    plan: "enterprise",
    name: "Enterprise",
    limits: [
      { meter: "agent_minutes", included: 50000 },
      { meter: "premium_tokens", included: 250000000 },
      { meter: "execution_nodes", included: 100 }
    ],
    features: ["sso", "scim", "audit_streaming", "private_nodes", "custom_model_policy"]
  }
];

@Injectable()
export class BillingService {
  constructor(private readonly prisma: PrismaService) {}

  plans() {
    return PLAN_DEFINITIONS;
  }

  usage(organizationId: string) {
    return this.prisma.usageLedger.groupBy({
      by: ["meter"],
      where: { organizationId },
      _sum: { quantity: true, costCents: true }
    });
  }
}

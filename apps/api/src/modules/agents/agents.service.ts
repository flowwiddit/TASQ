import { Injectable, NotFoundException } from "@nestjs/common";
import { AgentStatus } from "@prisma/client";
import { PrismaService } from "../database/prisma.service";

export type AgentControlAction = "pause" | "resume" | "stop" | "retry" | "duplicate" | "fork" | "reassign";

@Injectable()
export class AgentsService {
  constructor(private readonly prisma: PrismaService) {}

  listRuns(tasqId?: string) {
    return this.prisma.agentRun.findMany({
      where: tasqId ? { tasqId } : undefined,
      include: { steps: { orderBy: { startedAt: "asc" } } },
      orderBy: { createdAt: "desc" },
      take: 100
    });
  }

  getRun(id: string) {
    return this.prisma.agentRun.findUnique({
      where: { id },
      include: { steps: { include: { toolCalls: true }, orderBy: { startedAt: "asc" } }, terminals: true }
    });
  }

  async controlRun(id: string, action: AgentControlAction) {
    const run = await this.prisma.agentRun.findUnique({ where: { id } });
    if (!run) {
      throw new NotFoundException("Agent run not found");
    }

    const status = this.statusForAction(action);
    return this.prisma.agentRun.update({
      where: { id },
      data: { status }
    });
  }

  private statusForAction(action: AgentControlAction): AgentStatus {
    switch (action) {
      case "pause":
        return AgentStatus.paused;
      case "resume":
      case "retry":
      case "duplicate":
      case "fork":
      case "reassign":
        return AgentStatus.queued;
      case "stop":
        return AgentStatus.cancelled;
    }
  }
}

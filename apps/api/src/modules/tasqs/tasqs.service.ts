import { InjectQueue } from "@nestjs/bullmq";
import { Injectable, NotFoundException } from "@nestjs/common";
import { AgentType, TasqStatus } from "@prisma/client";
import { Queue } from "bullmq";
import { PrismaService } from "../database/prisma.service";

export interface CreateTasqInput {
  organizationId: string;
  projectId: string;
  creatorId: string;
  title: string;
  prompt: string;
  priority?: string;
  acceptanceCriteria: string[];
}

@Injectable()
export class TasqsService {
  constructor(
    private readonly prisma: PrismaService,
    @InjectQueue("agent-runs") private readonly agentRunsQueue: Queue
  ) {}

  list(organizationId?: string) {
    return this.prisma.tasq.findMany({
      where: organizationId ? { organizationId } : undefined,
      include: { agentRuns: true, reviews: true, project: { include: { repository: true } } },
      orderBy: { createdAt: "desc" },
      take: 100
    });
  }

  get(id: string) {
    return this.prisma.tasq.findUnique({
      where: { id },
      include: { agentRuns: { include: { steps: true } }, reviews: true, project: { include: { repository: true } } }
    });
  }

  async create(input: CreateTasqInput) {
    return this.prisma.tasq.create({
      data: {
        ...input,
        status: TasqStatus.queued,
        priority: input.priority ?? "normal"
      }
    });
  }

  async start(id: string) {
    const tasq = await this.prisma.tasq.findUnique({ where: { id } });
    if (!tasq) {
      throw new NotFoundException("TASQ not found");
    }

    const run = await this.prisma.agentRun.create({
      data: {
        tasqId: id,
        type: AgentType.planner,
        status: "queued",
        model: "policy:auto",
        progress: 0
      }
    });

    await this.prisma.tasq.update({
      where: { id },
      data: { status: TasqStatus.running }
    });

    await this.agentRunsQueue.add(
      "run-agent-graph",
      { tasqId: id, agentRunId: run.id },
      { attempts: 3, backoff: { type: "exponential", delay: 1000 } }
    );

    return { tasqId: id, agentRunId: run.id, queued: true };
  }

  cancel(id: string) {
    return this.prisma.tasq.update({
      where: { id },
      data: { status: TasqStatus.cancelled }
    });
  }
}

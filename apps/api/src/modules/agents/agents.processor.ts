import { Processor, WorkerHost } from "@nestjs/bullmq";
import { Injectable } from "@nestjs/common";
import { AgentStatus, TasqStatus } from "@prisma/client";
import { Job } from "bullmq";
import { PrismaService } from "../database/prisma.service";

interface AgentGraphJob {
  tasqId: string;
  agentRunId: string;
}

@Injectable()
@Processor("agent-runs")
export class AgentRunsProcessor extends WorkerHost {
  constructor(private readonly prisma: PrismaService) {
    super();
  }

  async process(job: Job<AgentGraphJob>) {
    const { tasqId, agentRunId } = job.data;

    await this.prisma.agentRun.update({
      where: { id: agentRunId },
      data: { status: AgentStatus.running, progress: 10 }
    });

    await this.recordStep(agentRunId, "reasoning", "Planner initialized", "Loaded TASQ objectives and acceptance criteria.");
    await this.recordStep(agentRunId, "tool", "Agent graph selected", "Planner selected coder, tester, reviewer, and security collaborators.");
    await this.recordStep(agentRunId, "review", "Awaiting execution node", "Runtime is ready to lease a secure execution node.");

    await this.prisma.agentRun.update({
      where: { id: agentRunId },
      data: { status: AgentStatus.waiting_for_approval, progress: 35 }
    });

    await this.prisma.tasq.update({
      where: { id: tasqId },
      data: { status: TasqStatus.review }
    });

    return { agentRunId, status: "waiting_for_approval" };
  }

  private recordStep(agentRunId: string, kind: string, title: string, summary: string) {
    return this.prisma.agentStep.create({
      data: {
        agentRunId,
        kind,
        title,
        summary,
        payloadJson: {}
      }
    });
  }
}

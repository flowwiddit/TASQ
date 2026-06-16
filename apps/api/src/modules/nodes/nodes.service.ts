import { Injectable } from "@nestjs/common";
import { NodeKind } from "@prisma/client";
import { PrismaService } from "../database/prisma.service";

export interface RegisterNodeInput {
  organizationId: string;
  kind: NodeKind;
  name: string;
  capabilities: string[];
}

@Injectable()
export class NodesService {
  constructor(private readonly prisma: PrismaService) {}

  list(organizationId?: string) {
    return this.prisma.executionNode.findMany({
      where: organizationId ? { organizationId } : undefined,
      orderBy: { updatedAt: "desc" }
    });
  }

  register(input: RegisterNodeInput) {
    return this.prisma.executionNode.create({
      data: {
        ...input,
        status: "online",
        lastHeartbeatAt: new Date()
      }
    });
  }

  heartbeat(id: string) {
    return this.prisma.executionNode.update({
      where: { id },
      data: {
        status: "online",
        lastHeartbeatAt: new Date()
      }
    });
  }
}

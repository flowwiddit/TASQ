import { Injectable } from "@nestjs/common";
import { DeploymentStatus } from "@prisma/client";
import { PrismaService } from "../database/prisma.service";

@Injectable()
export class DeploymentsService {
  constructor(private readonly prisma: PrismaService) {}

  list(projectId?: string) {
    return this.prisma.deployment.findMany({
      where: projectId ? { projectId } : undefined,
      orderBy: { updatedAt: "desc" },
      take: 100
    });
  }

  rollback(id: string) {
    return this.prisma.deployment.update({
      where: { id },
      data: { status: DeploymentStatus.rolling_back }
    });
  }
}

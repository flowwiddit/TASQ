import { Injectable } from "@nestjs/common";
import { RepositoryProvider } from "@prisma/client";
import { PrismaService } from "../database/prisma.service";

export interface ConnectRepositoryInput {
  organizationId: string;
  provider: RepositoryProvider;
  owner: string;
  name: string;
  defaultBranch: string;
  externalId?: string;
}

export interface CreateProjectInput {
  organizationId: string;
  repositoryId: string;
  name: string;
}

@Injectable()
export class ProjectsService {
  constructor(private readonly prisma: PrismaService) {}

  listProjects(organizationId?: string) {
    return this.prisma.project.findMany({
      where: organizationId ? { organizationId } : undefined,
      include: { repository: true },
      orderBy: { createdAt: "desc" },
      take: 100
    });
  }

  createProject(input: CreateProjectInput) {
    return this.prisma.project.create({
      data: input,
      include: { repository: true }
    });
  }

  listRepositories(organizationId?: string) {
    return this.prisma.repository.findMany({
      where: organizationId ? { organizationId } : undefined,
      orderBy: { updatedAt: "desc" },
      take: 100
    });
  }

  connectRepository(input: ConnectRepositoryInput) {
    return this.prisma.repository.upsert({
      where: {
        organizationId_provider_owner_name: {
          organizationId: input.organizationId,
          provider: input.provider,
          owner: input.owner,
          name: input.name
        }
      },
      update: {
        defaultBranch: input.defaultBranch,
        externalId: input.externalId
      },
      create: input
    });
  }
}

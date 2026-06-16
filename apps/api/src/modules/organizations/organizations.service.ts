import { Injectable } from "@nestjs/common";
import { PrismaService } from "../database/prisma.service";

export interface CreateOrganizationInput {
  name: string;
  slug: string;
}

@Injectable()
export class OrganizationsService {
  constructor(private readonly prisma: PrismaService) {}

  list() {
    return this.prisma.organization.findMany({
      orderBy: { createdAt: "desc" },
      take: 50
    });
  }

  create(input: CreateOrganizationInput) {
    return this.prisma.organization.create({
      data: {
        name: input.name,
        slug: input.slug
      }
    });
  }
}

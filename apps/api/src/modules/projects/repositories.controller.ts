import { Body, Controller, Get, Post, Query } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";
import { RepositoryProvider } from "@prisma/client";
import { IsIn, IsOptional, IsString } from "class-validator";
import { ProjectsService } from "./projects.service";

class ConnectRepositoryDto {
  @IsString()
  organizationId!: string;

  @IsIn(["github", "gitlab", "bitbucket", "local"])
  provider!: RepositoryProvider;

  @IsString()
  owner!: string;

  @IsString()
  name!: string;

  @IsString()
  defaultBranch!: string;

  @IsOptional()
  @IsString()
  externalId?: string;
}

@ApiTags("repositories")
@Controller("repositories")
export class RepositoriesController {
  constructor(private readonly projects: ProjectsService) {}

  @Get()
  list(@Query("organizationId") organizationId?: string) {
    return this.projects.listRepositories(organizationId);
  }

  @Post("connect")
  connect(@Body() dto: ConnectRepositoryDto) {
    return this.projects.connectRepository(dto);
  }
}

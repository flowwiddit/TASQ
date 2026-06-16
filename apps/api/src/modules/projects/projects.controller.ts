import { Body, Controller, Get, Post, Query } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";
import { IsString, MinLength } from "class-validator";
import { ProjectsService } from "./projects.service";

class CreateProjectDto {
  @IsString()
  organizationId!: string;

  @IsString()
  repositoryId!: string;

  @IsString()
  @MinLength(2)
  name!: string;
}

@ApiTags("projects")
@Controller("projects")
export class ProjectsController {
  constructor(private readonly projects: ProjectsService) {}

  @Get()
  list(@Query("organizationId") organizationId?: string) {
    return this.projects.listProjects(organizationId);
  }

  @Post()
  create(@Body() dto: CreateProjectDto) {
    return this.projects.createProject(dto);
  }
}

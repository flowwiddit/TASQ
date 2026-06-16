import { Controller, Get, Param, Post, Query } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";
import { DeploymentsService } from "./deployments.service";

@ApiTags("deployments")
@Controller("deployments")
export class DeploymentsController {
  constructor(private readonly deployments: DeploymentsService) {}

  @Get()
  list(@Query("projectId") projectId?: string) {
    return this.deployments.list(projectId);
  }

  @Post(":id/rollback")
  rollback(@Param("id") id: string) {
    return this.deployments.rollback(id);
  }
}

import { Body, Controller, Get, Param, Post, Query } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";
import { IsIn } from "class-validator";
import { AgentControlAction, AgentsService } from "./agents.service";

class ControlAgentRunDto {
  @IsIn(["pause", "resume", "stop", "retry", "duplicate", "fork", "reassign"])
  action!: AgentControlAction;
}

@ApiTags("agents")
@Controller("agents")
export class AgentsController {
  constructor(private readonly agents: AgentsService) {}

  @Get("runs")
  listRuns(@Query("tasqId") tasqId?: string) {
    return this.agents.listRuns(tasqId);
  }

  @Get("runs/:id")
  getRun(@Param("id") id: string) {
    return this.agents.getRun(id);
  }

  @Post("runs/:id/control")
  controlRun(@Param("id") id: string, @Body() dto: ControlAgentRunDto) {
    return this.agents.controlRun(id, dto.action);
  }
}

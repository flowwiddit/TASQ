import { BullModule } from "@nestjs/bullmq";
import { Module } from "@nestjs/common";
import { AgentsController } from "./agents.controller";
import { AgentRunsProcessor } from "./agents.processor";
import { AgentsService } from "./agents.service";

@Module({
  imports: [BullModule.registerQueue({ name: "agent-runs" })],
  controllers: [AgentsController],
  providers: [AgentsService, AgentRunsProcessor],
  exports: [AgentsService]
})
export class AgentsModule {}

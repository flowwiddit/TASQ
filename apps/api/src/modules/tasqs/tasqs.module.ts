import { BullModule } from "@nestjs/bullmq";
import { Module } from "@nestjs/common";
import { TasqsController } from "./tasqs.controller";
import { TasqsService } from "./tasqs.service";

@Module({
  imports: [BullModule.registerQueue({ name: "agent-runs" })],
  controllers: [TasqsController],
  providers: [TasqsService],
  exports: [TasqsService]
})
export class TasqsModule {}

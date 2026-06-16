import { Controller, Get } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";

@ApiTags("health")
@Controller("health")
export class HealthController {
  @Get()
  read() {
    return {
      status: "ok",
      service: "tasq-api",
      checkedAt: new Date().toISOString()
    };
  }
}

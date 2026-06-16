import { Controller, Get, Query } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";
import { BillingService } from "./billing.service";

@ApiTags("billing")
@Controller("billing")
export class BillingController {
  constructor(private readonly billing: BillingService) {}

  @Get("plans")
  plans() {
    return this.billing.plans();
  }

  @Get("usage")
  usage(@Query("organizationId") organizationId: string) {
    return this.billing.usage(organizationId);
  }
}

import { Controller, Get, Param, Post, Query } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";
import { NotificationsService } from "./notifications.service";

@ApiTags("notifications")
@Controller("notifications")
export class NotificationsController {
  constructor(private readonly notifications: NotificationsService) {}

  @Get()
  list(@Query("userId") userId: string) {
    return this.notifications.listForUser(userId);
  }

  @Post(":id/read")
  markRead(@Param("id") id: string) {
    return this.notifications.markRead(id);
  }
}

import { Body, Controller, Get, Param, Post, Query } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";
import { NodeKind } from "@prisma/client";
import { IsArray, IsIn, IsString } from "class-validator";
import { NodesService } from "./nodes.service";

class RegisterNodeDto {
  @IsString()
  organizationId!: string;

  @IsIn(["desktop", "cloud", "remote_server"])
  kind!: NodeKind;

  @IsString()
  name!: string;

  @IsArray()
  @IsString({ each: true })
  capabilities!: string[];
}

@ApiTags("nodes")
@Controller("nodes")
export class NodesController {
  constructor(private readonly nodes: NodesService) {}

  @Get()
  list(@Query("organizationId") organizationId?: string) {
    return this.nodes.list(organizationId);
  }

  @Post("register")
  register(@Body() dto: RegisterNodeDto) {
    return this.nodes.register(dto);
  }

  @Post(":id/heartbeat")
  heartbeat(@Param("id") id: string) {
    return this.nodes.heartbeat(id);
  }
}

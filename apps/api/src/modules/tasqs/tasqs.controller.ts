import { Body, Controller, Get, Param, Post, Query } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";
import { ArrayMinSize, IsArray, IsOptional, IsString, MinLength } from "class-validator";
import { TasqsService } from "./tasqs.service";

class CreateTasqDto {
  @IsString()
  organizationId!: string;

  @IsString()
  projectId!: string;

  @IsString()
  creatorId!: string;

  @IsString()
  @MinLength(3)
  title!: string;

  @IsString()
  @MinLength(10)
  prompt!: string;

  @IsOptional()
  @IsString()
  priority?: string;

  @IsArray()
  @ArrayMinSize(1)
  @IsString({ each: true })
  acceptanceCriteria!: string[];
}

@ApiTags("tasqs")
@Controller("tasqs")
export class TasqsController {
  constructor(private readonly tasqs: TasqsService) {}

  @Get()
  list(@Query("organizationId") organizationId?: string) {
    return this.tasqs.list(organizationId);
  }

  @Post()
  create(@Body() dto: CreateTasqDto) {
    return this.tasqs.create(dto);
  }

  @Get(":id")
  get(@Param("id") id: string) {
    return this.tasqs.get(id);
  }

  @Post(":id/start")
  start(@Param("id") id: string) {
    return this.tasqs.start(id);
  }

  @Post(":id/cancel")
  cancel(@Param("id") id: string) {
    return this.tasqs.cancel(id);
  }
}

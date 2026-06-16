import { Body, Controller, Get, Param, Post } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";
import { IsEmail, IsOptional, IsString } from "class-validator";
import { AuthService } from "./auth.service";

class DevelopmentTokenDto {
  @IsString()
  userId!: string;

  @IsEmail()
  email!: string;

  @IsOptional()
  @IsString()
  organizationId?: string;
}

@ApiTags("auth")
@Controller("auth")
export class AuthController {
  constructor(private readonly auth: AuthService) {}

  @Post("oauth/:provider/start")
  startOAuth(@Param("provider") provider: string) {
    return this.auth.oauthStart(provider);
  }

  @Post("dev/token")
  issueDevelopmentToken(@Body() dto: DevelopmentTokenDto) {
    return this.auth.issueDevelopmentToken(dto);
  }

  @Get("capabilities")
  capabilities() {
    return {
      oauthProviders: ["github", "gitlab", "google", "apple", "bitbucket"],
      passkeys: true,
      mfa: true
    };
  }
}

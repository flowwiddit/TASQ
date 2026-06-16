import { Injectable } from "@nestjs/common";
import { JwtService } from "@nestjs/jwt";

export interface SessionPrincipal {
  userId: string;
  organizationId?: string;
  email: string;
}

@Injectable()
export class AuthService {
  constructor(private readonly jwt: JwtService) {}

  issueDevelopmentToken(principal: SessionPrincipal) {
    return {
      accessToken: this.jwt.sign({
        sub: principal.userId,
        email: principal.email,
        organizationId: principal.organizationId
      }),
      tokenType: "Bearer"
    };
  }

  oauthStart(provider: string) {
    return {
      provider,
      authorizationUrl: `/v1/auth/oauth/${provider}/callback`,
      stateRequired: true
    };
  }
}

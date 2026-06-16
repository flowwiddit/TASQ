import { BullModule } from "@nestjs/bullmq";
import { Module } from "@nestjs/common";
import { ConfigModule, ConfigService } from "@nestjs/config";
import { ThrottlerModule } from "@nestjs/throttler";
import { AgentsModule } from "./modules/agents/agents.module";
import { AuditModule } from "./modules/audit/audit.module";
import { AuthModule } from "./modules/auth/auth.module";
import { BillingModule } from "./modules/billing/billing.module";
import { DatabaseModule } from "./modules/database/database.module";
import { DeploymentsModule } from "./modules/deployments/deployments.module";
import { HealthModule } from "./modules/health/health.module";
import { NodesModule } from "./modules/nodes/nodes.module";
import { NotificationsModule } from "./modules/notifications/notifications.module";
import { OrganizationsModule } from "./modules/organizations/organizations.module";
import { ProjectsModule } from "./modules/projects/projects.module";
import { RealtimeModule } from "./modules/realtime/realtime.module";
import { TasqsModule } from "./modules/tasqs/tasqs.module";

@Module({
  imports: [
    ConfigModule.forRoot({ isGlobal: true }),
    ThrottlerModule.forRoot([
      {
        ttl: 60_000,
        limit: 120
      }
    ]),
    BullModule.forRootAsync({
      inject: [ConfigService],
      useFactory: (config: ConfigService) => ({
        connection: {
          url: config.get<string>("REDIS_URL", "redis://localhost:6379")
        }
      })
    }),
    DatabaseModule,
    HealthModule,
    AuthModule,
    OrganizationsModule,
    ProjectsModule,
    TasqsModule,
    AgentsModule,
    NodesModule,
    RealtimeModule,
    NotificationsModule,
    DeploymentsModule,
    AuditModule,
    BillingModule
  ]
})
export class AppModule {}

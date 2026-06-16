import { Logger } from "@nestjs/common";
import {
  ConnectedSocket,
  MessageBody,
  OnGatewayConnection,
  OnGatewayDisconnect,
  SubscribeMessage,
  WebSocketGateway,
  WebSocketServer
} from "@nestjs/websockets";
import { DomainEvent } from "@tasq/shared";
import { Server, Socket } from "socket.io";

interface SubscribeMessagePayload {
  channel: string;
}

@WebSocketGateway({
  namespace: "/realtime",
  cors: { origin: "*" }
})
export class RealtimeGateway implements OnGatewayConnection, OnGatewayDisconnect {
  private readonly logger = new Logger(RealtimeGateway.name);

  @WebSocketServer()
  server!: Server;

  handleConnection(client: Socket) {
    this.logger.log(`Realtime client connected: ${client.id}`);
  }

  handleDisconnect(client: Socket) {
    this.logger.log(`Realtime client disconnected: ${client.id}`);
  }

  @SubscribeMessage("subscribe")
  async subscribe(@ConnectedSocket() client: Socket, @MessageBody() payload: SubscribeMessagePayload) {
    await client.join(payload.channel);
    return { subscribed: payload.channel };
  }

  publish(channel: string, event: DomainEvent) {
    this.server.to(channel).emit("event", event);
  }
}

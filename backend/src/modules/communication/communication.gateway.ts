import {
  WebSocketGateway,
  WebSocketServer,
  SubscribeMessage,
  MessageBody,
  ConnectedSocket,
} from '@nestjs/websockets';
import { Server, Socket } from 'socket.io';

@WebSocketGateway({
  cors: { origin: '*' },
  namespace: 'communication',
})
export class CommunicationGateway {
  @WebSocketServer()
  server: Server;

  @SubscribeMessage('send_message')
  handleSendMessage(
    @MessageBody() message: any,
    @ConnectedSocket() client: Socket,
  ) {
    console.log(`💬 [WS_CHAT] Message sent in ${message.conversationId} by ${client.id}`);
    this.server.emit(`chat_${message.conversationId}`, message);
  }

  @SubscribeMessage('typing_status')
  handleTypingStatus(
    @MessageBody() data: { conversationId: string; userId: string; isTyping: boolean },
    @ConnectedSocket() client: Socket,
  ) {
    this.server.emit(`typing_${data.conversationId}`, data);
  }

  @SubscribeMessage('user_presence')
  handlePresence(
    @MessageBody() data: { userId: string; isOnline: boolean },
    @ConnectedSocket() client: Socket,
  ) {
    this.server.emit(`presence_${data.userId}`, data);
  }
}

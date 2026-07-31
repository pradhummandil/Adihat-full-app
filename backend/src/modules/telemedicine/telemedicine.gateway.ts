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
  namespace: 'telemedicine',
})
export class TelemedicineGateway {
  @WebSocketServer()
  server: Server;

  @SubscribeMessage('webrtc_offer')
  handleOffer(@MessageBody() data: { callId: string; sdp: any }, @ConnectedSocket() client: Socket) {
    console.log(`📹 [WEBRTC_SIGNAL] SDP Offer received for call ${data.callId}`);
    client.broadcast.emit(`webrtc_offer_${data.callId}`, data);
  }

  @SubscribeMessage('webrtc_answer')
  handleAnswer(@MessageBody() data: { callId: string; sdp: any }, @ConnectedSocket() client: Socket) {
    console.log(`📹 [WEBRTC_SIGNAL] SDP Answer received for call ${data.callId}`);
    client.broadcast.emit(`webrtc_answer_${data.callId}`, data);
  }

  @SubscribeMessage('ice_candidate')
  handleIceCandidate(@MessageBody() data: { callId: string; candidate: any }, @ConnectedSocket() client: Socket) {
    client.broadcast.emit(`ice_candidate_${data.callId}`, data);
  }
}

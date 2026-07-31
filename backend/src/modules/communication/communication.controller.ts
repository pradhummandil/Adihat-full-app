import { Controller, Get, Post, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { CommunicationService } from './communication.service';

@ApiTags('Realtime Enterprise Communication & Analytics Services')
@Controller('communication')
export class CommunicationController {
  constructor(private readonly commService: CommunicationService) {}

  @Post('messages')
  @ApiOperation({ summary: 'Send Realtime Message Payload' })
  async sendMessage(@Body() messageDto: any) {
    return this.commService.sendMessage(messageDto);
  }

  @Get('conversations/:userId')
  @ApiOperation({ summary: 'Fetch User Active Conversations' })
  async getConversations(@Param('userId') userId: string) {
    return this.commService.getConversations(userId);
  }

  @Get('messages/:conversationId')
  @ApiOperation({ summary: 'Fetch Conversation Message History' })
  async getMessages(@Param('conversationId') conversationId: string) {
    return this.commService.getMessages(conversationId);
  }

  @Post('attachments')
  @ApiOperation({ summary: 'Upload Media Attachment Metadata & Execute Virus Scan Security Hook' })
  async uploadAttachment(@Body() attachmentDto: any) {
    return this.commService.uploadAttachmentMetadata(attachmentDto);
  }

  @Get('attachments/:id/signed-url')
  @ApiOperation({ summary: 'Generate Signed URL for HIPAA & ABDM Compliant Encrypted Attachment Download' })
  async getSignedUrl(@Param('id') id: string) {
    return this.commService.generateSignedUrl(id);
  }

  @Get('analytics')
  @ApiOperation({ summary: 'Fetch Enterprise Realtime Communication Telemetry & Analytics' })
  async getAnalytics() {
    return this.commService.getCommunicationAnalytics();
  }
}

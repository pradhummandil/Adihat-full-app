import { Controller, Post, Body } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { AiService } from './ai.service';

@ApiTags('Enterprise AI Services')
@Controller('ai')
export class AiController {
  constructor(private readonly aiService: AiService) {}

  @Post('query')
  @ApiOperation({ summary: 'Enterprise Gemini AI Gateway Query' })
  async queryAi(@Body() promptDto: { prompt: string; module: string; patientId?: string }) {
    return this.aiService.queryGeminiAi(
      promptDto.prompt,
      promptDto.module || 'Patient',
      promptDto.patientId,
    );
  }
}

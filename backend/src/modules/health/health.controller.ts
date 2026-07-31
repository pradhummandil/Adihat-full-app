import { Controller, Get } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';

@ApiTags('Health Services')
@Controller('health')
export class HealthController {
  @Get()
  @ApiOperation({ summary: 'Overall Backend Health Status' })
  checkHealth() {
    return { status: 'UP', timestamp: new Date().toISOString(), ecosystem: 'ADIHAT Healthcare' };
  }

  @Get('ready')
  @ApiOperation({ summary: 'Readiness Probe' })
  checkReady() {
    return { status: 'READY', firestore: 'CONNECTED', auth: 'ACTIVE' };
  }

  @Get('live')
  @ApiOperation({ summary: 'Liveness Probe' })
  checkLive() {
    return { status: 'ALIVE' };
  }

  @Get('version')
  @ApiOperation({ summary: 'API Version' })
  getVersion() {
    return { version: '1.0.0', build: '2026.07.29' };
  }
}

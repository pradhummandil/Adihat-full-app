import { Controller, Get, Post, Put, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { AdminRepository } from '../../repositories/admin.repository';

@ApiTags('SuperAdmin Governance Services')
@Controller('admin')
export class AdminController {
  constructor(private readonly adminRepository: AdminRepository) {}

  @Get('audit-logs')
  @ApiOperation({ summary: 'Fetch Real-Time Enterprise Security Audit Logs' })
  async getAuditLogs() {
    return this.adminRepository.getAuditLogs();
  }

  @Post('audit-logs')
  @ApiOperation({ summary: 'Log Enterprise Security Audit Action' })
  async createAuditLog(@Body() logDto: any) {
    return this.adminRepository.createAuditLog(logDto);
  }

  @Get('dashboard-metrics')
  @ApiOperation({ summary: 'Fetch Global Ecosystem Dashboard Aggregated Metrics' })
  async getDashboardMetrics() {
    return this.adminRepository.getDashboardMetrics();
  }

  @Put('users/:id/toggle-status')
  @ApiOperation({ summary: 'Suspend or Activate User Account Governance Status' })
  async toggleUserStatus(
    @Param('id') id: string,
    @Body() body: { isSuspended: boolean },
  ) {
    return this.adminRepository.toggleUserStatus(id, body.isSuspended || false);
  }

  @Get('analytics-summary')
  @ApiOperation({ summary: 'Fetch Global Enterprise Analytics & Revenue Summary' })
  async getAnalyticsSummary() {
    return this.adminRepository.getAnalyticsSummary();
  }
}

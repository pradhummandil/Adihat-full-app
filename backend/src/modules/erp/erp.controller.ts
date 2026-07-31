import { Controller, Get, Post, Body } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { ErpService } from './erp.service';

@ApiTags('Enterprise Hospital Resource Planning (ERP) Services')
@Controller('erp')
export class ErpController {
  constructor(private readonly erpService: ErpService) {}

  @Get('analytics')
  @ApiOperation({ summary: 'Fetch Enterprise Hospital ERP Operational Telemetry Analytics' })
  async getErpAnalytics() {
    return this.erpService.getErpAnalytics();
  }

  @Get('departments')
  @ApiOperation({ summary: 'Fetch All Hospital Organizational Departments' })
  async getDepartments() {
    return this.erpService.getDepartments();
  }

  @Get('employees')
  @ApiOperation({ summary: 'Fetch Hospital Human Resources Employee Directory' })
  async getEmployees() {
    return this.erpService.getEmployees();
  }

  @Post('assets')
  @ApiOperation({ summary: 'Register New Physical Medical/IT Hospital Asset' })
  async addAsset(@Body() dto: any) {
    return this.erpService.addAsset(dto);
  }

  @Post('purchase-order')
  @ApiOperation({ summary: 'Issue Procurement Purchase Order to Vendor' })
  async createPurchaseOrder(@Body() dto: any) {
    return this.erpService.createPurchaseOrder(dto);
  }
}

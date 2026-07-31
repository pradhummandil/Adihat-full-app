import { Controller, Get, Post, Patch, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { BillingService } from './billing.service';

@ApiTags('Enterprise Revenue Cycle & Billing Services')
@Controller()
export class BillingController {
  constructor(private readonly billingService: BillingService) {}

  @Get('billing/analytics')
  @ApiOperation({ summary: 'Fetch Enterprise Billing & Financial Telemetry Analytics' })
  async getBillingAnalytics() {
    return this.billingService.getBillingAnalytics();
  }

  @Get('billing/dashboard')
  @ApiOperation({ summary: 'Fetch Revenue Cycle Management Executive Dashboard' })
  async getRevenueDashboard() {
    return this.billingService.getRevenueDashboard();
  }

  @Get('billing/packages')
  @ApiOperation({ summary: 'Fetch Health Checkup Package Catalog & Discounts' })
  async getHealthPackages() {
    return this.billingService.getHealthPackages();
  }

  @Post('billing/invoice/calculate')
  @ApiOperation({ summary: 'Calculate Invoice Line Items, GST Tax (18%), and Package Discounts' })
  async calculateInvoiceDetails(@Body() dto: any) {
    return this.billingService.calculateInvoiceDetails(dto);
  }

  @Get('billing/invoice/:invoiceId')
  @ApiOperation({ summary: 'Fetch Invoice Details by Invoice ID' })
  async getInvoiceById(@Param('invoiceId') invoiceId: string) {
    return this.billingService.getInvoiceById(invoiceId);
  }

  @Post('billing/create')
  @ApiOperation({ summary: 'Create New Billing Invoice' })
  async createInvoice(@Body() dto: any) {
    return this.billingService.createInvoice(dto);
  }

  @Patch('billing/update')
  @ApiOperation({ summary: 'Update Existing Billing Invoice Status' })
  async updateInvoice(@Body() dto: { invoiceId: string; data: any }) {
    return this.billingService.updateInvoice(dto.invoiceId, dto.data);
  }

  @Post('payment/create')
  @ApiOperation({ summary: 'Execute Financial Payment Transaction & Generate Receipt' })
  async createPayment(@Body() dto: any) {
    return this.billingService.createPayment(dto);
  }

  @Get('billing/receipt/:paymentId')
  @ApiOperation({ summary: 'Generate Payment Receipt Reference PDF/Metadata' })
  async generateReceipt(@Param('paymentId') paymentId: string) {
    return this.billingService.generateReceipt(paymentId);
  }

  @Post('billing/refund')
  @ApiOperation({ summary: 'Process Patient Refund for Cancelled Appointment or Billing Error' })
  async processRefund(@Body() refundDto: any) {
    return this.billingService.processRefund(refundDto);
  }

  @Get('billing/outstanding/:patientId')
  @ApiOperation({ summary: 'Fetch Patient Outstanding Balance Ledger across Hospital, Lab & Pharmacy' })
  async getOutstandingBalance(@Param('patientId') patientId: string) {
    return this.billingService.getOutstandingBalance(patientId);
  }

  @Get('payment/history/:patientId')
  @ApiOperation({ summary: 'Fetch Payment Transaction History for Patient' })
  async getPaymentHistory(@Param('patientId') patientId: string) {
    return this.billingService.getPaymentHistory(patientId);
  }
}

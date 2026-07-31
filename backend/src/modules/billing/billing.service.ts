import { Injectable } from '@nestjs/common';
import { BillingRepository } from './billing.repository';

@Injectable()
export class BillingService {
  constructor(private readonly billingRepository: BillingRepository) {}

  async getInvoiceById(invoiceId: string) {
    return this.billingRepository.getInvoiceById(invoiceId);
  }

  async createInvoice(invoiceData: any) {
    return this.billingRepository.createInvoice(invoiceData);
  }

  async calculateInvoiceDetails(dto: any) {
    return this.billingRepository.calculateInvoiceDetails(dto);
  }

  async updateInvoice(invoiceId: string, updateData: any) {
    return this.billingRepository.updateInvoice(invoiceId, updateData);
  }

  async createPayment(paymentData: any) {
    return this.billingRepository.createPayment(paymentData);
  }

  async generateReceipt(paymentId: string) {
    return this.billingRepository.generateReceipt(paymentId);
  }

  async processRefund(refundData: any) {
    return this.billingRepository.processRefund(refundData);
  }

  async getOutstandingBalance(patientId: string) {
    return this.billingRepository.getOutstandingBalance(patientId);
  }

  async getHealthPackages() {
    return this.billingRepository.getHealthPackages();
  }

  async getPaymentHistory(patientId: string) {
    return this.billingRepository.getPaymentHistory(patientId);
  }

  async getRevenueDashboard() {
    return this.billingRepository.getRevenueDashboard();
  }

  async getBillingAnalytics() {
    return this.billingRepository.getBillingAnalytics();
  }
}

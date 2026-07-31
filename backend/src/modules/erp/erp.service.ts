import { Injectable } from '@nestjs/common';
import { ErpRepository } from './erp.repository';

@Injectable()
export class ErpService {
  constructor(private readonly erpRepository: ErpRepository) {}

  async getDepartments() {
    return this.erpRepository.getDepartments();
  }

  async getEmployees() {
    return this.erpRepository.getEmployees();
  }

  async addAsset(assetDto: any) {
    return this.erpRepository.addAsset(assetDto);
  }

  async createPurchaseOrder(poDto: any) {
    return this.erpRepository.createPurchaseOrder(poDto);
  }

  async getErpAnalytics() {
    return this.erpRepository.getErpAnalytics();
  }
}

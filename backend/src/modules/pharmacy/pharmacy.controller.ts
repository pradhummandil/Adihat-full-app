import { Controller, Get, Post, Put, Body, Param, Query } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { PharmacyRepository } from '../../repositories/pharmacy.repository';

@ApiTags('Pharmacy Services')
@Controller('pharmacies')
export class PharmacyController {
  constructor(private readonly pharmacyRepository: PharmacyRepository) {}

  @Get('prescriptions/:patientId')
  @ApiOperation({ summary: 'Fetch Active Patient Digital Prescriptions' })
  async getPrescriptions(@Param('patientId') patientId: string) {
    return this.pharmacyRepository.getPrescriptions(patientId);
  }

  @Get('inventory')
  @ApiOperation({ summary: 'Fetch Real-Time Pharmacy Inventory Stock' })
  async getInventory() {
    return this.pharmacyRepository.getInventory();
  }

  @Put('inventory/:code/stock')
  @ApiOperation({ summary: 'Update Medicine Inventory Stock Quantity' })
  async updateStock(
    @Param('code') code: string,
    @Body() body: { quantity: number },
  ) {
    return this.pharmacyRepository.updateStock(code, body.quantity || 1);
  }

  @Put('orders/:id/fulfill')
  @ApiOperation({ summary: 'Fulfill & Dispense Prescription Order' })
  async fulfillOrder(
    @Param('id') id: string,
    @Body() body: { status: string },
  ) {
    return this.pharmacyRepository.fulfillOrder(id, body.status || 'Dispensed');
  }

  @Get('orders/:id/delivery')
  @ApiOperation({ summary: 'Track Home Delivery Status' })
  async trackDelivery(@Param('id') id: string) {
    return this.pharmacyRepository.trackDelivery(id);
  }
}

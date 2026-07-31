import { Module } from '@nestjs/common';
import { ErpController } from './erp.controller';
import { ErpService } from './erp.service';
import { ErpRepository } from './erp.repository';

@Module({
  controllers: [ErpController],
  providers: [ErpService, ErpRepository],
  exports: [ErpService, ErpRepository],
})
export class ErpModule {}

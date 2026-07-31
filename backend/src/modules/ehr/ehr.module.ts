import { Module } from '@nestjs/common';
import { EhrController } from './ehr.controller';
import { EhrService } from './ehr.service';
import { EhrRepository } from './ehr.repository';

@Module({
  controllers: [EhrController],
  providers: [EhrService, EhrRepository],
  exports: [EhrService, EhrRepository],
})
export class EhrModule {}

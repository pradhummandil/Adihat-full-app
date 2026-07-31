import { Module } from '@nestjs/common';
import { GovernmentController } from './government.controller';
import { GovernmentService } from './government.service';
import { GovernmentRepository } from './government.repository';

@Module({
  controllers: [GovernmentController],
  providers: [GovernmentService, GovernmentRepository],
  exports: [GovernmentService, GovernmentRepository],
})
export class GovernmentModule {}

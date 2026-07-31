import { Module } from '@nestjs/common';
import { RpmController } from './rpm.controller';
import { RpmService } from './rpm.service';
import { RpmRepository } from './rpm.repository';

@Module({
  controllers: [RpmController],
  providers: [RpmService, RpmRepository],
  exports: [RpmService, RpmRepository],
})
export class RpmModule {}

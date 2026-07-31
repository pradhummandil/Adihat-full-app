import { Module } from '@nestjs/common';
import { WearablesController } from './wearables.controller';
import { WearablesService } from './wearables.service';
import { WearablesRepository } from './wearables.repository';

@Module({
  controllers: [WearablesController],
  providers: [WearablesService, WearablesRepository],
  exports: [WearablesService, WearablesRepository],
})
export class WearablesModule {}

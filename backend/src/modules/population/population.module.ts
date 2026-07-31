import { Module } from '@nestjs/common';
import { PopulationController } from './population.controller';
import { PopulationService } from './population.service';
import { PopulationRepository } from './population.repository';

@Module({
  controllers: [PopulationController],
  providers: [PopulationService, PopulationRepository],
  exports: [PopulationService, PopulationRepository],
})
export class PopulationModule {}

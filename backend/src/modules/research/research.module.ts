import { Module } from '@nestjs/common';
import { ResearchController } from './research.controller';
import { ResearchService } from './research.service';
import { ResearchRepository } from './research.repository';

@Module({
  controllers: [ResearchController],
  providers: [ResearchService, ResearchRepository],
  exports: [ResearchService, ResearchRepository],
})
export class ResearchModule {}

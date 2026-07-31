import { Module } from '@nestjs/common';
import { ImagingController } from './imaging.controller';
import { ImagingService } from './imaging.service';
import { ImagingRepository } from './imaging.repository';

@Module({
  controllers: [ImagingController],
  providers: [ImagingService, ImagingRepository],
  exports: [ImagingService, ImagingRepository],
})
export class ImagingModule {}

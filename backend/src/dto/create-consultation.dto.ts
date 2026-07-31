import { IsString, IsNotEmpty, IsOptional } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class CreateConsultationDto {
  @ApiProperty({ example: 'PADHE35100', description: 'Patient ID' })
  @IsString()
  @IsNotEmpty()
  patientId: string;

  @ApiProperty({ example: 'DOC-101', description: 'Doctor ID' })
  @IsString()
  @IsNotEmpty()
  doctorId: string;

  @ApiProperty({ example: 'Patient reports mild chest tightness.', description: 'Clinical Symptoms' })
  @IsString()
  @IsNotEmpty()
  symptoms: string;

  @ApiProperty({ example: 'BP 135/85 mmHg, Pulse 76 BPM', description: 'Recorded Vitals' })
  @IsString()
  @IsOptional()
  vitals?: string;

  @ApiProperty({ example: 'Essential Primary Hypertension', description: 'Diagnosis' })
  @IsString()
  @IsOptional()
  diagnosis?: string;
}

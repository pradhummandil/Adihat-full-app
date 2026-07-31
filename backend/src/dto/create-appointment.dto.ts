import { IsString, IsNotEmpty, IsOptional } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class CreateAppointmentDto {
  @ApiProperty({ example: 'PADHE35100', description: 'Patient ID' })
  @IsString()
  @IsNotEmpty()
  patientId: string;

  @ApiProperty({ example: 'DOC-101', description: 'Doctor ID' })
  @IsString()
  @IsNotEmpty()
  doctorId: string;

  @ApiProperty({ example: 'Today', description: 'Consultation Date' })
  @IsString()
  @IsNotEmpty()
  date: string;

  @ApiProperty({ example: '11:30 AM', description: 'Time Slot' })
  @IsString()
  @IsNotEmpty()
  timeSlot: string;

  @ApiProperty({ example: 'Physical', description: 'Consultation Type' })
  @IsString()
  @IsOptional()
  consultationType?: string;
}

import { IsString, IsNotEmpty, IsArray } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class CreatePrescriptionDto {
  @ApiProperty({ example: 'PADHE35100', description: 'Patient ID' })
  @IsString()
  @IsNotEmpty()
  patientId: string;

  @ApiProperty({ example: 'Dr. John', description: 'Doctor Name' })
  @IsString()
  @IsNotEmpty()
  doctorName: string;

  @ApiProperty({
    example: [{ medicineName: 'Amlodipine 5mg', dosage: '1 daily after meal', duration: '30 days' }],
    description: 'Medicines List',
  })
  @IsArray()
  @IsNotEmpty()
  medicines: any[];
}

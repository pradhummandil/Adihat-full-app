import { IsString, IsNotEmpty, IsArray } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class CreateLabOrderDto {
  @ApiProperty({ example: 'PADHE35100', description: 'Patient ID' })
  @IsString()
  @IsNotEmpty()
  patientId: string;

  @ApiProperty({ example: 'Biochemistry', description: 'Lab Department' })
  @IsString()
  @IsNotEmpty()
  department: string;

  @ApiProperty({ example: 'Emergency', description: 'Order Priority (Normal, Priority, Emergency)' })
  @IsString()
  @IsNotEmpty()
  priority: string;

  @ApiProperty({ example: ['HbA1c', 'Lipid Profile'], description: 'Requested Tests' })
  @IsArray()
  @IsNotEmpty()
  requestedTests: string[];
}

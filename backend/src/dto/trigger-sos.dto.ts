import { IsString, IsNotEmpty } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class TriggerSosDto {
  @ApiProperty({ example: 'PADHE35100', description: 'Patient ID' })
  @IsString()
  @IsNotEmpty()
  patientId: string;

  @ApiProperty({ example: 'Cardiac', description: 'Emergency Type' })
  @IsString()
  @IsNotEmpty()
  emergencyType: string;

  @ApiProperty({ example: 'Critical Level 1', description: 'Severity Level' })
  @IsString()
  @IsNotEmpty()
  severityLevel: string;

  @ApiProperty({ example: 'Sector 4 Highway Crossing', description: 'Location Address' })
  @IsString()
  @IsNotEmpty()
  locationAddress: string;
}

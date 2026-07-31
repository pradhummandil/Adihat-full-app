import { IsString, IsOptional, IsNumber, IsArray } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class UpdatePatientDto {
  @ApiProperty({ example: 'Prashant Pradhan', description: 'Patient Full Name' })
  @IsString()
  @IsOptional()
  name?: string;

  @ApiProperty({ example: 'O+', description: 'Blood Group' })
  @IsString()
  @IsOptional()
  bloodGroup?: string;

  @ApiProperty({ example: 30, description: 'Age' })
  @IsNumber()
  @IsOptional()
  age?: number;

  @ApiProperty({ example: ['Hypertension'], description: 'Chronic Conditions List' })
  @IsArray()
  @IsOptional()
  chronicConditions?: string[];

  @ApiProperty({ example: ['Penicillin'], description: 'Allergies List' })
  @IsArray()
  @IsOptional()
  allergies?: string[];
}

import { Controller, Get, Post, Body, Query } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { PopulationService } from './population.service';

@ApiTags('Enterprise Population Health Intelligence Services')
@Controller('population')
export class PopulationController {
  constructor(private readonly populationService: PopulationService) {}

  @Get('analytics')
  @ApiOperation({ summary: 'Fetch Enterprise Population Health Telemetry & Analytics' })
  async getPopulationAnalytics() {
    return this.populationService.getPopulationAnalytics();
  }

  @Get('dashboard')
  @ApiOperation({ summary: 'Fetch Population Health Intelligence Executive Telemetry Dashboard' })
  async getDashboardMetrics() {
    return this.populationService.getDashboardMetrics();
  }

  @Get('cohorts')
  @ApiOperation({ summary: 'Fetch Active Population Risk Cohorts' })
  async getCohorts() {
    return this.populationService.getCohorts();
  }

  @Post('cohort')
  @ApiOperation({ summary: 'Create New Patient Risk Cohort Segment' })
  async createCohort(@Body() dto: any) {
    return this.populationService.createCohort(dto);
  }

  @Get('risk')
  @ApiOperation({ summary: 'Fetch Population Health Risk Score Stratification by Patient ID' })
  async getPatientRiskScore(@Query('patientId') patientId: string) {
    return this.populationService.getPatientRiskScore(patientId);
  }

  @Get('heatmaps')
  @ApiOperation({ summary: 'Fetch GIS Disease Density Heatmaps & Vector Hotspots' })
  async getDiseaseHeatmaps() {
    return this.populationService.getDiseaseHeatmaps();
  }

  @Get('risk-clusters')
  @ApiOperation({ summary: 'Fetch High-Risk Patient Stratification Clusters' })
  async getRiskClusters() {
    return this.populationService.getRiskClusters();
  }

  @Get('vaccinations')
  @ApiOperation({ summary: 'Fetch Immunization Coverage & Vaccine Statistics' })
  async getVaccinationStats() {
    return this.populationService.getVaccinationStats();
  }

  @Get('demographics')
  @ApiOperation({ summary: 'Fetch Demographics Analytics (Age Brackets & Gender Distribution)' })
  async getDemographicsAnalytics() {
    return this.populationService.getDemographicsAnalytics();
  }

  @Get('regional-reports')
  @ApiOperation({ summary: 'Fetch Regional Health & State Hospitalization Reports' })
  async getRegionalReports() {
    return this.populationService.getRegionalReports();
  }

  @Get('outbreaks')
  @ApiOperation({ summary: 'Fetch AI Predictive Outbreak Monitoring & Early Warning Alerts' })
  async getPredictiveOutbreakAlerts() {
    return this.populationService.getPredictiveOutbreakAlerts();
  }
}

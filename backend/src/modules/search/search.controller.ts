import { Controller, Get, Post, Delete, Query, Body } from '@nestjs/common';
import { ApiTags, ApiOperation, ApiQuery } from '@nestjs/swagger';
import { SearchService } from './search.service';

@ApiTags('Global Search Engine')
@Controller('search')
export class SearchController {
  constructor(private readonly searchService: SearchService) {}

  @Get()
  @ApiOperation({ summary: 'Global Search across 9 Entity Types (Patients, Doctors, Hospitals, Labs, Medicines, Appointments, Emergencies, Audit Logs, Prescriptions)' })
  @ApiQuery({ name: 'q', required: false, description: 'Search term or query string' })
  @ApiQuery({ name: 'type', required: false, description: 'Filter by category (patients, doctors, hospitals, labs, medicines, appointments, emergencies, auditLogs, prescriptions)' })
  @ApiQuery({ name: 'limit', required: false, description: 'Max items to return (default 20)' })
  @ApiQuery({ name: 'offset', required: false, description: 'Pagination offset (default 0)' })
  async searchEverything(
    @Query('q') query: string,
    @Query('type') type: string,
    @Query('limit') limit?: string,
    @Query('offset') offset?: string,
  ) {
    const l = limit ? parseInt(limit, 10) : 20;
    const o = offset ? parseInt(offset, 10) : 0;
    return this.searchService.search(query || '', type, l, o);
  }

  @Get('autocomplete')
  @ApiOperation({ summary: 'Search Query Autocomplete & Suggestions' })
  @ApiQuery({ name: 'q', required: false, description: 'Query prefix' })
  async autocomplete(@Query('q') query: string) {
    return this.searchService.autocomplete(query || '');
  }

  @Get('recent')
  @ApiOperation({ summary: 'Fetch User Recent Searches' })
  @ApiQuery({ name: 'userId', required: false, description: 'User ID' })
  async getRecent(@Query('userId') userId: string) {
    const uid = userId || 'PADHE35100';
    return this.searchService.getRecentSearches(uid);
  }

  @Post('recent')
  @ApiOperation({ summary: 'Add Item to User Recent Searches' })
  async addRecent(@Body() body: { userId?: string; query: string; category?: string }) {
    const uid = body.userId || 'PADHE35100';
    return this.searchService.addRecentSearch(uid, body.query, body.category);
  }

  @Delete('recent')
  @ApiOperation({ summary: 'Clear User Recent Searches' })
  @ApiQuery({ name: 'userId', required: false, description: 'User ID' })
  async clearRecent(@Query('userId') userId: string) {
    const uid = userId || 'PADHE35100';
    return this.searchService.clearRecentSearches(uid);
  }

  @Get('fhir')
  @ApiOperation({ summary: 'FHIR R4 Standardized Search returning FHIR Bundle' })
  @ApiQuery({ name: 'q', required: false, description: 'Query string' })
  @ApiQuery({ name: 'resourceType', required: false, description: 'FHIR Resource Type filter (Patient, Practitioner, Organization, etc.)' })
  async searchFhir(
    @Query('q') query: string,
    @Query('resourceType') resourceType: string,
  ) {
    return this.searchService.searchFhir(query || '', resourceType);
  }
}

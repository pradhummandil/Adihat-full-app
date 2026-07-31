import { Controller, Get, Post, Body, Param, Query } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { MarketplaceService } from './marketplace.service';

@ApiTags('Enterprise Healthcare Marketplace & Instant Online Booking Services')
@Controller('marketplace')
export class MarketplaceController {
  constructor(private readonly marketplaceService: MarketplaceService) {}

  @Get('search')
  @ApiOperation({ summary: 'Search Healthcare Marketplace across Hospitals, Doctors, Labs, Pharmacies, Packages' })
  async searchMarketplace(@Query('category') category?: string, @Query('q') query?: string) {
    return this.marketplaceService.searchMarketplace(category, query);
  }

  @Post('ai-match')
  @ApiOperation({ summary: 'Gemini AI Symptom-to-Specialty Provider & Hospital Matcher' })
  async matchAiProviders(@Body() body: { symptoms: string }) {
    return this.marketplaceService.matchAiProviders(body.symptoms);
  }

  @Get('provider/:id')
  @ApiOperation({ summary: 'Fetch Provider Profile, Availability Slots & Verified Patient Reviews' })
  async getProviderDetails(@Param('id') providerId: string) {
    return this.marketplaceService.getProviderDetails(providerId);
  }

  @Post('book')
  @ApiOperation({ summary: 'Execute Instant Online Booking for Appointments, Labs, or Packages' })
  async bookService(@Body() bookingDto: any) {
    return this.marketplaceService.bookService(bookingDto);
  }

  @Post('reviews')
  @ApiOperation({ summary: 'Submit Verified Patient Rating & Review for Healthcare Provider' })
  async addReview(@Body() reviewDto: any) {
    return this.marketplaceService.addReview(reviewDto);
  }

  @Get('recommendations/:patientId')
  @ApiOperation({ summary: 'Fetch Personalized Healthcare Provider & Package Recommendations' })
  async getPersonalizedRecommendations(@Param('patientId') patientId: string) {
    return this.marketplaceService.getPersonalizedRecommendations(patientId);
  }

  @Get('analytics')
  @ApiOperation({ summary: 'Fetch Healthcare Marketplace Telemetry & Analytics' })
  async getMarketplaceAnalytics() {
    return this.marketplaceService.getMarketplaceAnalytics();
  }
}

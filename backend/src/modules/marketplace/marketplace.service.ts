import { Injectable } from '@nestjs/common';
import { MarketplaceRepository } from './marketplace.repository';

@Injectable()
export class MarketplaceService {
  constructor(private readonly marketplaceRepository: MarketplaceRepository) {}

  async searchMarketplace(category?: string, query?: string) {
    return this.marketplaceRepository.searchMarketplace(category, query);
  }

  async matchAiProviders(symptoms: string) {
    return this.marketplaceRepository.matchAiProviders(symptoms);
  }

  async getProviderDetails(providerId: string) {
    return this.marketplaceRepository.getProviderDetails(providerId);
  }

  async bookService(bookingDto: any) {
    return this.marketplaceRepository.bookService(bookingDto);
  }

  async addReview(reviewDto: any) {
    return this.marketplaceRepository.addReview(reviewDto);
  }

  async getPersonalizedRecommendations(patientId: string) {
    return this.marketplaceRepository.getPersonalizedRecommendations(patientId);
  }

  async getMarketplaceAnalytics() {
    return this.marketplaceRepository.getMarketplaceAnalytics();
  }
}

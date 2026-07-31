import { Module } from '@nestjs/common';
import { HealthController } from './modules/health/health.controller';
import { PatientController } from './modules/patient/patient.controller';
import { DoctorController } from './modules/doctor/doctor.controller';
import { HospitalController } from './modules/hospital/hospital.controller';
import { LaboratoryController } from './modules/laboratory/laboratory.controller';
import { PharmacyController } from './modules/pharmacy/pharmacy.controller';
import { AmbulanceController } from './modules/ambulance/ambulance.controller';
import { AdminController } from './modules/admin/admin.controller';
import { AppointmentController } from './modules/appointment/appointment.controller';
import { AiController } from './modules/ai/ai.controller';
import { NotificationController } from './modules/notification/notification.controller';
import { SchedulerController } from './modules/scheduler/scheduler.controller';
import { CommunicationController } from './modules/communication/communication.controller';
import { TelemedicineController } from './modules/telemedicine/telemedicine.controller';
import { SearchController } from './modules/search/search.controller';
import { DocumentsController } from './modules/documents/documents.controller';
import { AuthModule } from './modules/auth/auth.module';
import { EhrModule } from './modules/ehr/ehr.module';
import { ImagingModule } from './modules/imaging/imaging.module';
import { BillingModule } from './modules/billing/billing.module';
import { ErpModule } from './modules/erp/erp.module';
import { PopulationModule } from './modules/population/population.module';
import { WorkflowModule } from './modules/workflow/workflow.module';
import { SearchModule } from './modules/search/search.module';
import { DocumentsModule } from './modules/documents/documents.module';
import { InsuranceModule } from './modules/insurance/insurance.module';
import { WearablesModule } from './modules/wearables/wearables.module';
import { RpmModule } from './modules/rpm/rpm.module';
import { ResearchModule } from './modules/research/research.module';
import { GovernmentModule } from './modules/government/government.module';
import { MarketplaceModule } from './modules/marketplace/marketplace.module';
import { PatientRepository } from './repositories/patient.repository';
import { DoctorRepository } from './repositories/doctor.repository';
import { AppointmentRepository } from './repositories/appointment.repository';
import { HospitalRepository } from './repositories/hospital.repository';
import { LaboratoryRepository } from './repositories/laboratory.repository';
import { PharmacyRepository } from './repositories/pharmacy.repository';
import { AmbulanceRepository } from './repositories/ambulance.repository';
import { AdminRepository } from './repositories/admin.repository';
import { LoggerService } from './common/logging/logger.service';
import { AiService } from './modules/ai/ai.service';
import { NotificationService } from './modules/notification/notification.service';
import { SchedulerService } from './modules/scheduler/scheduler.service';
import { CommunicationService } from './modules/communication/communication.service';
import { TelemedicineService } from './modules/telemedicine/telemedicine.service';
import { SearchService } from './modules/search/search.service';
import { DocumentsService } from './modules/documents/documents.service';
import { CommunicationGateway } from './modules/communication/communication.gateway';
import { TelemedicineGateway } from './modules/telemedicine/telemedicine.gateway';
import { EventsGateway } from './gateway/events.gateway';

@Module({
  imports: [AuthModule, SearchModule, DocumentsModule, InsuranceModule, WearablesModule, RpmModule, ResearchModule, GovernmentModule, MarketplaceModule],
  controllers: [
    HealthController,
    PatientController,
    DoctorController,
    HospitalController,
    LaboratoryController,
    PharmacyController,
    AmbulanceController,
    AdminController,
    AppointmentController,
    AiController,
    NotificationController,
    SchedulerController,
    CommunicationController,
    TelemedicineController,
    SearchController,
    DocumentsController,
  ],
  providers: [
    PatientRepository,
    DoctorRepository,
    AppointmentRepository,
    HospitalRepository,
    LaboratoryRepository,
    PharmacyRepository,
    AmbulanceRepository,
    AdminRepository,
    LoggerService,
    AiService,
    NotificationService,
    SchedulerService,
    CommunicationService,
    TelemedicineService,
    SearchService,
    DocumentsService,
    CommunicationGateway,
    TelemedicineGateway,
    EventsGateway,
  ],
})
export class AppModule {}

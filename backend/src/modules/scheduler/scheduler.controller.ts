import { Controller, Post } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { SchedulerService } from './scheduler.service';

@ApiTags('Scheduler & Automated Cron Services')
@Controller('scheduler')
export class SchedulerController {
  constructor(private readonly schedulerService: SchedulerService) {}

  @Post('medication-reminders')
  @ApiOperation({ summary: 'Trigger Medication Refill & Daily Dose Reminders' })
  async triggerMedicationReminders() {
    return this.schedulerService.runMedicationReminders();
  }

  @Post('appointment-reminders')
  @ApiOperation({ summary: 'Trigger Upcoming Consultation Reminders' })
  async triggerAppointmentReminders() {
    return this.schedulerService.runAppointmentReminders();
  }

  @Post('nightly-cleanup')
  @ApiOperation({ summary: 'Execute Nightly System Maintenance & Cache Purge' })
  async triggerNightlyCleanup() {
    return this.schedulerService.runNightlyCleanup();
  }
}

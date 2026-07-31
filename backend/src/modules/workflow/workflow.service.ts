import { Injectable } from '@nestjs/common';
import { WorkflowRepository } from './workflow.repository';

@Injectable()
export class WorkflowService {
  constructor(private readonly workflowRepository: WorkflowRepository) {}

  async createWorkflow(dto: any) {
    return this.workflowRepository.createWorkflow(dto);
  }

  async getWorkflows() {
    return this.workflowRepository.getWorkflows();
  }

  async runWorkflow(dto: any) {
    return this.workflowRepository.runWorkflow(dto);
  }

  async getHistory() {
    return this.workflowRepository.getHistory();
  }
}

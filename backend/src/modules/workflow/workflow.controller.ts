import { Controller, Get, Post, Body } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { WorkflowService } from './workflow.service';

@ApiTags('Enterprise Workflow Automation Services')
@Controller('workflows')
export class WorkflowController {
  constructor(private readonly workflowService: WorkflowService) {}

  @Post()
  @ApiOperation({ summary: 'Create & Register New Workflow Automation Template' })
  async createWorkflow(@Body() dto: any) {
    return this.workflowService.createWorkflow(dto);
  }

  @Get()
  @ApiOperation({ summary: 'Fetch All Registered Workflow Automation Templates' })
  async getWorkflows() {
    return this.workflowService.getWorkflows();
  }

  @Post('run')
  @ApiOperation({ summary: 'Execute Trigger-Based Workflow Automation Node Sequence' })
  async runWorkflow(@Body() dto: any) {
    return this.workflowService.runWorkflow(dto);
  }

  @Get('history')
  @ApiOperation({ summary: 'Fetch Execution History Logs of Automated Workflows' })
  async getHistory() {
    return this.workflowService.getHistory();
  }
}

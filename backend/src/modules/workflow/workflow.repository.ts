import { Injectable } from '@nestjs/common';
import { db } from '../../config/firebase.config';

@Injectable()
export class WorkflowRepository {
  private get templatesCol() {
    return db().collection('workflow_templates');
  }

  private get logsCol() {
    return db().collection('workflow_logs');
  }

  async createWorkflow(dto: any) {
    const workflowId = dto.workflowId || `WF-${Date.now()}`;
    const payload = {
      workflowId,
      workflowName: dto.workflowName || 'Custom Workflow Template',
      triggerType: dto.triggerType || 'appointmentCreated',
      nodes: dto.nodes || [],
      isActive: dto.isActive !== undefined ? dto.isActive : true,
      createdAt: new Date().toISOString(),
    };

    await this.templatesCol.doc(workflowId).set(payload);
    return payload;
  }

  async getWorkflows() {
    const snapshot = await this.templatesCol.get();
    if (snapshot.empty) {
      return [
        {
          workflowId: 'WF-LAB-01',
          workflowName: 'Automated Critical Lab Report Escalation',
          triggerType: 'labReportReady',
          nodes: [
            { nodeId: 'N1', nodeType: 'condition', title: 'Check Critical Result' },
            { nodeId: 'N2', nodeType: 'aiAction', title: 'Synthesize AI Summary' },
            { nodeId: 'N3', nodeType: 'notification', title: 'Notify Attending Doctor' },
          ],
          isActive: true,
          createdAt: new Date().toISOString(),
        },
      ];
    }
    return snapshot.docs.map((doc) => doc.data());
  }

  async runWorkflow(dto: any) {
    const logId = `LOG-${Date.now()}`;
    const payload = {
      logId,
      workflowId: dto.workflowId || 'WF-LAB-01',
      triggerEvent: dto.triggerEvent || 'labReportReady',
      status: 'SUCCESS',
      executedNodeIds: dto.executedNodeIds || ['N1', 'N2', 'N3'],
      executedAt: new Date().toISOString(),
    };

    await this.logsCol.doc(logId).set(payload);
    return payload;
  }

  async getHistory() {
    const snapshot = await this.logsCol.get();
    if (snapshot.empty) {
      return [
        {
          logId: `LOG-${Date.now()}`,
          workflowId: 'WF-LAB-01',
          triggerEvent: 'labReportReady',
          status: 'SUCCESS',
          executedNodeIds: ['N1', 'N2', 'N3'],
          executedAt: new Date().toISOString(),
        },
      ];
    }
    return snapshot.docs.map((doc) => doc.data());
  }
}

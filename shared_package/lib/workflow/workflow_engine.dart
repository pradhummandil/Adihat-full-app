import 'package:flutter/foundation.dart';
import 'workflow_models.dart';
import '../ai/ai_engine.dart';
import '../services/notification_service.dart';

class SharedWorkflowEngine {
  static final List<WorkflowTemplateModel> _templates = [
    WorkflowTemplateModel(
      workflowId: 'WF-LAB-01',
      workflowName: 'Automated Critical Lab Report Escalation',
      triggerType: WorkflowTriggerType.labReportReady,
      nodes: [
        WorkflowNode(nodeId: 'N1', nodeType: WorkflowNodeType.condition, title: 'Check Critical Result', config: {'threshold': 'CRITICAL'}),
        WorkflowNode(nodeId: 'N2', nodeType: WorkflowNodeType.aiAction, title: 'Synthesize AI Summary', config: {'model': 'ClinicalReasoningEngine'}),
        WorkflowNode(nodeId: 'N3', nodeType: WorkflowNodeType.notification, title: 'Notify Attending Doctor', config: {'channel': 'PUSH'}),
      ],
      createdAt: DateTime.now(),
    ),
    WorkflowTemplateModel(
      workflowId: 'WF-SOS-01',
      workflowName: 'Emergency SOS Auto-Dispatch & Bed Lock',
      triggerType: WorkflowTriggerType.sosTriggered,
      nodes: [
        WorkflowNode(nodeId: 'N10', nodeType: WorkflowNodeType.roleAssignment, title: 'Assign Paramedic Team', config: {'role': 'PARAMEDIC_LEAD'}),
        WorkflowNode(nodeId: 'N11', nodeType: WorkflowNodeType.firestoreUpdate, title: 'Reserve Emergency Trauma Bed', config: {'collection': 'beds'}),
      ],
      createdAt: DateTime.now(),
    ),
  ];

  static final List<WorkflowExecutionLog> _executionLogs = [];

  static Future<WorkflowExecutionLog> executeTrigger(WorkflowTriggerType trigger, Map<String, dynamic> eventPayload) async {
    debugPrint('SharedWorkflowEngine: Triggering workflow execution for ${trigger.name.toUpperCase()}');

    final activeWorkflows = _templates.where((w) => w.triggerType == trigger && w.isActive).toList();
    final executedNodeIds = <String>[];

    for (final workflow in activeWorkflows) {
      for (final node in workflow.nodes) {
        executedNodeIds.add(node.nodeId);

        switch (node.nodeType) {
          case WorkflowNodeType.notification:
            await SharedNotificationService.showNotification(
              title: 'Workflow Automation: ${node.title}',
              body: 'Automated action triggered for ${trigger.name}',
            );
            break;

          case WorkflowNodeType.aiAction:
            await EnterpriseAiEngine.queryAi(
              prompt: 'Workflow AI Action for ${trigger.name}',
              contextModule: 'WorkflowEngine',
              patientId: eventPayload['patientId'] ?? 'PADHE35100',
            );
            break;

          default:
            debugPrint('SharedWorkflowEngine: Executed node ${node.nodeId} (${node.nodeType.name})');
            break;
        }
      }
    }

    final log = WorkflowExecutionLog(
      logId: 'LOG-${DateTime.now().millisecondsSinceEpoch}',
      workflowId: activeWorkflows.isNotEmpty ? activeWorkflows.first.workflowId : 'WF-DEFAULT',
      triggerEvent: trigger.name,
      status: 'SUCCESS',
      executedNodeIds: executedNodeIds,
      executedAt: DateTime.now(),
    );

    _executionLogs.add(log);
    return log;
  }

  static List<WorkflowTemplateModel> getTemplates() => _templates;
  static List<WorkflowExecutionLog> getHistory() => _executionLogs;
}

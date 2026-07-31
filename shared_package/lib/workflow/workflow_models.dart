enum WorkflowTriggerType {
  appointmentCreated,
  labReportReady,
  prescriptionIssued,
  sosTriggered,
  bedAvailable,
  medicineOutOfStock,
  paymentCompleted,
}

enum WorkflowNodeType {
  condition,
  delay,
  notification,
  firestoreUpdate,
  aiAction,
  webhook,
  approval,
  roleAssignment,
}

class WorkflowNode {
  final String nodeId;
  final WorkflowNodeType nodeType;
  final String title;
  final Map<String, dynamic> config;

  WorkflowNode({
    required this.nodeId,
    required this.nodeType,
    required this.title,
    required this.config,
  });

  Map<String, dynamic> toJson() => {
        'nodeId': nodeId,
        'nodeType': nodeType.name,
        'title': title,
        'config': config,
      };
}

class WorkflowTemplateModel {
  final String workflowId;
  final String workflowName;
  final WorkflowTriggerType triggerType;
  final List<WorkflowNode> nodes;
  final bool isActive;
  final DateTime createdAt;

  WorkflowTemplateModel({
    required this.workflowId,
    required this.workflowName,
    required this.triggerType,
    required this.nodes,
    this.isActive = true,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'workflowId': workflowId,
        'workflowName': workflowName,
        'triggerType': triggerType.name,
        'nodes': nodes.map((n) => n.toJson()).toList(),
        'isActive': isActive,
        'createdAt': createdAt.toIso8601String(),
      };
}

class WorkflowExecutionLog {
  final String logId;
  final String workflowId;
  final String triggerEvent;
  final String status; // SUCCESS, FAILED, RUNNING
  final List<String> executedNodeIds;
  final DateTime executedAt;

  WorkflowExecutionLog({
    required this.logId,
    required this.workflowId,
    required this.triggerEvent,
    required this.status,
    required this.executedNodeIds,
    required this.executedAt,
  });

  Map<String, dynamic> toJson() => {
        'logId': logId,
        'workflowId': workflowId,
        'triggerEvent': triggerEvent,
        'status': status,
        'executedNodeIds': executedNodeIds,
        'executedAt': executedAt.toIso8601String(),
      };
}

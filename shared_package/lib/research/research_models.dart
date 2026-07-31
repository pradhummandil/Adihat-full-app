/// Trial Phase Enum
enum TrialPhase {
  phase1,
  phase2,
  phase3,
  phase4,
}

/// Trial Status Enum
enum TrialStatus {
  recruiting,
  active,
  suspended,
  completed,
}

/// Clinical Trial Model
class ClinicalTrial {
  final String trialId;
  final String protocolNumber;
  final String title;
  final String sponsorName;
  final String therapeuticArea;
  final TrialPhase phase;
  final TrialStatus status;
  final int enrolledCount;
  final int targetEnrollment;
  final List<String> inclusionCriteria;
  final List<String> exclusionCriteria;
  final String startDate;
  final String estimatedCompletionDate;

  ClinicalTrial({
    required this.trialId,
    required this.protocolNumber,
    required this.title,
    required this.sponsorName,
    required this.therapeuticArea,
    required this.phase,
    required this.status,
    required this.enrolledCount,
    required this.targetEnrollment,
    required this.inclusionCriteria,
    required this.exclusionCriteria,
    required this.startDate,
    required this.estimatedCompletionDate,
  });

  Map<String, dynamic> toJson() => {
        'trialId': trialId,
        'protocolNumber': protocolNumber,
        'title': title,
        'sponsorName': sponsorName,
        'therapeuticArea': therapeuticArea,
        'phase': phase.name,
        'status': status.name,
        'enrolledCount': enrolledCount,
        'targetEnrollment': targetEnrollment,
        'inclusionCriteria': inclusionCriteria,
        'exclusionCriteria': exclusionCriteria,
        'startDate': startDate,
        'estimatedCompletionDate': estimatedCompletionDate,
      };
}

/// Patient Trial Participant Model
class TrialParticipant {
  final String participantId;
  final String trialId;
  final String patientId;
  final String patientName;
  final double eligibilityScore;
  final bool consentSigned;
  final String consentDate;
  final String currentMilestone;
  final DateTime enrolledAt;

  TrialParticipant({
    required this.participantId,
    required this.trialId,
    required this.patientId,
    required this.patientName,
    required this.eligibilityScore,
    required this.consentSigned,
    required this.consentDate,
    required this.currentMilestone,
    required this.enrolledAt,
  });

  Map<String, dynamic> toJson() => {
        'participantId': participantId,
        'trialId': trialId,
        'patientId': patientId,
        'patientName': patientName,
        'eligibilityScore': eligibilityScore,
        'consentSigned': consentSigned,
        'consentDate': consentDate,
        'currentMilestone': currentMilestone,
        'enrolledAt': enrolledAt.toIso8601String(),
      };
}

/// Trial Milestone Timeline Model
class TrialTimelineMilestone {
  final String milestoneId;
  final String trialId;
  final String title;
  final String status; // COMPLETED, IN_PROGRESS, PENDING
  final String targetDate;
  final String? completedDate;

  TrialTimelineMilestone({
    required this.milestoneId,
    required this.trialId,
    required this.title,
    required this.status,
    required this.targetDate,
    this.completedDate,
  });

  Map<String, dynamic> toJson() => {
        'milestoneId': milestoneId,
        'trialId': trialId,
        'title': title,
        'status': status,
        'targetDate': targetDate,
        'completedDate': completedDate,
      };
}

/// Trial Audit Log Item Model
class TrialAuditLogItem {
  final String logId;
  final String trialId;
  final String action;
  final String actorId;
  final String actorRole;
  final String details;
  final DateTime timestamp;

  TrialAuditLogItem({
    required this.logId,
    required this.trialId,
    required this.action,
    required this.actorId,
    required this.actorRole,
    required this.details,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'logId': logId,
        'trialId': trialId,
        'action': action,
        'actorId': actorId,
        'actorRole': actorRole,
        'details': details,
        'timestamp': timestamp.toIso8601String(),
      };
}

import 'package:flutter/foundation.dart';
import 'research_models.dart';

/// Clinical Research Core Platform Service
class ClinicalResearchPlatformService {
  static final List<ClinicalTrial> _trials = [
    ClinicalTrial(
      trialId: 'TRIAL-101',
      protocolNumber: 'CT-2026-CARDIO-09',
      title: 'Phase III Trial of Novel SGLT2 Inhibitor in Heart Failure with Preserved Ejection Fraction (HFpEF)',
      sponsorName: 'ADIHAT Precision Therapeutics',
      therapeuticArea: 'Cardiology',
      phase: TrialPhase.phase3,
      status: TrialStatus.recruiting,
      enrolledCount: 312,
      targetEnrollment: 500,
      inclusionCriteria: ['Age 18-80', 'LVEF >= 50%', 'NYHA Class II-IV', 'NT-proBNP > 300 pg/mL'],
      exclusionCriteria: ['End-stage renal disease (eGFR < 15)', 'Severe hepatic impairment'],
      startDate: '15/01/2026',
      estimatedCompletionDate: '31/12/2027',
    ),
    ClinicalTrial(
      trialId: 'TRIAL-102',
      protocolNumber: 'CT-2026-ONCO-14',
      title: 'Phase II Immunotherapy Combination Study for Advanced Non-Small Cell Lung Cancer (NSCLC)',
      sponsorName: 'Global Oncology Research Consortium',
      therapeuticArea: 'Oncology',
      phase: TrialPhase.phase2,
      status: TrialStatus.recruiting,
      enrolledCount: 84,
      targetEnrollment: 120,
      inclusionCriteria: ['Histologically confirmed NSCLC', 'PD-L1 Expression >= 1%', 'ECOG 0-1'],
      exclusionCriteria: ['Active autoimmune disease', 'Prior anti-PD-1 therapy'],
      startDate: '01/03/2026',
      estimatedCompletionDate: '30/06/2027',
    ),
  ];

  static final List<TrialAuditLogItem> _auditLogs = [
    TrialAuditLogItem(
      logId: 'AUD-901',
      trialId: 'TRIAL-101',
      action: 'PARTICIPANT_ENROLLED',
      actorId: 'INVESTIGATOR-101',
      actorRole: 'Principal Investigator',
      details: 'Patient Robert Chen enrolled in Phase III trial after 94.5% Gemini AI match.',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  static Future<List<ClinicalTrial>> getClinicalTrials() async {
    return _trials;
  }

  static Future<Map<String, dynamic>> matchPatientEligibility(String patientId, String trialId) async {
    debugPrint('ClinicalResearchPlatformService: Matching eligibility for $patientId in $trialId');
    return {
      'patientId': patientId,
      'trialId': trialId,
      'matchScorePercentage': 94.5,
      'eligibilityStatus': 'HIGHLY_ELIGIBLE',
      'matchedCriteria': ['Age 45 within 18-80 range', 'LVEF 52% >= 50%', 'NT-proBNP 450 pg/mL > 300 pg/mL'],
      'unmatchedCriteria': <String>[],
      'aiRecommendation': 'Patient meets 100% of primary inclusion criteria. Recommend eConsent digital sign-off for Phase III trial.',
    };
  }

  static Future<TrialParticipant> enrollParticipant({
    required String trialId,
    required String patientId,
    required String patientName,
  }) async {
    final participant = TrialParticipant(
      participantId: 'PAR-${DateTime.now().millisecondsSinceEpoch}',
      trialId: trialId,
      patientId: patientId,
      patientName: patientName,
      eligibilityScore: 94.5,
      consentSigned: true,
      consentDate: '28/07/2026',
      currentMilestone: 'Enrolled & Randomization Complete',
      enrolledAt: DateTime.now(),
    );

    _auditLogs.insert(
      0,
      TrialAuditLogItem(
        logId: 'AUD-${DateTime.now().millisecondsSinceEpoch}',
        trialId: trialId,
        action: 'PARTICIPANT_ENROLLED',
        actorId: 'INVESTIGATOR-101',
        actorRole: 'Principal Investigator',
        details: 'Enrolled patient $patientName into trial $trialId.',
        timestamp: DateTime.now(),
      ),
    );

    debugPrint('ClinicalResearchPlatformService: Enrolled participant ${participant.participantId}');
    return participant;
  }

  static Future<List<TrialTimelineMilestone>> getTrialTimeline(String trialId) async {
    return [
      TrialTimelineMilestone(milestoneId: 'M1', trialId: trialId, title: 'Protocol Approval & IRB Clearance', status: 'COMPLETED', targetDate: '10/01/2026', completedDate: '08/01/2026'),
      TrialTimelineMilestone(milestoneId: 'M2', trialId: trialId, title: 'Patient Recruitment & Enrollment (50%)', status: 'COMPLETED', targetDate: '30/05/2026', completedDate: '24/05/2026'),
      TrialTimelineMilestone(milestoneId: 'M3', trialId: trialId, title: 'Primary Endpoint Dosing & Follow-up', status: 'IN_PROGRESS', targetDate: '30/11/2026'),
      TrialTimelineMilestone(milestoneId: 'M4', trialId: trialId, title: 'Final Data Lock & Biostatistical Audit', status: 'PENDING', targetDate: '15/04/2027'),
    ];
  }

  static Future<List<TrialAuditLogItem>> getTrialAuditLogs(String trialId) async {
    return _auditLogs;
  }

  static Future<Map<String, dynamic>> exportFhirResearchStudy(String trialId) async {
    return {
      'resourceType': 'ResearchStudy',
      'id': trialId,
      'identifier': [
        {'system': 'https://clinicaltrials.gov', 'value': 'NCT09912044'}
      ],
      'title': 'Phase III Trial of Novel SGLT2 Inhibitor in Heart Failure with Preserved Ejection Fraction (HFpEF)',
      'status': 'active',
      'primaryPurposeType': {
        'coding': [
          {'system': 'http://terminology.hlth.org/CodeSystem/research-study-primpurposetype', 'code': 'treatment'}
        ]
      },
      'phase': {
        'coding': [
          {'system': 'http://terminology.hlth.org/CodeSystem/research-study-phase', 'code': 'phase-3'}
        ]
      },
      'category': [
        {'text': 'Cardiology'}
      ],
      'sponsor': {'display': 'ADIHAT Precision Therapeutics'},
    };
  }
}

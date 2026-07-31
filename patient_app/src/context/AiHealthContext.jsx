import React, { createContext, useContext, useState } from 'react';

const AiHealthContext = createContext();

export const AiHealthProvider = ({ children }) => {
  // Active AI Language state (Default: English, supported: 11 languages)
  const [selectedLanguage, setSelectedLanguage] = useState('English');

  const languages = [
    { code: 'en', name: 'English', native: 'English' },
    { code: 'hi', name: 'Hindi', native: 'हिन्दी' },
    { code: 'mr', name: 'Marathi', native: 'मराठी' },
    { code: 'ta', name: 'Tamil', native: 'தமிழ்' },
    { code: 'gu', name: 'Gujarati', native: 'ગુજરાતી' },
    { code: 'pa', name: 'Punjabi', native: 'ਪੰਜਾਬੀ' },
    { code: 'bn', name: 'Bengali', native: 'বাংলা' },
    { code: 'ur', name: 'Urdu', native: 'اردو' },
    { code: 'ml', name: 'Malayalam', native: 'മലയാളം' },
    { code: 'kn', name: 'Kannada', native: 'कन्नड' },
    { code: 'te', name: 'Telugu', native: 'తెలుగు' }
  ];

  // Proactive Contextual AI Alerts
  const [contextualAlerts, setContextualAlerts] = useState([
    {
      id: 'ca1',
      type: 'MISSED_MEDICINE',
      title: 'Evening Dose Reminder Alert',
      prompt: 'I noticed your evening Amoxicillin 250mg was logged 45 mins late yesterday. Would you like me to remind you at 07:30 PM today instead?',
      why: 'Consistent timing maintains therapeutic blood plasma levels within optimal bactericidal thresholds.',
      actionText: 'Adjust Reminder to 7:30 PM',
      severity: 'warning'
    },
    {
      id: 'ca2',
      type: 'SLEEP_DROP',
      title: 'Sleep Quality Trend Warning',
      prompt: 'Your sleep quality decreased by 18% over the past 5 days (Deep sleep dropped to 1h 12m).',
      why: 'Late-evening screen exposure and elevated 9:00 PM heart rate reduced REM efficiency.',
      actionText: 'Enable Evening Wind-Down Routine',
      severity: 'info'
    },
    {
      id: 'ca3',
      type: 'DOCTOR_PREP',
      title: 'Upcoming Consultation Dossier Ready',
      prompt: 'You have a Cardiology Consultation with Dr. Matteo Romano tomorrow at 04:00 PM.',
      why: 'Pre-appointment summary automatically compiled your 30-day ECG trends, lipid panel, and current symptoms for your physician.',
      actionText: 'View & Consent Share with Doctor',
      severity: 'success'
    }
  ]);

  // Dynamic AI Health Insights
  const [insightsFeed, setInsightsFeed] = useState([
    {
      id: 'ins1',
      category: 'Cardiology & HR',
      title: 'Resting Heart Rate Stabilized at 72 BPM',
      summary: 'Your 7-day average resting heart rate decreased by 3 BPM following consistent 20-minute evening walks.',
      confidence: 96,
      whyMatters: 'Lower resting HR indicates improved stroke volume efficiency and reduced cardiac workload.',
      recommendedAction: 'Maintain daily 20-min walking routine.',
      sourceData: 'Apple Watch Ultra 2 • Continuous ECG Ticker',
      timeGenerated: '10 mins ago'
    },
    {
      id: 'ins2',
      category: 'Lipid Interpretation',
      title: 'LDL Cholesterol Improved by 14 mg/dL',
      summary: 'Lipid panel results from ADIHAT Central Lab show LDL dropped to 94 mg/dL (Optimal < 100 mg/dL).',
      confidence: 98,
      whyMatters: 'Atherogenic plaque risk score reduced by 12% over 90 days.',
      recommendedAction: 'Continue high-fiber oat & omega-3 dietary regimen.',
      sourceData: 'ADIHAT Central Diagnostics Lab Report #LR-9921',
      timeGenerated: '2 hours ago'
    },
    {
      id: 'ins3',
      category: 'Hydration & Metabolism',
      title: 'Hydration Target 80% Reached',
      summary: 'You have consumed 2.4L out of your 3.0L daily hydration goal.',
      confidence: 94,
      whyMatters: 'Optimal hydration prevents microvascular constriction and daytime cognitive fatigue.',
      recommendedAction: 'Drink 600ml water before 09:00 PM.',
      sourceData: 'Smart Bottle Log & Patient Check-in',
      timeGenerated: '3 hours ago'
    }
  ]);

  // Predictive Clinical Risk Engine State
  const [predictiveRisks, setPredictiveRisks] = useState([
    {
      id: 'risk1',
      title: 'Cardiovascular Stress Index',
      riskScore: 18, // 0 - 100
      riskLevel: 'LOW', // LOW | MODERATE | HIGH
      confidence: 92,
      factors: ['Resting HR 72 BPM (Optimal)', 'Blood Pressure 118/78 mmHg', 'LDL 94 mg/dL'],
      nextSteps: 'Routine 90-day ECG review with Dr. Matteo Romano.',
      urgentDoctorReview: false
    },
    {
      id: 'risk2',
      title: 'Metabolic & Glycemic Risk Trend',
      riskScore: 22,
      riskLevel: 'LOW',
      confidence: 95,
      factors: ['HbA1c 5.4% (Normal)', 'Fasting Glucose 98 mg/dL', 'Consistent Activity'],
      nextSteps: 'Maintain high-protein breakfast and 30-min walking.',
      urgentDoctorReview: false
    },
    {
      id: 'risk3',
      title: 'Sleep Deprivation & Burnout Potential',
      riskScore: 35,
      riskLevel: 'MODERATE',
      confidence: 88,
      factors: ['Deep sleep down 18%', 'Elevated 10:00 PM cortisol proxy', 'Screen time > 3.5h after 8 PM'],
      nextSteps: 'Activate 174Hz Solfeggio soundscape & 4-7-8 guided breathing.',
      urgentDoctorReview: false
    }
  ]);

  // Analyzed Medical Reports Store
  const [analyzedReports, setAnalyzedReports] = useState([
    {
      id: 'rep1',
      fileName: 'Lipid_Panel_July_2026.pdf',
      type: 'Blood Pathology Report',
      date: '24 July 2026',
      summary: 'Comprehensive lipid panel shows optimal cardiovascular markers. LDL is 94 mg/dL, HDL is 58 mg/dL.',
      abnormalValues: [],
      simplifiedTerms: [
        { term: 'LDL (Low-Density Lipoprotein)', meaning: 'Often called "bad" cholesterol. Your value (94 mg/dL) is in the optimal safe zone (< 100).' },
        { term: 'HDL (High-Density Lipoprotein)', meaning: 'Often called "good" cholesterol. Your value (58 mg/dL) provides active arterial protection.' }
      ],
      doctorQuestions: [
        'Should I maintain my current omega-3 supplement dosage?',
        'When is my next recommended fasting lipid check?'
      ]
    }
  ]);

  const addAnalyzedReport = (report) => {
    setAnalyzedReports(prev => [report, ...prev]);
  };

  // Pre-Appointment AI Doctor Dossier
  const [doctorDossier, setDoctorDossier] = useState({
    doctorName: 'Dr. Matteo Romano',
    specialty: 'Senior Cardiologist',
    consultationDate: 'Tomorrow, 04:00 PM (Video Consultation)',
    patientSummary: '30-year-old male with mild seasonal rhinitis and history of exercise-induced recovery tracking. RHR stable at 72 BPM.',
    currentSymptoms: 'None reported. Patient notes improved sleep quality (+12%) over the last 48 hours.',
    recentVitalsSummary: 'BP 118/78 mmHg • HR 72 BPM • SpO2 99% • Sleep 7.8h • Hydration 2.4L',
    recentLabsSummary: 'Lipid Panel (24 July 2026): Total Chol 172, HDL 58, LDL 94 (Optimal).',
    questionsForDoctor: [
      'Are my current resting heart rate trends (72 BPM) optimal for starting high-intensity HIIT training?',
      'Do I need to adjust my Vitamin D3 dosage during monsoon months?'
    ],
    patientConsentGranted: false
  });

  const grantDoctorConsent = () => {
    setDoctorDossier(prev => ({ ...prev, patientConsentGranted: true }));
  };

  // Family Sharing Consent Settings
  const [familySharing, setFamilySharing] = useState({
    enabled: true,
    caregivers: [
      { name: 'Dr. Rajesh Sharma', relation: 'Father / Physician', shareMissedMeds: true, shareEmergencySOS: true, shareWellnessSummary: true },
      { name: 'Ananya Sharma', relation: 'Spouse', shareMissedMeds: true, shareEmergencySOS: true, shareWellnessSummary: false }
    ]
  });

  const toggleFamilyShareItem = (index, field) => {
    setFamilySharing(prev => {
      const updated = [...prev.caregivers];
      updated[index] = { ...updated[index], [field]: !updated[index][field] };
      return { ...prev, caregivers: updated };
    });
  };

  return (
    <AiHealthContext.Provider value={{
      selectedLanguage, setSelectedLanguage, languages,
      contextualAlerts, setContextualAlerts,
      insightsFeed,
      predictiveRisks,
      analyzedReports, addAnalyzedReport,
      doctorDossier, grantDoctorConsent,
      familySharing, toggleFamilyShareItem
    }}>
      {children}
    </AiHealthContext.Provider>
  );
};

export const useAiHealth = () => useContext(AiHealthContext);

import React, { useState } from 'react';
import { AuthProvider, useAuth } from './context/AuthContext';
import { HealthDataProvider, useHealthData } from './context/HealthDataContext';
import { AccessibilityProvider, useAccessibility } from './context/AccessibilityContext';
import { AiHealthProvider, useAiHealth } from './context/AiHealthContext';

import { BackgroundEnvironment } from './components/BackgroundEnvironment';
import { HealthcareCore3D } from './components/HealthcareCore3D';
import { SmartHeader } from './components/SmartHeader';
import { HealthIntelligenceOrb } from './components/HealthIntelligenceOrb';
import { SmartTodayTimeline } from './components/SmartTodayTimeline';
import { AiRecommendationsCard } from './components/AiRecommendationsCard';
import { QuickActionsGrid } from './components/QuickActionsGrid';
import { LiveHealthVitals } from './components/LiveHealthVitals';
import { MentalWellnessSuite } from './components/MentalWellnessSuite';
import { MedicineSummaryCard } from './components/MedicineSummaryCard';
import { UpcomingAppointmentsCard } from './components/UpcomingAppointmentsCard';
import { LabReportsCard } from './components/LabReportsCard';
import { HealthStreakCard } from './components/HealthStreakCard';
import { EmergencySosCard } from './components/EmergencySosCard';
import { BottomNavigation } from './components/BottomNavigation';
import { NotificationsDrawer } from './components/NotificationsDrawer';
import { AccessibilityOfflineBar } from './components/AccessibilityOfflineBar';

// AI Intelligence Engine Components
import { AiCoreOrb3D } from './components/AiCoreOrb3D';
import { GlobalAiSearch } from './components/GlobalAiSearch';
import { ContextualAiBanner } from './components/ContextualAiBanner';
import { AiHealthInsightsFeed } from './components/AiHealthInsightsFeed';
import { PredictiveRiskEngine } from './components/PredictiveRiskEngine';
import { MedicalReportAnalyzer } from './components/MedicalReportAnalyzer';
import { AiDoctorPrep } from './components/AiDoctorPrep';
import { MedicineIntelligence } from './components/MedicineIntelligence';
import { MultiLingualVoiceAi } from './components/MultiLingualVoiceAi';
import { EmotionalAiModule } from './components/EmotionalAiModule';
import { FamilyAndEmergencyAi } from './components/FamilyAndEmergencyAi';

// Modals
import { DigitalHealthIdModal } from './modals/DigitalHealthIdModal';
import { EmergencySosModal } from './modals/EmergencySosModal';
import { VideoConsultationModal } from './modals/VideoConsultationModal';
import { LabReportDetailModal } from './modals/LabReportDetailModal';
import { PharmacyRefillModal } from './modals/PharmacyRefillModal';
import { VoiceAiModal } from './modals/VoiceAiModal';
import { AnalyticsDetailModal } from './modals/AnalyticsDetailModal';
import { RecordsArchiveModal } from './modals/RecordsArchiveModal';

const MainDashboard = () => {
  const { highContrast, reducedMotion } = useAccessibility();
  const { isEmergencyActive, setIsEmergencyActive } = useHealthData();
  const { activeRole } = useAuth();

  const [activeNavTab, setActiveNavTab] = useState('home');

  // Modal Visibility States
  const [isDigitalIdOpen, setIsDigitalIdOpen] = useState(false);
  const [isNotificationsOpen, setIsNotificationsOpen] = useState(false);
  const [isVideoModalOpen, setIsVideoModalOpen] = useState(false);
  const [selectedAppointment, setSelectedAppointment] = useState(null);
  const [isLabDetailOpen, setIsLabDetailOpen] = useState(false);
  const [selectedLabReport, setSelectedLabReport] = useState(null);
  const [isPharmacyOpen, setIsPharmacyOpen] = useState(false);
  const [isVoiceAiOpen, setIsVoiceAiOpen] = useState(false);
  const [isAnalyticsOpen, setIsAnalyticsOpen] = useState(false);
  const [isRecordsOpen, setIsRecordsOpen] = useState(false);

  const handleJoinVideo = (app) => {
    setSelectedAppointment(app);
    setIsVideoModalOpen(true);
  };

  const handleOpenLabDetail = (report) => {
    setSelectedLabReport(report);
    setIsLabDetailOpen(true);
  };

  return (
    <div className={`min-h-screen relative pb-28 ${highContrast ? 'high-contrast' : ''} ${reducedMotion ? 'reduced-motion' : ''}`}>
      
      {/* Living Animated Background Canvas */}
      <BackgroundEnvironment />

      {/* Main Content Area Container */}
      <div className="relative z-10 max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-4 sm:pt-6">
        
        {/* Top Control Bar: Accessibility & Enterprise RBAC */}
        <AccessibilityOfflineBar />

        {/* Global AI Ecosystem Search Bar */}
        <GlobalAiSearch onSelectResult={(res) => alert(`Navigating to ${res.title} [${res.category}]`)} />

        {/* Dynamic Header */}
        <SmartHeader 
          onOpenDigitalId={() => setIsDigitalIdOpen(true)}
          onOpenNotifications={() => setIsNotificationsOpen(true)}
          onTriggerEmergency={() => setIsEmergencyActive(true)}
        />

        {/* Proactive Contextual AI Alert Banner */}
        <ContextualAiBanner onTriggerAction={(alertItem) => {
          if (alertItem.type === 'MISSED_MEDICINE') setIsPharmacyOpen(true);
          else if (alertItem.type === 'SLEEP_DROP') setActiveNavTab('ai');
          else if (alertItem.type === 'DOCTOR_PREP') setActiveNavTab('ai');
        }} />

        {/* 3D HERO: ADIHAT 3D Healthcare Core */}
        <div className="mb-8">
          <HealthcareCore3D />
        </div>

        {/* Navigation Tab Content Views */}
        {activeNavTab === 'home' && (
          <>
            {/* 3D AI Core Orb Centerpiece */}
            <AiCoreOrb3D onExpandWorkspace={() => setActiveNavTab('ai')} />

            {/* ADIHAT Health Intelligence Orb & Analytics */}
            <HealthIntelligenceOrb onOpenAnalytics={() => setIsAnalyticsOpen(true)} />

            {/* Smart Today Timeline */}
            <SmartTodayTimeline />

            {/* AI Health Insights Feed */}
            <AiHealthInsightsFeed />

            {/* Predictive Health Risk Engine */}
            <PredictiveRiskEngine onOpenDoctorPrep={() => setActiveNavTab('ai')} />

            {/* AI Recommendations with Voice Playback */}
            <AiRecommendationsCard />

            {/* Quick Actions VisionOS 3D Grid */}
            <QuickActionsGrid 
              onOpenAppointments={() => setActiveNavTab('home')}
              onOpenDoctors={() => setActiveNavTab('home')}
              onOpenHospitals={() => alert('ADIHAT Hospital Portal: Bed availability map previewed.')}
              onOpenLabs={() => setIsLabDetailOpen(true)}
              onOpenPharmacy={() => setIsPharmacyOpen(true)}
              onOpenRecords={() => setIsRecordsOpen(true)}
              onTriggerEmergency={() => setIsEmergencyActive(true)}
              onOpenAiAssistant={() => setIsVoiceAiOpen(true)}
              onOpenVoiceAi={() => setIsVoiceAiOpen(true)}
              onOpenInsurance={() => setIsDigitalIdOpen(true)}
              onOpenFamily={() => setActiveNavTab('ai')}
              onOpenWallet={() => setIsDigitalIdOpen(true)}
            />

            {/* Live Health Vitals & Real-Time ECG Ticker */}
            <LiveHealthVitals />

            {/* Mental Wellness Suite */}
            <MentalWellnessSuite />

            {/* Today's Medicine Summary */}
            <MedicineSummaryCard onOpenPharmacy={() => setIsPharmacyOpen(true)} />

            {/* Upcoming Doctor Appointments */}
            <UpcomingAppointmentsCard 
              onJoinVideo={handleJoinVideo}
              onOpenAppointments={() => alert('Opening Full Appointments Directory')}
            />

            {/* Lab Reports */}
            <LabReportsCard onOpenLabDetail={handleOpenLabDetail} />

            {/* Health Streak & XP Gamification */}
            <HealthStreakCard />

            {/* Emergency SOS Card */}
            <EmergencySosCard onTriggerEmergency={() => setIsEmergencyActive(true)} />
          </>
        )}

        {activeNavTab === 'ai' && (
          <div className="py-2 space-y-6">
            <AiCoreOrb3D onExpandWorkspace={() => {}} />
            <AiHealthInsightsFeed />
            <PredictiveRiskEngine onOpenDoctorPrep={() => {}} />
            <MedicalReportAnalyzer />
            <AiDoctorPrep />
            <MedicineIntelligence onOpenPharmacy={() => setIsPharmacyOpen(true)} />
            <MultiLingualVoiceAi />
            <EmotionalAiModule />
            <FamilyAndEmergencyAi />
          </div>
        )}

        {activeNavTab === 'vitals' && (
          <div className="py-4 space-y-6">
            <LiveHealthVitals />
            <PredictiveRiskEngine onOpenDoctorPrep={() => setActiveNavTab('ai')} />
            <HealthIntelligenceOrb onOpenAnalytics={() => setIsAnalyticsOpen(true)} />
          </div>
        )}

        {activeNavTab === 'records' && (
          <div className="py-4 space-y-6">
            <MedicalReportAnalyzer />
            <LabReportsCard onOpenLabDetail={handleOpenLabDetail} />
            <MedicineSummaryCard onOpenPharmacy={() => setIsPharmacyOpen(true)} />
          </div>
        )}

        {activeNavTab === 'profile' && (
          <div className="py-4 space-y-6">
            <FamilyAndEmergencyAi />
            <HealthStreakCard />
            <EmergencySosCard onTriggerEmergency={() => setIsEmergencyActive(true)} />
          </div>
        )}

      </div>

      {/* Floating Bottom Navigation */}
      <BottomNavigation activeTab={activeNavTab} setActiveTab={setActiveNavTab} />

      {/* Modals & Drawers */}
      <NotificationsDrawer isOpen={isNotificationsOpen} onClose={() => setIsNotificationsOpen(false)} />
      <DigitalHealthIdModal isOpen={isDigitalIdOpen} onClose={() => setIsDigitalIdOpen(false)} />
      <EmergencySosModal isOpen={isEmergencyActive} onClose={() => setIsEmergencyActive(false)} />
      <VideoConsultationModal isOpen={isVideoModalOpen} appointment={selectedAppointment} onClose={() => setIsVideoModalOpen(false)} />
      <LabReportDetailModal isOpen={isLabDetailOpen} report={selectedLabReport} onClose={() => setIsLabDetailOpen(false)} />
      <PharmacyRefillModal isOpen={isPharmacyOpen} onClose={() => setIsPharmacyOpen(false)} />
      <VoiceAiModal isOpen={isVoiceAiOpen} onClose={() => setIsVoiceAiOpen(false)} />
      <AnalyticsDetailModal isOpen={isAnalyticsOpen} onClose={() => setIsAnalyticsOpen(false)} />
      <RecordsArchiveModal isOpen={isRecordsOpen} onClose={() => setIsRecordsOpen(false)} />

    </div>
  );
};

export default function App() {
  return (
    <AccessibilityProvider>
      <AuthProvider>
        <HealthDataProvider>
          <AiHealthProvider>
            <MainDashboard />
          </AiHealthProvider>
        </HealthDataProvider>
      </AuthProvider>
    </AccessibilityProvider>
  );
}

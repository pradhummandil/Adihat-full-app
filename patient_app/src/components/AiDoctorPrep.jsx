import React from 'react';
import { useAiHealth } from '../context/AiHealthContext';
import { UserCheck, ShieldCheck, FileText, CheckCircle2, Send, HelpCircle } from 'lucide-react';
import { motion } from 'framer-motion';

export const AiDoctorPrep = () => {
  const { doctorDossier, grantDoctorConsent } = useAiHealth();

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-5">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-2xl bg-teal-600 text-white flex items-center justify-center shadow-md">
            <UserCheck className="w-5 h-5" />
          </div>
          <div>
            <h3 className="text-xl font-extrabold text-slate-900">AI Pre-Appointment Doctor Dossier</h3>
            <p className="text-xs text-slate-600">Structured consultation brief generated for {doctorDossier.doctorName}.</p>
          </div>
        </div>

        {doctorDossier.patientConsentGranted ? (
          <span className="px-3.5 py-1.5 rounded-full bg-emerald-100 text-emerald-800 text-xs font-extrabold flex items-center gap-1">
            ✓ Sent to Doctor Portal
          </span>
        ) : (
          <motion.button
            whileHover={{ scale: 1.04 }}
            whileTap={{ scale: 0.95 }}
            onClick={grantDoctorConsent}
            className="px-4 py-2 rounded-2xl bg-emerald-600 hover:bg-emerald-700 text-white font-extrabold text-xs shadow-md flex items-center gap-1.5 self-start sm:self-center"
          >
            <Send className="w-3.5 h-3.5" /> Grant Consent & Transmit Dossier
          </motion.button>
        )}
      </div>

      {/* Dossier Structured Content Card */}
      <div className="p-5 rounded-2xl bg-white/90 border border-slate-200/80 shadow-sm space-y-4">
        
        {/* Top Info */}
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 border-b border-slate-200/60 pb-3">
          <div>
            <h4 className="text-base font-black text-slate-900">{doctorDossier.doctorName}</h4>
            <p className="text-xs font-semibold text-emerald-700">{doctorDossier.specialty} • {doctorDossier.consultationDate}</p>
          </div>
          <span className="text-[10px] font-extrabold uppercase bg-slate-100 text-slate-700 px-2.5 py-1 rounded-md">
            Ecosystem Sync Ready
          </span>
        </div>

        {/* Clinical Brief Sections */}
        <div className="grid grid-cols-1 md:grid-cols-2 gap-3 text-xs">
          <div className="p-3 rounded-xl bg-slate-50 border border-slate-200/70">
            <span className="font-extrabold text-slate-400 uppercase tracking-wider block mb-1">Patient History Summary</span>
            <p className="text-slate-800 font-medium">{doctorDossier.patientSummary}</p>
          </div>

          <div className="p-3 rounded-xl bg-slate-50 border border-slate-200/70">
            <span className="font-extrabold text-slate-400 uppercase tracking-wider block mb-1">Current Reported Symptoms</span>
            <p className="text-slate-800 font-medium">{doctorDossier.currentSymptoms}</p>
          </div>

          <div className="p-3 rounded-xl bg-slate-50 border border-slate-200/70">
            <span className="font-extrabold text-slate-400 uppercase tracking-wider block mb-1">Recent Vitals Summary</span>
            <p className="text-slate-800 font-medium">{doctorDossier.recentVitalsSummary}</p>
          </div>

          <div className="p-3 rounded-xl bg-slate-50 border border-slate-200/70">
            <span className="font-extrabold text-slate-400 uppercase tracking-wider block mb-1">Recent Diagnostic Labs</span>
            <p className="text-slate-800 font-medium">{doctorDossier.recentLabsSummary}</p>
          </div>
        </div>

        {/* Questions for Doctor */}
        <div className="pt-2">
          <span className="text-xs font-extrabold text-slate-700 flex items-center gap-1 mb-2">
            <HelpCircle className="w-4 h-4 text-emerald-600" /> Compiled Consultation Questions:
          </span>
          <div className="space-y-1.5">
            {doctorDossier.questionsForDoctor.map((q, idx) => (
              <div key={idx} className="p-2.5 rounded-xl bg-emerald-50/70 border border-emerald-100 text-xs font-bold text-slate-800">
                • "{q}"
              </div>
            ))}
          </div>
        </div>

      </div>

    </div>
  );
};

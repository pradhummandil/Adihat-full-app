import React from 'react';
import { 
  Calendar, UserCheck, Building2, TestTube2, Pill, FileText, 
  ShieldAlert, Bot, Shield, Users, Mic, Wallet, ChevronRight 
} from 'lucide-react';
import { motion } from 'framer-motion';

export const QuickActionsGrid = ({
  onOpenAppointments,
  onOpenDoctors,
  onOpenHospitals,
  onOpenLabs,
  onOpenPharmacy,
  onOpenRecords,
  onTriggerEmergency,
  onOpenAiAssistant,
  onOpenVoiceAi,
  onOpenInsurance,
  onOpenFamily,
  onOpenWallet
}) => {
  const actions = [
    { id: 'app', title: 'Appointments', subtitle: '4 Active Consultations', icon: Calendar, color: 'from-emerald-500 to-teal-600', onClick: onOpenAppointments },
    { id: 'doc', title: 'Doctors', subtitle: 'Find & Consult Specialists', icon: UserCheck, color: 'from-teal-500 to-emerald-700', onClick: onOpenDoctors },
    { id: 'hos', title: 'Hospitals', subtitle: 'Nearby Beds & ER Status', icon: Building2, color: 'from-cyan-500 to-blue-600', onClick: onOpenHospitals },
    { id: 'lab', title: 'Laboratories', subtitle: 'Lipid & Metabolic Reports', icon: TestTube2, color: 'from-indigo-500 to-purple-600', onClick: onOpenLabs },
    { id: 'pha', title: 'Pharmacy', subtitle: '2 Refills Due Soon', icon: Pill, color: 'from-emerald-600 to-mint', onClick: onOpenPharmacy },
    { id: 'rec', title: 'Medical Records', subtitle: 'EHR & Health Documents', icon: FileText, color: 'from-slate-700 to-slate-900', onClick: onOpenRecords },
    { id: 'sos', title: 'Emergency SOS', subtitle: '1-Tap Ambulance Dispatch', icon: ShieldAlert, color: 'from-rose-500 to-red-700', onClick: onTriggerEmergency, urgent: true },
    { id: 'ai', title: 'AI Assistant', subtitle: 'Instant Symptom Diagnostics', icon: Bot, color: 'from-purple-600 to-pink-600', onClick: onOpenAiAssistant },
    { id: 'ins', title: 'Insurance', subtitle: 'ADIHAT Care Shield Gold', icon: Shield, color: 'from-amber-500 to-orange-600', onClick: onOpenInsurance },
    { id: 'fam', title: 'Family Health', subtitle: 'Parent & Dependents Sync', icon: Users, color: 'from-sky-500 to-indigo-600', onClick: onOpenFamily },
    { id: 'voi', title: 'Voice Assistant', subtitle: 'Speech Command OS', icon: Mic, color: 'from-emerald-500 to-cyan-600', onClick: onOpenVoiceAi },
    { id: 'wal', title: 'Health Wallet', subtitle: '$500,000 Cover • 2,850 XP', icon: Wallet, color: 'from-emerald-700 to-emerald-900', onClick: onOpenWallet }
  ];

  return (
    <div className="mb-8">
      <div className="flex items-center justify-between mb-4">
        <div>
          <h3 className="text-xl font-extrabold text-slate-900">Ecosystem Quick Actions</h3>
          <p className="text-xs text-slate-600">VisionOS integrated 3D action cards with magnetic hover & instant access.</p>
        </div>
      </div>

      <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4">
        {actions.map((act) => {
          const IconComp = act.icon;
          return (
            <motion.div
              key={act.id}
              whileHover={{ y: -6, scale: 1.025 }}
              whileTap={{ scale: 0.96 }}
              onClick={act.onClick}
              className={`vision-glass vision-card-hover rounded-3xl p-4 sm:p-5 relative overflow-hidden border border-white/80 shadow-adihat-glass cursor-pointer flex flex-col justify-between group ${
                act.urgent ? 'ring-2 ring-rose-400/60 bg-rose-50/40' : ''
              }`}
            >
              {/* Top Row: 3D Glowing Icon */}
              <div className="flex items-center justify-between mb-3">
                <div className={`w-11 h-11 sm:w-12 sm:h-12 rounded-2xl bg-gradient-to-tr ${act.color} text-white flex items-center justify-center shadow-lg group-hover:scale-110 transition-transform duration-300`}>
                  <IconComp className="w-5 h-5 sm:w-6 sm:h-6" />
                </div>
                <div className="w-7 h-7 rounded-full bg-white/70 flex items-center justify-center text-slate-400 group-hover:text-emerald-700 group-hover:bg-white transition-colors">
                  <ChevronRight className="w-4 h-4" />
                </div>
              </div>

              {/* Card Label & Subtitle */}
              <div>
                <h4 className="text-sm sm:text-base font-extrabold text-slate-900 group-hover:text-emerald-700 transition-colors">
                  {act.title}
                </h4>
                <p className="text-[11px] sm:text-xs text-slate-500 font-medium mt-0.5 line-clamp-1">
                  {act.subtitle}
                </p>
              </div>

              {/* Shimmer line on hover */}
              <div className="absolute inset-x-0 bottom-0 h-1 bg-gradient-to-r from-transparent via-emerald-400 to-transparent opacity-0 group-hover:opacity-100 transition-opacity duration-300" />
            </motion.div>
          );
        })}
      </div>
    </div>
  );
};

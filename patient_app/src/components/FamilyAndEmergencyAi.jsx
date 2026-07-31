import React from 'react';
import { useAiHealth } from '../context/AiHealthContext';
import { useAuth } from '../context/AuthContext';
import { Users, ShieldAlert, CheckCircle2, Shield, HeartPulse, Phone, MapPin, FileText } from 'lucide-react';
import { motion } from 'framer-motion';

export const FamilyAndEmergencyAi = () => {
  const { familySharing, toggleFamilyShareItem } = useAiHealth();
  const { user } = useAuth();

  return (
    <div className="space-y-6 mb-8">
      
      {/* Family Sharing Consent Controls */}
      <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass">
        
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-5">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 rounded-2xl bg-sky-600 text-white flex items-center justify-center shadow-md">
              <Users className="w-5 h-5" />
            </div>
            <div>
              <h3 className="text-xl font-extrabold text-slate-900">Family Caregiver Consent AI</h3>
              <p className="text-xs text-slate-600">Fine-grained privacy & alert sharing controls for family caregivers.</p>
            </div>
          </div>

          <span className="px-3 py-1 rounded-full bg-sky-100 text-sky-800 text-xs font-extrabold">
            HIPAA-Inspired Privacy Active
          </span>
        </div>

        <div className="space-y-3">
          {familySharing.caregivers.map((cg, idx) => (
            <div key={idx} className="p-4 rounded-2xl bg-white/90 border border-slate-200/80 flex flex-col sm:flex-row sm:items-center justify-between gap-4">
              <div>
                <h4 className="text-sm font-extrabold text-slate-900">{cg.name}</h4>
                <p className="text-xs font-medium text-slate-500">{cg.relation}</p>
              </div>

              <div className="flex items-center gap-2 flex-wrap">
                <button
                  onClick={() => toggleFamilyShareItem(idx, 'shareMissedMeds')}
                  className={`px-3 py-1 rounded-xl text-xs font-bold transition-colors ${
                    cg.shareMissedMeds ? 'bg-emerald-600 text-white' : 'bg-slate-100 text-slate-600'
                  }`}
                >
                  {cg.shareMissedMeds ? '✓ Missed Meds' : '+ Missed Meds'}
                </button>

                <button
                  onClick={() => toggleFamilyShareItem(idx, 'shareEmergencySOS')}
                  className={`px-3 py-1 rounded-xl text-xs font-bold transition-colors ${
                    cg.shareEmergencySOS ? 'bg-rose-600 text-white' : 'bg-slate-100 text-slate-600'
                  }`}
                >
                  {cg.shareEmergencySOS ? '✓ SOS Alerts' : '+ SOS Alerts'}
                </button>

                <button
                  onClick={() => toggleFamilyShareItem(idx, 'shareWellnessSummary')}
                  className={`px-3 py-1 rounded-xl text-xs font-bold transition-colors ${
                    cg.shareWellnessSummary ? 'bg-indigo-600 text-white' : 'bg-slate-100 text-slate-600'
                  }`}
                >
                  {cg.shareWellnessSummary ? '✓ Wellness Notes' : '+ Wellness Notes'}
                </button>
              </div>
            </div>
          ))}
        </div>

      </div>

      {/* Emergency First Responder Ready Summary */}
      <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border-2 border-rose-400/50 shadow-2xl bg-gradient-to-br from-rose-50/60 via-white/90 to-rose-100/30">
        
        <div className="flex items-center gap-3 mb-4">
          <div className="w-10 h-10 rounded-2xl bg-rose-600 text-white flex items-center justify-center shadow-lg shadow-rose-500/30">
            <ShieldAlert className="w-5 h-5" />
          </div>
          <div>
            <h3 className="text-xl font-extrabold text-slate-900">First Responder Emergency AI Summary</h3>
            <p className="text-xs text-rose-700 font-bold">Instant clinical dossier generated for trauma responders & paramedics.</p>
          </div>
        </div>

        <div className="p-4 rounded-2xl bg-slate-900 text-white shadow-xl space-y-3 border border-slate-800">
          <div className="flex items-center justify-between border-b border-slate-800 pb-2">
            <span className="text-xs font-black text-rose-400 uppercase tracking-widest">PATIENT ID: {user.patientId}</span>
            <span className="text-[10px] font-extrabold bg-emerald-500/20 text-emerald-300 px-2 py-0.5 rounded-md">VERIFIED EHR</span>
          </div>

          <div className="grid grid-cols-2 sm:grid-cols-4 gap-2 text-xs">
            <div className="p-2 rounded-xl bg-white/10">
              <span className="text-[10px] text-slate-400 uppercase font-bold block">Blood Group</span>
              <span className="text-sm font-black text-rose-400">{user.bloodGroup}</span>
            </div>

            <div className="p-2 rounded-xl bg-white/10">
              <span className="text-[10px] text-slate-400 uppercase font-bold block">Allergies</span>
              <span className="text-xs font-extrabold text-amber-300">{user.allergies.join(', ')}</span>
            </div>

            <div className="p-2 rounded-xl bg-white/10">
              <span className="text-[10px] text-slate-400 uppercase font-bold block">Active Rx</span>
              <span className="text-xs font-extrabold text-emerald-300">Amoxicillin, Paracetamol</span>
            </div>

            <div className="p-2 rounded-xl bg-white/10">
              <span className="text-[10px] text-slate-400 uppercase font-bold block">Preferred ER</span>
              <span className="text-xs font-extrabold text-sky-300">ADIHAT Central ER</span>
            </div>
          </div>
        </div>

      </div>

    </div>
  );
};

import React from 'react';
import { useAiHealth } from '../context/AiHealthContext';
import { ShieldAlert, AlertTriangle, CheckCircle2, UserCheck, Activity, ArrowRight } from 'lucide-react';
import { motion } from 'framer-motion';

export const PredictiveRiskEngine = ({ onOpenDoctorPrep }) => {
  const { predictiveRisks } = useAiHealth();

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      {/* Header */}
      <div className="flex items-center justify-between mb-5">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-2xl bg-slate-900 text-white flex items-center justify-center shadow-md">
            <ShieldAlert className="w-5 h-5 text-emerald-400" />
          </div>
          <div>
            <h3 className="text-xl font-extrabold text-slate-900">Predictive Health Risk Engine</h3>
            <p className="text-xs text-slate-600">Early clinical risk identification with physician oversight.</p>
          </div>
        </div>

        <span className="px-3 py-1 rounded-full bg-emerald-100 text-emerald-800 text-xs font-extrabold">
          Physician Oversight Active
        </span>
      </div>

      {/* Predictive Risk Cards Grid */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        {predictiveRisks.map((risk) => {
          const isModerate = risk.riskLevel === 'MODERATE';
          const isHigh = risk.riskLevel === 'HIGH';

          return (
            <motion.div
              key={risk.id}
              whileHover={{ y: -4 }}
              className={`p-5 rounded-2xl border flex flex-col justify-between transition-all ${
                isHigh
                  ? 'bg-rose-50/70 border-rose-300 shadow-sm'
                  : isModerate
                  ? 'bg-amber-50/70 border-amber-300 shadow-sm'
                  : 'bg-white/85 border-white/90 shadow-sm'
              }`}
            >
              <div>
                <div className="flex items-center justify-between mb-2">
                  <span className={`text-[10px] font-extrabold uppercase px-2.5 py-0.5 rounded-md ${
                    isHigh ? 'bg-rose-200 text-rose-900' : isModerate ? 'bg-amber-200 text-amber-900' : 'bg-emerald-100 text-emerald-900'
                  }`}>
                    {risk.riskLevel} RISK • Score {risk.riskScore}/100
                  </span>
                  <span className="text-[11px] font-bold text-slate-400">{risk.confidence}% Conf.</span>
                </div>

                <h4 className="text-base font-extrabold text-slate-900 mb-2">{risk.title}</h4>

                {/* Contributing Factors */}
                <div className="space-y-1 mb-3">
                  <span className="text-[10px] font-extrabold uppercase text-slate-400 block">Contributing Factors</span>
                  {risk.factors.map((f, idx) => (
                    <div key={idx} className="flex items-center gap-1.5 text-xs text-slate-700 font-medium">
                      <span className="w-1.5 h-1.5 rounded-full bg-emerald-500 flex-shrink-0" />
                      <span>{f}</span>
                    </div>
                  ))}
                </div>
              </div>

              {/* Next Steps */}
              <div className="pt-3 border-t border-slate-200/60">
                <span className="text-[10px] font-extrabold text-slate-500 uppercase block mb-1">Suggested Clinical Action</span>
                <p className="text-xs font-bold text-slate-900 mb-3">{risk.nextSteps}</p>

                <button
                  onClick={onOpenDoctorPrep}
                  className="w-full py-2 rounded-xl bg-slate-900 hover:bg-slate-800 text-white font-extrabold text-xs shadow-xs flex items-center justify-center gap-1"
                >
                  <UserCheck className="w-3.5 h-3.5" /> Prepare Doctor Dossier
                </button>
              </div>

            </motion.div>
          );
        })}
      </div>

    </div>
  );
};

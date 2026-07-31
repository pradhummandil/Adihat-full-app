import React from 'react';
import { Pill, ShieldAlert, CheckCircle2, AlertTriangle, TrendingUp, ShoppingBag } from 'lucide-react';
import { motion } from 'framer-motion';

export const MedicineIntelligence = ({ onOpenPharmacy }) => {
  const adherenceScore = 96; // %

  const interactionFlags = [
    {
      drugA: 'Amoxicillin 500mg',
      drugB: 'Multivitamin & Minerals',
      severity: 'MILD_ABSORPTION',
      guidance: 'Calcium and iron in multivitamins may slightly decrease antibiotic absorption. Take 2 hours apart. Consult your pharmacist or physician before altering your schedule.'
    }
  ];

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-5">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-2xl bg-emerald-600 text-white flex items-center justify-center shadow-md">
            <Pill className="w-5 h-5" />
          </div>
          <div>
            <h3 className="text-xl font-extrabold text-slate-900">Medicine Intelligence & Safety Engine</h3>
            <p className="text-xs text-slate-600">Adherence scoring, drug interaction screening & pharmacy auto-refills.</p>
          </div>
        </div>

        <div className="flex items-center gap-2 px-3 py-1.5 rounded-full bg-emerald-100 text-emerald-800 text-xs font-extrabold">
          <TrendingUp className="w-4 h-4 text-emerald-600" />
          <span>{adherenceScore}% 30-Day Adherence Score</span>
        </div>
      </div>

      {/* Drug Interaction Safety Flags */}
      <div className="space-y-3 mb-4">
        <h4 className="text-xs font-extrabold text-slate-500 uppercase tracking-widest flex items-center gap-1">
          <ShieldAlert className="w-4 h-4 text-amber-500" /> Pharmacological Interaction Screening
        </h4>

        {interactionFlags.map((flag, idx) => (
          <div key={idx} className="p-4 rounded-2xl bg-amber-50 border border-amber-200 flex items-start gap-3">
            <AlertTriangle className="w-5 h-5 text-amber-600 flex-shrink-0 mt-0.5" />
            <div>
              <div className="flex items-center gap-2">
                <span className="text-xs font-black text-slate-900">{flag.drugA} + {flag.drugB}</span>
                <span className="text-[10px] font-extrabold bg-amber-200 text-amber-900 px-2 py-0.5 rounded-md">
                  MILD TIMING NOTICE
                </span>
              </div>
              <p className="text-xs text-slate-700 font-medium leading-relaxed mt-1">
                {flag.guidance}
              </p>
            </div>
          </div>
        ))}
      </div>

      {/* Motivational Refill Banner */}
      <div className="p-4 rounded-2xl bg-emerald-500/15 border border-emerald-400/40 flex items-center justify-between gap-4">
        <div className="flex items-center gap-2.5">
          <CheckCircle2 className="w-5 h-5 text-emerald-600" />
          <div>
            <h5 className="text-xs font-extrabold text-slate-900">14-Day Perfect Adherence Streak</h5>
            <p className="text-[11px] text-slate-600 font-medium">Amoxicillin 500mg has 6 remaining doses. Refill recommended today.</p>
          </div>
        </div>

        <button
          onClick={onOpenPharmacy}
          className="px-4 py-2 rounded-2xl bg-emerald-600 hover:bg-emerald-700 text-white font-extrabold text-xs shadow-md whitespace-nowrap"
        >
          <ShoppingBag className="w-3.5 h-3.5 inline mr-1" /> Order Refill
        </button>
      </div>

    </div>
  );
};

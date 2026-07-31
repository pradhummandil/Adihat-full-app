import React from 'react';
import { useHealthData } from '../context/HealthDataContext';
import { Pill, CheckCircle2, AlertCircle, ShoppingBag, Truck, ArrowRight } from 'lucide-react';
import { motion } from 'framer-motion';

export const MedicineSummaryCard = ({ onOpenPharmacy }) => {
  const { medications, requestRefill } = useHealthData();

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      {/* Header */}
      <div className="flex items-center justify-between mb-5">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-2xl bg-emerald-500 text-white flex items-center justify-center shadow-md">
            <Pill className="w-5 h-5" />
          </div>
          <div>
            <h3 className="text-xl font-extrabold text-slate-900">Today's Medicine Summary</h3>
            <p className="text-xs text-slate-600">Prescription tracking & 1-tap pharmacy refills.</p>
          </div>
        </div>

        <button
          onClick={onOpenPharmacy}
          className="flex items-center gap-1 text-xs font-extrabold text-emerald-700 hover:underline"
        >
          <span>Open Pharmacy</span>
          <ArrowRight className="w-3.5 h-3.5" />
        </button>
      </div>

      {/* Medications List */}
      <div className="space-y-3">
        {medications.map((med) => (
          <div
            key={med.id}
            className="p-4 rounded-2xl bg-white/80 border border-white/90 shadow-sm flex flex-col sm:flex-row sm:items-center justify-between gap-3"
          >
            <div>
              <div className="flex items-center gap-2">
                <h4 className="text-base font-extrabold text-slate-900">{med.name}</h4>
                <span className="text-[10px] font-extrabold text-emerald-800 bg-emerald-100 px-2 py-0.5 rounded-md">
                  {med.dose}
                </span>
              </div>
              <p className="text-xs text-slate-600 font-medium mt-0.5">
                {med.frequency} • {med.timeOfDay} (Prescribed by {med.prescribedBy})
              </p>
              
              <div className="flex items-center gap-3 mt-1.5 text-xs text-slate-500 font-semibold">
                <span>Remaining: <strong className="text-slate-800">{med.remaining} / {med.total}</strong></span>
                <span>•</span>
                <span className="flex items-center gap-1 text-emerald-700">
                  <Truck className="w-3.5 h-3.5" /> {med.pharmacyDelivery}
                </span>
              </div>
            </div>

            {med.refillStatus === 'DUE_SOON' ? (
              <motion.button
                whileHover={{ scale: 1.05 }}
                whileTap={{ scale: 0.95 }}
                onClick={() => requestRefill(med.id)}
                className="flex items-center gap-1.5 px-4 py-2 rounded-2xl bg-amber-500 hover:bg-amber-600 text-white text-xs font-bold shadow-md shadow-amber-500/20 whitespace-nowrap self-start sm:self-center"
              >
                <ShoppingBag className="w-3.5 h-3.5" /> 1-Tap Refill
              </motion.button>
            ) : med.refillStatus === 'REFILLED' ? (
              <span className="px-3 py-1.5 rounded-2xl bg-emerald-100 text-emerald-800 text-xs font-extrabold flex items-center gap-1 self-start sm:self-center">
                ✓ Order Dispatched
              </span>
            ) : (
              <span className="px-3 py-1 rounded-full bg-slate-100 text-slate-600 text-xs font-semibold self-start sm:self-center">
                Stock In Order
              </span>
            )}
          </div>
        ))}
      </div>

    </div>
  );
};

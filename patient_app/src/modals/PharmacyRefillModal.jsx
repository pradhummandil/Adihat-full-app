import React from 'react';
import { useHealthData } from '../context/HealthDataContext';
import { Pill, X, Truck, CheckCircle2, ShoppingBag } from 'lucide-react';
import { motion } from 'framer-motion';

export const PharmacyRefillModal = ({ isOpen, onClose }) => {
  const { medications, requestRefill } = useHealthData();

  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/50 backdrop-blur-md">
      <motion.div
        initial={{ opacity: 0, scale: 0.9 }}
        animate={{ opacity: 1, scale: 1 }}
        exit={{ opacity: 0, scale: 0.9 }}
        className="w-full max-w-xl vision-glass rounded-3xl p-6 sm:p-7 border border-white/90 shadow-2xl relative overflow-hidden"
      >
        <button
          onClick={onClose}
          className="absolute top-5 right-5 w-9 h-9 rounded-full bg-white/80 flex items-center justify-center text-slate-500 hover:text-slate-900"
        >
          <X className="w-5 h-5" />
        </button>

        <div className="flex items-center gap-3 mb-6">
          <div className="w-11 h-11 rounded-2xl bg-emerald-600 text-white flex items-center justify-center shadow-md">
            <Pill className="w-6 h-6" />
          </div>
          <div>
            <h3 className="text-xl font-black text-slate-900">ADIHAT Pharmacy & Refills Portal</h3>
            <p className="text-xs text-slate-600">Prescription auto-refills & door-step delivery tracking.</p>
          </div>
        </div>

        <div className="space-y-3 mb-6">
          {medications.map(m => (
            <div key={m.id} className="p-4 rounded-2xl bg-white/90 border border-slate-200/80 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
              <div>
                <h4 className="text-sm font-black text-slate-900">{m.name}</h4>
                <p className="text-xs text-slate-600 font-medium">{m.dose} • {m.frequency}</p>
                <div className="flex items-center gap-2 mt-1 text-xs text-emerald-700 font-bold">
                  <Truck className="w-3.5 h-3.5" /> {m.pharmacyDelivery}
                </div>
              </div>

              {m.refillStatus === 'DUE_SOON' ? (
                <button
                  onClick={() => requestRefill(m.id)}
                  className="px-4 py-2 rounded-2xl bg-emerald-600 hover:bg-emerald-700 text-white font-extrabold text-xs shadow-md"
                >
                  Confirm 1-Tap Refill
                </button>
              ) : (
                <span className="px-3 py-1 rounded-full bg-emerald-100 text-emerald-800 text-xs font-bold">
                  ✓ Active Prescription
                </span>
              )}
            </div>
          ))}
        </div>

      </motion.div>
    </div>
  );
};

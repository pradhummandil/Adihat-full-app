import React from 'react';
import { useHealthData } from '../context/HealthDataContext';
import { X, Activity, Heart, Moon, Droplets, Brain, ShieldCheck, Zap } from 'lucide-react';
import { motion } from 'framer-motion';

export const AnalyticsDetailModal = ({ isOpen, onClose }) => {
  const { vitals } = useHealthData();

  if (!isOpen) return null;

  const categories = [
    { title: 'Cardiovascular System', score: '92%', detail: 'Heart rate 72 BPM • BP 118/78 mmHg • Normal sinus rhythm.', color: 'text-rose-600', bg: 'bg-rose-100' },
    { title: 'Sleep & Circadian Rhythm', score: '85%', detail: '7.8 hours sleep duration • Deep sleep phase up by 12%.', color: 'text-indigo-600', bg: 'bg-indigo-100' },
    { title: 'Metabolic & Hydration', score: '88%', detail: '2.4L / 3.0L water intake • Fasting glucose 98 mg/dL.', color: 'text-cyan-600', bg: 'bg-cyan-100' },
    { title: 'Mental & Neurological', score: '90%', detail: 'Low stress index (18%) • Elevated alpha-wave coherence.', color: 'text-purple-600', bg: 'bg-purple-100' },
    { title: 'Pharmacology Adherence', score: '100%', detail: '14 consecutive days of zero missed morning/night doses.', color: 'text-emerald-600', bg: 'bg-emerald-100' }
  ];

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/50 backdrop-blur-md">
      <motion.div
        initial={{ opacity: 0, scale: 0.9 }}
        animate={{ opacity: 1, scale: 1 }}
        exit={{ opacity: 0, scale: 0.9 }}
        className="w-full max-w-2xl vision-glass rounded-3xl p-6 sm:p-7 border border-white/90 shadow-2xl relative overflow-hidden"
      >
        <button
          onClick={onClose}
          className="absolute top-5 right-5 w-9 h-9 rounded-full bg-white/80 flex items-center justify-center text-slate-500 hover:text-slate-900"
        >
          <X className="w-5 h-5" />
        </button>

        <div className="flex items-center gap-3 mb-6">
          <div className="w-11 h-11 rounded-2xl bg-emerald-600 text-white flex items-center justify-center shadow-md">
            <Activity className="w-6 h-6" />
          </div>
          <div>
            <h3 className="text-xl font-black text-slate-900">ADIHAT Full Health Analytics</h3>
            <p className="text-xs text-slate-600">Multi-organ physiological diagnostic report.</p>
          </div>
        </div>

        <div className="space-y-3 mb-6">
          {categories.map((c, idx) => (
            <div key={idx} className="p-4 rounded-2xl bg-white/90 border border-slate-200/80 flex items-center justify-between gap-4">
              <div>
                <h4 className="text-sm font-extrabold text-slate-900">{c.title}</h4>
                <p className="text-xs text-slate-600 font-medium mt-0.5">{c.detail}</p>
              </div>
              <span className={`px-3 py-1 rounded-xl text-sm font-black ${c.bg} ${c.color}`}>
                {c.score}
              </span>
            </div>
          ))}
        </div>

      </motion.div>
    </div>
  );
};

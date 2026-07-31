import React, { useState, useEffect } from 'react';
import { useHealthData } from '../context/HealthDataContext';
import { Sparkles, Heart, Activity, Droplets, Moon, Brain, ShieldCheck, ChevronRight, Zap } from 'lucide-react';
import { motion } from 'framer-motion';

export const HealthIntelligenceOrb = ({ onOpenAnalytics }) => {
  const { vitals } = useHealthData();
  const [score, setScore] = useState(0);

  // Smooth counter animation to 88
  useEffect(() => {
    let current = 0;
    const target = 88;
    const step = 2;
    const timer = setInterval(() => {
      current += step;
      if (current >= target) {
        setScore(target);
        clearInterval(timer);
      } else {
        setScore(current);
      }
    }, 30);
    return () => clearInterval(timer);
  }, []);

  const metrics = [
    { label: 'Medicine Adherence', val: '100%', icon: ShieldCheck, color: 'text-emerald-600', bg: 'bg-emerald-100' },
    { label: 'Sleep Quality', val: vitals.sleepQuality, icon: Moon, color: 'text-indigo-600', bg: 'bg-indigo-100' },
    { label: 'Hydration Level', val: `${vitals.hydrationCurrent}L / ${vitals.hydrationTarget}L`, icon: Droplets, color: 'text-cyan-600', bg: 'bg-cyan-100' },
    { label: 'Mental Wellness', val: '92% (Calm)', icon: Brain, color: 'text-purple-600', bg: 'bg-purple-100' },
    { label: 'Heart Rate', val: `${vitals.heartRate} BPM`, icon: Heart, color: 'text-rose-600', bg: 'bg-rose-100' },
    { label: 'Blood Pressure', val: `${vitals.bpSystolic}/${vitals.bpDiastolic}`, icon: Activity, color: 'text-amber-600', bg: 'bg-amber-100' }
  ];

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative overflow-hidden border border-white/80 shadow-adihat-glass mb-8">
      {/* Background ambient lighting */}
      <div className="absolute top-0 right-0 w-72 h-72 bg-radial from-emerald-400/20 to-transparent blur-2xl pointer-events-none" />

      <div className="flex flex-col lg:flex-row items-center justify-between gap-8 relative z-10">
        
        {/* Left Side: 3D Animated Health Sphere Orb */}
        <div className="flex flex-col items-center justify-center text-center group cursor-pointer" onClick={onOpenAnalytics}>
          <div className="relative w-44 h-44 sm:w-48 sm:h-48 flex items-center justify-center">
            
            {/* Outer Glowing Aura Rings */}
            <div className="absolute inset-0 rounded-full bg-gradient-to-tr from-emerald-400/30 via-mint/20 to-emerald-300/10 blur-xl animate-pulse-slow" />
            <div className="absolute -inset-2 rounded-full border-2 border-dashed border-emerald-400/40 animate-spin-slow pointer-events-none" />

            {/* Glass Sphere */}
            <div className="relative w-36 h-36 sm:w-40 sm:h-40 rounded-full vision-glass flex flex-col items-center justify-center border-2 border-white/90 shadow-2xl overflow-hidden group-hover:scale-105 transition-transform duration-500">
              
              {/* Liquid Fill Animation Container */}
              <div 
                className="absolute bottom-0 left-0 right-0 bg-gradient-to-t from-emerald-600 via-emerald-500 to-mint opacity-85 transition-all duration-1000 ease-out"
                style={{ height: `${score}%` }}
              >
                {/* Wave shimmer */}
                <div className="w-[200%] h-4 absolute -top-2 left-0 bg-white/30 rounded-[100%] animate-pulse" />
              </div>

              {/* Floating inner particles overlay */}
              <div className="relative z-10 flex flex-col items-center drop-shadow-md">
                <span className="text-[10px] font-extrabold tracking-widest text-emerald-950 uppercase bg-white/70 px-2 py-0.5 rounded-full mb-1">
                  ADIHAT SCORE
                </span>
                <span className="text-4xl sm:text-5xl font-black text-slate-900 tracking-tighter">
                  {score}
                </span>
                <span className="text-xs font-bold text-emerald-900 flex items-center gap-1 mt-0.5">
                  <Zap className="w-3 h-3 text-amber-500 fill-amber-500" /> Optimal Range
                </span>
              </div>
            </div>
          </div>

          <motion.button
            whileHover={{ scale: 1.05 }}
            whileTap={{ scale: 0.95 }}
            className="mt-3 inline-flex items-center gap-1.5 px-4 py-1.5 rounded-full bg-emerald-600 text-white font-bold text-xs shadow-md shadow-emerald-500/20 hover:bg-emerald-700 transition-colors"
          >
            <span>Tap for Full Analytics</span>
            <ChevronRight className="w-3.5 h-3.5" />
          </motion.button>
        </div>

        {/* Right Side: ADIHAT Health Intelligence Engine Breakdown */}
        <div className="flex-1 w-full">
          <div className="flex items-center justify-between mb-4">
            <div>
              <div className="flex items-center gap-2">
                <span className="w-2.5 h-2.5 rounded-full bg-emerald-500 animate-ping" />
                <h2 className="text-xl sm:text-2xl font-extrabold text-slate-900">ADIHAT Health Intelligence</h2>
              </div>
              <p className="text-xs sm:text-sm text-slate-600 mt-0.5">
                Multi-system AI biometrics updated in real-time. Overall wellness is at peak condition.
              </p>
            </div>
            
            <button 
              onClick={onOpenAnalytics}
              className="hidden sm:flex items-center gap-1 text-xs font-extrabold text-emerald-700 hover:text-emerald-800 underline"
            >
              <span>View Full Report</span>
            </button>
          </div>

          {/* Grid of Vitals Metrics */}
          <div className="grid grid-cols-2 sm:grid-cols-3 gap-3.5">
            {metrics.map((m, idx) => {
              const IconComp = m.icon;
              return (
                <motion.div
                  key={idx}
                  whileHover={{ y: -3, scale: 1.02 }}
                  onClick={onOpenAnalytics}
                  className="p-3.5 rounded-2xl bg-white/70 hover:bg-white border border-white/80 shadow-sm transition-all cursor-pointer"
                >
                  <div className="flex items-center gap-2.5 mb-1.5">
                    <div className={`w-7 h-7 rounded-xl ${m.bg} flex items-center justify-center ${m.color}`}>
                      <IconComp className="w-4 h-4" />
                    </div>
                    <span className="text-[11px] font-bold text-slate-500 truncate">{m.label}</span>
                  </div>
                  <p className="text-sm font-extrabold text-slate-900">{m.val}</p>
                </motion.div>
              );
            })}
          </div>

          {/* AI Explanation Bar */}
          <div className="mt-4 p-3.5 rounded-2xl bg-emerald-50/80 border border-emerald-200/80 flex items-center gap-3">
            <div className="w-8 h-8 rounded-xl bg-emerald-500 text-white flex items-center justify-center flex-shrink-0 shadow-sm">
              <Sparkles className="w-4 h-4" />
            </div>
            <p className="text-xs text-emerald-950 font-medium leading-relaxed">
              <strong>AI Insight:</strong> Your sleep consistency (+12%) and steady 2.4L hydration directly boosted your metabolic score by 5 points today.
            </p>
          </div>

        </div>

      </div>
    </div>
  );
};

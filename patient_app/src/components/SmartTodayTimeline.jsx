import React, { useState } from 'react';
import { useHealthData } from '../context/HealthDataContext';
import { Pill, Calendar, Dumbbell, Utensils, Droplets, Moon, CheckCircle2, AlertCircle, Clock, Sparkles } from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';

export const SmartTodayTimeline = () => {
  const { timelineItems, toggleItemStatus } = useHealthData();
  const [activeSlot, setActiveSlot] = useState('ALL'); // ALL | Morning | Afternoon | Evening | Night

  const slots = ['ALL', 'Morning', 'Afternoon', 'Evening', 'Night'];

  const getCategoryIcon = (type) => {
    switch (type) {
      case 'MEDICINE': return Pill;
      case 'APPOINTMENT': return Calendar;
      case 'WORKOUT': return Dumbbell;
      case 'MEAL': return Utensils;
      case 'WATER': return Droplets;
      case 'MEDITATION': return Moon;
      default: return Sparkles;
    }
  };

  const filteredItems = activeSlot === 'ALL'
    ? timelineItems
    : timelineItems.filter(item => item.timeSlot === activeSlot);

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      {/* Header & Time Slot Filters */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-6">
        <div>
          <div className="flex items-center gap-2">
            <Clock className="w-5 h-5 text-emerald-600" />
            <h3 className="text-xl font-extrabold text-slate-900">Smart Today Timeline</h3>
          </div>
          <p className="text-xs text-slate-600 mt-0.5">Adaptive schedule tailored to your health rhythm.</p>
        </div>

        {/* Time Segment Pills */}
        <div className="flex items-center gap-1.5 overflow-x-auto pb-1 scrollbar-none">
          {slots.map(slot => (
            <button
              key={slot}
              onClick={() => setActiveSlot(slot)}
              className={`px-3.5 py-1.5 rounded-2xl text-xs font-bold transition-all whitespace-nowrap ${
                activeSlot === slot
                  ? 'bg-emerald-600 text-white shadow-md shadow-emerald-500/20 scale-105'
                  : 'bg-white/70 text-slate-700 hover:bg-white hover:text-emerald-700'
              }`}
            >
              {slot}
            </button>
          ))}
        </div>
      </div>

      {/* Timeline Items List */}
      <div className="space-y-3.5">
        <AnimatePresence mode="popLayout">
          {filteredItems.map(item => {
            const IconComp = getCategoryIcon(item.type);
            const isCompleted = item.status === 'COMPLETED';
            const isMissed = item.status === 'MISSED';

            return (
              <motion.div
                key={item.id}
                layout
                initial={{ opacity: 0, y: 15 }}
                animate={isMissed ? { opacity: 1, x: [0, -6, 6, -4, 4, 0] } : { opacity: 1, y: 0 }}
                exit={{ opacity: 0, scale: 0.95 }}
                transition={{ duration: 0.3 }}
                onClick={() => toggleItemStatus(item.id)}
                className={`p-4 rounded-2xl border transition-all cursor-pointer flex items-center justify-between gap-4 ${
                  isCompleted
                    ? 'bg-emerald-500/15 border-emerald-500/50 shadow-sm'
                    : isMissed
                    ? 'bg-rose-500/10 border-rose-400/50 shadow-sm'
                    : 'bg-white/80 hover:bg-white border-white/90 shadow-sm hover:shadow-md hover:border-emerald-300'
                }`}
              >
                {/* Left Side: Time & Icon */}
                <div className="flex items-center gap-3.5">
                  <div className={`w-11 h-11 rounded-2xl flex items-center justify-center font-bold text-sm shadow-sm ${
                    isCompleted
                      ? 'bg-emerald-500 text-white'
                      : isMissed
                      ? 'bg-rose-500 text-white'
                      : 'bg-emerald-100 text-emerald-800'
                  }`}>
                    <IconComp className="w-5.5 h-5.5" />
                  </div>

                  <div>
                    <div className="flex items-center gap-2">
                      <span className="text-[11px] font-extrabold text-emerald-800 uppercase tracking-wider bg-emerald-100/80 px-2 py-0.5 rounded-md">
                        {item.timeSlot} • {item.time}
                      </span>
                      <span className="text-[11px] font-bold text-slate-500">[{item.category}]</span>
                    </div>

                    <h4 className={`text-sm sm:text-base font-extrabold mt-0.5 ${
                      isCompleted ? 'text-emerald-950 line-through opacity-85' : 'text-slate-900'
                    }`}>
                      {item.title}
                    </h4>

                    <p className="text-xs text-slate-600 font-medium">
                      {item.detail}
                    </p>
                  </div>
                </div>

                {/* Right Side: Status Badge Action */}
                <motion.div 
                  whileHover={{ scale: 1.08 }}
                  whileTap={{ scale: 0.95 }}
                  className="flex-shrink-0"
                >
                  {isCompleted ? (
                    <span className="inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-full bg-emerald-600 text-white text-xs font-bold shadow-md shadow-emerald-500/20">
                      <CheckCircle2 className="w-4 h-4" /> Taken / Done
                    </span>
                  ) : isMissed ? (
                    <span className="inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-full bg-rose-600 text-white text-xs font-bold shadow-md shadow-rose-500/20 animate-bounce">
                      <AlertCircle className="w-4 h-4" /> Missed
                    </span>
                  ) : (
                    <span className="inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-full bg-white text-emerald-800 border border-emerald-300 hover:bg-emerald-600 hover:text-white text-xs font-bold shadow-xs transition-colors">
                      Tap to Log
                    </span>
                  )}
                </motion.div>
              </motion.div>
            );
          })}
        </AnimatePresence>
      </div>

    </div>
  );
};

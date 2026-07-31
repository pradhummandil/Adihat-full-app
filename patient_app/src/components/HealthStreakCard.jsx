import React from 'react';
import { useHealthData } from '../context/HealthDataContext';
import { Flame, Award, Zap, Trophy, ShieldCheck, Star } from 'lucide-react';
import { motion } from 'framer-motion';

export const HealthStreakCard = () => {
  const { streakData } = useHealthData();

  const categoryStreaks = [
    { name: 'Medicine Adherence', days: 14, icon: '💊', color: 'bg-emerald-100 text-emerald-800' },
    { name: 'Hydration Target', days: 10, icon: '💧', color: 'bg-cyan-100 text-cyan-800' },
    { name: 'Exercise & Walking', days: 5, icon: '🏃', color: 'bg-orange-100 text-orange-800' },
    { name: 'Mindfulness & Meditation', days: 8, icon: '🧘', color: 'bg-purple-100 text-purple-800' },
    { name: 'Healthy Meal Logging', days: 12, icon: '🥗', color: 'bg-teal-100 text-teal-800' }
  ];

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8 overflow-hidden">
      
      {/* Background glowing flame effect */}
      <div className="absolute top-0 right-0 w-64 h-64 bg-radial from-amber-400/20 to-transparent blur-3xl pointer-events-none" />

      <div className="flex flex-col md:flex-row items-center justify-between gap-6 relative z-10">
        
        {/* Left Side: 3D Flame & Level Status */}
        <div className="flex items-center gap-5 w-full md:w-auto">
          <div className="relative w-24 h-24 sm:w-28 sm:h-28 flex items-center justify-center">
            
            {/* Pulsing Flame Halo */}
            <div className="absolute inset-0 rounded-full bg-gradient-to-tr from-amber-500 to-rose-500 blur-xl opacity-50 animate-pulse-slow" />

            <motion.div
              animate={{ scale: [1, 1.06, 1], rotate: [0, 2, -2, 0] }}
              transition={{ duration: 2.5, repeat: Infinity, ease: 'easeInOut' }}
              className="w-20 h-20 sm:w-24 sm:h-24 rounded-3xl bg-gradient-to-tr from-amber-500 via-orange-500 to-rose-500 text-white flex flex-col items-center justify-center shadow-xl border-2 border-white/80"
            >
              <Flame className="w-8 h-8 text-yellow-200 fill-yellow-300 drop-shadow-md" />
              <span className="text-xl sm:text-2xl font-black tracking-tighter">{streakData.currentStreak}</span>
              <span className="text-[9px] font-extrabold uppercase tracking-wider text-amber-100">DAYS STREAK</span>
            </motion.div>
          </div>

          <div>
            <div className="flex items-center gap-2">
              <Trophy className="w-5 h-5 text-amber-500" />
              <h3 className="text-xl sm:text-2xl font-black text-slate-900">Level {streakData.level} Master</h3>
            </div>
            <p className="text-xs text-slate-600 font-semibold mt-0.5">{streakData.levelTitle}</p>

            {/* XP Progress Bar */}
            <div className="w-48 sm:w-64 mt-2">
              <div className="flex items-center justify-between text-[11px] font-extrabold text-slate-700 mb-1">
                <span>XP Progress</span>
                <span>{streakData.xp} / {streakData.nextLevelXp} XP</span>
              </div>
              <div className="w-full h-3 rounded-full bg-slate-200/80 overflow-hidden p-0.5 border border-white">
                <div 
                  className="h-full rounded-full bg-gradient-to-r from-amber-400 via-orange-500 to-rose-500 transition-all duration-1000"
                  style={{ width: `${(streakData.xp / streakData.nextLevelXp) * 100}%` }}
                />
              </div>
            </div>
          </div>
        </div>

        {/* Right Side: Category Streaks & Badges */}
        <div className="flex-1 w-full">
          <h4 className="text-xs font-extrabold uppercase tracking-widest text-slate-500 mb-3">Multi-Category Streaks</h4>
          
          <div className="grid grid-cols-2 sm:grid-cols-3 gap-2.5">
            {categoryStreaks.map((cs, idx) => (
              <div key={idx} className="p-3 rounded-2xl bg-white/80 border border-white/90 shadow-xs flex items-center justify-between gap-2">
                <div className="flex items-center gap-2 overflow-hidden">
                  <span className="text-base">{cs.icon}</span>
                  <span className="text-xs font-bold text-slate-700 truncate">{cs.name}</span>
                </div>
                <span className={`px-2 py-0.5 rounded-md text-xs font-black ${cs.color}`}>
                  {cs.days}d
                </span>
              </div>
            ))}
          </div>
        </div>

      </div>

      {/* Badges Showcase */}
      <div className="mt-5 pt-4 border-t border-slate-200/60 flex items-center justify-between gap-4 overflow-x-auto scrollbar-none">
        {streakData.badges.map(b => (
          <div key={b.id} className="flex items-center gap-2 px-3 py-1.5 rounded-2xl bg-white/70 border border-white/80 flex-shrink-0 shadow-2xs">
            <span className="text-lg">{b.icon}</span>
            <div>
              <span className="text-xs font-extrabold text-slate-900 block">{b.name}</span>
              <span className="text-[10px] text-slate-500 font-medium block">{b.desc}</span>
            </div>
          </div>
        ))}
      </div>

    </div>
  );
};

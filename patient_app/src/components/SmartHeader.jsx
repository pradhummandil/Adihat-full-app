import React from 'react';
import { useAuth } from '../context/AuthContext';
import { useHealthData } from '../context/HealthDataContext';
import { Bell, ShieldAlert, Sparkles, Sun, Calendar, QrCode, UserCheck } from 'lucide-react';
import { motion } from 'framer-motion';

export const SmartHeader = ({ onOpenDigitalId, onOpenNotifications, onTriggerEmergency }) => {
  const { user } = useAuth();
  const { notifications, setIsEmergencyActive } = useHealthData();

  // Dynamic greeting based on current time
  const hour = new Date().getHours();
  let greetingTime = 'Good Morning';
  if (hour >= 12 && hour < 17) greetingTime = 'Good Afternoon';
  else if (hour >= 17) greetingTime = 'Good Evening';

  const formattedDate = new Date().toLocaleDateString('en-US', {
    weekday: 'long',
    month: 'short',
    day: 'numeric'
  });

  return (
    <header className="relative w-full z-30 mb-6">
      <div className="vision-glass rounded-3xl p-5 sm:p-6 flex flex-col md:flex-row md:items-center justify-between gap-5 border border-white/70 shadow-adihat-glass">
        
        {/* Left Side: Avatar & Smart Greeting */}
        <div className="flex items-center gap-4">
          <div className="relative group cursor-pointer" onClick={onOpenDigitalId}>
            <motion.div 
              whileHover={{ scale: 1.06, rotate: 2 }}
              whileTap={{ scale: 0.95 }}
              className="w-14 h-14 sm:w-16 sm:h-16 rounded-2xl p-0.5 bg-gradient-to-tr from-emerald-500 via-mint to-emerald-300 shadow-lg"
            >
              <img
                src={user.avatar}
                alt={user.name}
                className="w-full h-full object-cover rounded-[14px]"
              />
            </motion.div>
            <span className="absolute -bottom-1 -right-1 w-5 h-5 bg-emerald-500 border-2 border-white rounded-full flex items-center justify-center text-[10px] text-white font-bold" title="Verified Biometric Link">
              ✓
            </span>
          </div>

          <div>
            <div className="flex items-center gap-2 flex-wrap">
              <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-emerald-100/90 text-emerald-800 text-xs font-bold border border-emerald-300/60 shadow-xs">
                <Sun className="w-3.5 h-3.5 text-emerald-600" />
                24°C • Sunny • Walking Ideal
              </span>
              <span className="inline-flex items-center gap-1 px-2.5 py-1 rounded-full bg-white/70 text-slate-600 text-xs font-semibold">
                <Calendar className="w-3.5 h-3.5 text-slate-500" />
                {formattedDate}
              </span>
            </div>

            <h1 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mt-1 flex items-center gap-2">
              {greetingTime}, {user.name} <span className="animate-bounce">🌿</span>
            </h1>

            <p className="text-xs sm:text-sm text-slate-600 font-medium flex items-center gap-1.5 mt-0.5">
              <Sparkles className="w-4 h-4 text-emerald-500 flex-shrink-0" />
              <span>AI notices sleep quality improved by <strong>12%</strong> • 2 meds remaining</span>
            </p>
          </div>
        </div>

        {/* Right Side: Tappable Patient ID, Notifications & Emergency Button */}
        <div className="flex items-center gap-3 flex-wrap justify-between md:justify-end">
          
          {/* Tappable Patient ID Pill */}
          <motion.button
            whileHover={{ scale: 1.04 }}
            whileTap={{ scale: 0.95 }}
            onClick={onOpenDigitalId}
            className="flex items-center gap-2 px-3.5 py-2.5 rounded-2xl bg-white/80 hover:bg-white text-emerald-800 border border-emerald-200/80 shadow-sm font-semibold text-xs transition-all group"
            title="Click to view Digital Health ID & QR"
          >
            <div className="w-7 h-7 rounded-xl bg-emerald-500/10 flex items-center justify-center text-emerald-600 group-hover:bg-emerald-500 group-hover:text-white transition-colors">
              <QrCode className="w-4 h-4" />
            </div>
            <div className="text-left">
              <span className="block text-[10px] text-slate-400 font-bold uppercase tracking-wider">Patient ID</span>
              <span className="font-extrabold text-emerald-700 tracking-wider group-hover:underline">{user.patientId}</span>
            </div>
          </motion.button>

          {/* Notification Bell */}
          <motion.button
            whileHover={{ scale: 1.08 }}
            whileTap={{ scale: 0.95 }}
            onClick={onOpenNotifications}
            className="relative w-11 h-11 rounded-2xl bg-white/80 hover:bg-white border border-emerald-100 flex items-center justify-center text-slate-700 shadow-sm hover:shadow transition-all"
            title="Notifications Drawer"
          >
            <Bell className="w-5 h-5 text-slate-700" />
            {notifications.length > 0 && (
              <span className="absolute -top-1 -right-1 w-5 h-5 bg-rose-500 text-white rounded-full text-[11px] font-extrabold flex items-center justify-center shadow-md animate-pulse">
                {notifications.length}
              </span>
            )}
          </motion.button>

          {/* 1-Tap SOS Emergency Button */}
          <motion.button
            whileHover={{ scale: 1.05 }}
            whileTap={{ scale: 0.95 }}
            onClick={() => {
              setIsEmergencyActive(true);
              if (onTriggerEmergency) onTriggerEmergency();
            }}
            className="flex items-center gap-2 px-4 py-2.5 rounded-2xl bg-gradient-to-r from-rose-500 to-red-600 text-white font-bold text-xs shadow-lg shadow-rose-500/30 hover:shadow-rose-500/50 border border-rose-400/40 tracking-wider transition-all animate-pulse"
          >
            <ShieldAlert className="w-4 h-4 text-white" />
            <span>EMERGENCY SOS</span>
          </motion.button>

        </div>
      </div>
    </header>
  );
};

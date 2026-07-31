import React from 'react';
import { useAccessibility } from '../context/AccessibilityContext';
import { useAuth } from '../context/AuthContext';
import { Eye, Zap, Volume2, Wifi, WifiOff, RefreshCw, Shield, Sliders } from 'lucide-react';
import { motion } from 'framer-motion';

export const AccessibilityOfflineBar = () => {
  const { 
    highContrast, toggleHighContrast, 
    reducedMotion, toggleReducedMotion, 
    voiceGuidance, toggleVoiceGuidance,
    isOffline, toggleSimulateOffline,
    offlineQueue, syncOfflineQueue
  } = useAccessibility();

  const { activeRole, switchRole } = useAuth();

  return (
    <div className="w-full z-40 mb-6">
      
      {/* Offline Sync Banner if active */}
      {isOffline && (
        <motion.div
          initial={{ opacity: 0, y: -10 }}
          animate={{ opacity: 1, y: 0 }}
          className="mb-4 p-3.5 rounded-2xl bg-amber-500 text-white shadow-lg flex items-center justify-between gap-3 border border-amber-400"
        >
          <div className="flex items-center gap-2 text-xs font-extrabold">
            <WifiOff className="w-4 h-4" />
            <span>Simulated Offline Mode Active • {offlineQueue.length} Actions Queued</span>
          </div>
          <button
            onClick={syncOfflineQueue}
            className="px-3 py-1 rounded-xl bg-white text-amber-900 font-extrabold text-xs flex items-center gap-1 shadow-sm"
          >
            <RefreshCw className="w-3.5 h-3.5" /> Sync Now
          </button>
        </motion.div>
      )}

      <div className="vision-glass rounded-2xl px-4 py-2.5 flex flex-wrap items-center justify-between gap-3 border border-white/80 shadow-sm text-xs">
        
        {/* Left Side: Accessibility Controls */}
        <div className="flex items-center gap-2 flex-wrap">
          <span className="font-extrabold text-slate-400 uppercase text-[10px] tracking-wider flex items-center gap-1">
            <Sliders className="w-3 h-3" /> Accessibility OS:
          </span>

          <button
            onClick={toggleHighContrast}
            className={`px-2.5 py-1 rounded-xl font-bold transition-colors ${
              highContrast ? 'bg-emerald-600 text-white' : 'bg-white/80 text-slate-700 hover:bg-white'
            }`}
          >
            <Eye className="w-3 h-3 inline mr-1" /> High Contrast
          </button>

          <button
            onClick={toggleReducedMotion}
            className={`px-2.5 py-1 rounded-xl font-bold transition-colors ${
              reducedMotion ? 'bg-emerald-600 text-white' : 'bg-white/80 text-slate-700 hover:bg-white'
            }`}
          >
            <Zap className="w-3 h-3 inline mr-1" /> Reduced Motion
          </button>

          <button
            onClick={toggleVoiceGuidance}
            className={`px-2.5 py-1 rounded-xl font-bold transition-colors ${
              voiceGuidance ? 'bg-emerald-600 text-white' : 'bg-white/80 text-slate-700 hover:bg-white'
            }`}
          >
            <Volume2 className="w-3 h-3 inline mr-1" /> Voice Guidance
          </button>

          <button
            onClick={toggleSimulateOffline}
            className={`px-2.5 py-1 rounded-xl font-bold transition-colors ${
              isOffline ? 'bg-rose-600 text-white' : 'bg-white/80 text-slate-700 hover:bg-white'
            }`}
          >
            {isOffline ? <WifiOff className="w-3 h-3 inline mr-1" /> : <Wifi className="w-3 h-3 inline mr-1" />}
            {isOffline ? 'Offline' : 'Online'}
          </button>
        </div>

        {/* Right Side: Enterprise RBAC Role Switcher Simulator */}
        <div className="flex items-center gap-1.5">
          <span className="font-extrabold text-slate-400 uppercase text-[10px] tracking-wider flex items-center gap-1">
            <Shield className="w-3 h-3" /> RBAC Role:
          </span>
          {['PATIENT', 'DOCTOR', 'SUPER ADMIN'].map(role => (
            <button
              key={role}
              onClick={() => switchRole(role)}
              className={`px-2.5 py-0.5 rounded-lg text-[10px] font-black transition-all ${
                activeRole === role
                  ? 'bg-slate-900 text-white shadow-xs'
                  : 'bg-white/60 text-slate-600 hover:bg-white'
              }`}
            >
              {role}
            </button>
          ))}
        </div>

      </div>
    </div>
  );
};

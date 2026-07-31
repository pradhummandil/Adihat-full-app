import React from 'react';
import { useAuth } from '../context/AuthContext';
import { useHealthData } from '../context/HealthDataContext';
import { ShieldAlert, Phone, MapPin, AlertCircle, HeartPulse, Building2, User } from 'lucide-react';
import { motion } from 'framer-motion';

export const EmergencySosCard = ({ onTriggerEmergency }) => {
  const { user } = useAuth();
  const { setIsEmergencyActive } = useHealthData();

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border-2 border-rose-400/50 shadow-2xl bg-gradient-to-br from-rose-50/60 via-white/80 to-rose-100/40 mb-8 overflow-hidden">
      
      {/* Top Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-5">
        <div className="flex items-center gap-3">
          <div className="w-11 h-11 rounded-2xl bg-rose-600 text-white flex items-center justify-center shadow-lg shadow-rose-500/30 animate-pulse">
            <ShieldAlert className="w-6 h-6" />
          </div>
          <div>
            <h3 className="text-xl font-extrabold text-slate-900">ADIHAT Emergency SOS Command</h3>
            <p className="text-xs text-rose-700 font-bold">Instant 1-Tap Medical Dispatch & Family Siren Alert.</p>
          </div>
        </div>

        <motion.button
          whileHover={{ scale: 1.06 }}
          whileTap={{ scale: 0.95 }}
          onClick={() => {
            setIsEmergencyActive(true);
            onTriggerEmergency();
          }}
          className="px-5 py-3 rounded-2xl bg-gradient-to-r from-rose-600 to-red-700 text-white font-black text-xs tracking-wider shadow-lg shadow-rose-500/40 hover:shadow-rose-500/60 border border-rose-300/40 flex items-center justify-center gap-2 animate-bounce"
        >
          <ShieldAlert className="w-4 h-4" /> 1-TAP SOS DISPATCH
        </motion.button>
      </div>

      {/* Critical Medical Info Grid */}
      <div className="grid grid-cols-1 sm:grid-cols-3 gap-3 mb-4">
        
        {/* Blood & Allergies */}
        <div className="p-3.5 rounded-2xl bg-white/90 border border-rose-200 shadow-xs">
          <span className="text-[10px] font-extrabold uppercase tracking-widest text-slate-500 block mb-1">Blood & Allergies</span>
          <div className="flex items-center justify-between">
            <span className="text-lg font-black text-rose-600">Blood Type: {user.bloodGroup}</span>
            <span className="text-xs font-bold text-slate-700 bg-rose-100 px-2 py-0.5 rounded-md">
              {user.allergies.length} Allergies
            </span>
          </div>
          <p className="text-xs text-slate-600 font-semibold mt-1">
            Allergic to: {user.allergies.join(', ')}
          </p>
        </div>

        {/* Current GPS Location */}
        <div className="p-3.5 rounded-2xl bg-white/90 border border-rose-200 shadow-xs">
          <span className="text-[10px] font-extrabold uppercase tracking-widest text-slate-500 block mb-1">Live Location Ping</span>
          <div className="flex items-center gap-1.5 text-xs font-extrabold text-slate-900">
            <MapPin className="w-4 h-4 text-rose-500 flex-shrink-0" />
            <span className="truncate">122 Healthcare Blvd, Sector 4</span>
          </div>
          <p className="text-[11px] text-emerald-700 font-bold mt-1">
            GPS High Precision Lock Active (± 3m)
          </p>
        </div>

        {/* Nearest Hospital ER */}
        <div className="p-3.5 rounded-2xl bg-white/90 border border-rose-200 shadow-xs">
          <span className="text-[10px] font-extrabold uppercase tracking-widest text-slate-500 block mb-1">Nearest ER Center</span>
          <div className="flex items-center gap-1.5 text-xs font-extrabold text-slate-900">
            <Building2 className="w-4 h-4 text-emerald-600 flex-shrink-0" />
            <span className="truncate">ADIHAT Central Hospital ER</span>
          </div>
          <p className="text-[11px] text-slate-600 font-semibold mt-1">
            1.8 km • 4 mins Trauma Dispatch Time
          </p>
        </div>

      </div>

      {/* Family Emergency Contacts Quick Dial */}
      <div className="p-3.5 rounded-2xl bg-white/80 border border-white/90 flex flex-col sm:flex-row items-center justify-between gap-3">
        <span className="text-xs font-extrabold text-slate-700 flex items-center gap-1">
          <User className="w-4 h-4 text-slate-500" /> Family Emergency Contacts:
        </span>

        <div className="flex items-center gap-2 flex-wrap">
          {user.emergencyContacts.map((c, idx) => (
            <a
              key={idx}
              href={`tel:${c.phone}`}
              className="flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-rose-100/80 hover:bg-rose-200 text-rose-900 text-xs font-bold transition-colors"
            >
              <Phone className="w-3.5 h-3.5 text-rose-600" />
              <span>{c.name} ({c.relation})</span>
            </a>
          ))}
        </div>
      </div>

    </div>
  );
};

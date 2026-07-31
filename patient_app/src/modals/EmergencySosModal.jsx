import React, { useState, useEffect } from 'react';
import { useAuth } from '../context/AuthContext';
import { useHealthData } from '../context/HealthDataContext';
import { ShieldAlert, Phone, MapPin, X, AlertTriangle } from 'lucide-react';
import { motion } from 'framer-motion';

export const EmergencySosModal = ({ isOpen, onClose }) => {
  const { user } = useAuth();
  const { setIsEmergencyActive } = useHealthData();
  const [countdown, setCountdown] = useState(5);
  const [isDispatched, setIsDispatched] = useState(false);

  useEffect(() => {
    if (!isOpen) {
      setCountdown(5);
      setIsDispatched(false);
      return;
    }

    if (countdown > 0 && !isDispatched) {
      const timer = setInterval(() => {
        setCountdown(prev => prev - 1);
      }, 1000);
      return () => clearInterval(timer);
    } else if (countdown === 0 && !isDispatched) {
      setIsDispatched(true);
    }
  }, [isOpen, countdown, isDispatched]);

  if (!isOpen) return null;

  const handleCancel = () => {
    setIsEmergencyActive(false);
    onClose();
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-red-950/80 backdrop-blur-xl animate-pulse">
      <motion.div
        initial={{ opacity: 0, scale: 0.85 }}
        animate={{ opacity: 1, scale: 1 }}
        exit={{ opacity: 0, scale: 0.85 }}
        className="w-full max-w-lg vision-glass rounded-3xl p-6 sm:p-8 border-4 border-rose-500 shadow-2xl bg-gradient-to-b from-rose-900 via-slate-900 to-slate-950 text-white relative text-center overflow-hidden"
      >
        {/* Siren Glow Aura */}
        <div className="absolute inset-0 bg-radial from-rose-500/30 via-transparent to-transparent pointer-events-none animate-ping" />

        {/* Top Emergency Icon */}
        <div className="w-20 h-20 rounded-full bg-rose-600 border-4 border-white text-white flex items-center justify-center mx-auto mb-4 shadow-2xl animate-bounce">
          <ShieldAlert className="w-10 h-10" />
        </div>

        <span className="text-xs font-black tracking-widest text-rose-300 uppercase bg-rose-900/80 px-3 py-1 rounded-full border border-rose-500/50">
          EMERGENCY SOS COMMAND ACTIVE
        </span>

        {!isDispatched ? (
          <div>
            <h2 className="text-2xl sm:text-3xl font-black mt-3">Dispatched Ambulance & Siren</h2>
            <p className="text-xs text-rose-200 font-medium mt-1">
              Automatic GPS lock transmitting to <strong>ADIHAT Central Trauma ER</strong> & emergency contacts in:
            </p>

            {/* Countdown Badge */}
            <div className="text-6xl font-black text-rose-400 my-4 drop-shadow-lg">
              00:0{countdown}
            </div>

            <div className="p-4 rounded-2xl bg-white/10 backdrop-blur-md border border-white/15 text-left space-y-2 mb-6">
              <div className="flex items-center gap-2 text-xs font-bold text-white">
                <MapPin className="w-4 h-4 text-rose-400" />
                <span>GPS Location: 122 Healthcare Blvd, Sector 4</span>
              </div>
              <div className="flex items-center gap-2 text-xs font-bold text-white">
                <Phone className="w-4 h-4 text-emerald-400" />
                <span>Auto-calling: {user.emergencyContacts[0]?.name} ({user.emergencyContacts[0]?.phone})</span>
              </div>
            </div>

            <button
              onClick={handleCancel}
              className="w-full py-3.5 rounded-2xl bg-white text-slate-900 hover:bg-slate-100 font-extrabold text-sm shadow-xl tracking-wider transition-transform active:scale-95"
            >
              FALSE ALARM — CANCEL SOS
            </button>
          </div>
        ) : (
          <div>
            <h2 className="text-2xl font-black text-emerald-400 mt-3">EMERGENCY UNITS DISPATCHED!</h2>
            <p className="text-xs text-slate-300 mt-1">
              Trauma Team #42 is en route. Estimated Arrival: <strong>4 Minutes</strong>. Stay calm and stay on the line.
            </p>

            <div className="p-4 rounded-2xl bg-emerald-900/40 border border-emerald-500/50 text-left my-5 space-y-1.5">
              <span className="text-[10px] font-extrabold uppercase text-emerald-300 block">ACTIVE INCIDENT #EMG-9912</span>
              <p className="text-xs text-white font-bold">✓ Paramedics Contacted</p>
              <p className="text-xs text-white font-bold">✓ Family Notified via SMS & Siren</p>
              <p className="text-xs text-white font-bold">✓ Blood Type O+ Prepped at Hospital</p>
            </div>

            <button
              onClick={handleCancel}
              className="w-full py-3 rounded-2xl bg-emerald-600 hover:bg-emerald-700 text-white font-black text-xs shadow-lg"
            >
              DISMISS ALARM
            </button>
          </div>
        )}

      </motion.div>
    </div>
  );
};

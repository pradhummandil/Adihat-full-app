import React from 'react';
import { useAuth } from '../context/AuthContext';
import { X, QrCode, ShieldCheck, UserCheck, HeartPulse, Copy, Download } from 'lucide-react';
import { motion } from 'framer-motion';

export const DigitalHealthIdModal = ({ isOpen, onClose }) => {
  const { user } = useAuth();

  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/50 backdrop-blur-md">
      <motion.div
        initial={{ opacity: 0, scale: 0.9, y: 20 }}
        animate={{ opacity: 1, scale: 1, y: 0 }}
        exit={{ opacity: 0, scale: 0.9 }}
        className="w-full max-w-lg vision-glass rounded-3xl p-6 sm:p-7 border border-white/90 shadow-2xl relative overflow-hidden"
      >
        {/* Close Button */}
        <button
          onClick={onClose}
          className="absolute top-5 right-5 w-9 h-9 rounded-full bg-white/80 flex items-center justify-center text-slate-500 hover:text-slate-900 shadow-sm"
        >
          <X className="w-5 h-5" />
        </button>

        {/* Card Header */}
        <div className="flex items-center gap-3 mb-6">
          <div className="w-10 h-10 rounded-2xl bg-emerald-600 text-white flex items-center justify-center shadow-md">
            <QrCode className="w-5 h-5" />
          </div>
          <div>
            <h3 className="text-xl font-extrabold text-slate-900">ADIHAT Digital Health ID</h3>
            <p className="text-xs text-slate-600">Enterprise Biometric QR Passport for Hospitals & Labs.</p>
          </div>
        </div>

        {/* VisionOS Digital Health ID Card Visual */}
        <div className="p-6 rounded-3xl bg-gradient-to-tr from-slate-900 via-emerald-950 to-slate-900 text-white shadow-2xl relative overflow-hidden border border-emerald-500/30 mb-6">
          {/* Subtle logo background */}
          <div className="absolute top-4 right-4 text-emerald-400/20 font-black text-6xl pointer-events-none">
            ┼
          </div>

          <div className="flex items-center justify-between mb-4">
            <div className="flex items-center gap-2">
              <span className="w-2.5 h-2.5 rounded-full bg-emerald-400 animate-ping" />
              <span className="text-xs font-black tracking-widest text-emerald-400 uppercase">ADIHAT ECOSYSTEM PASSPORT</span>
            </div>
            <span className="text-[10px] font-extrabold bg-emerald-500/20 text-emerald-300 px-2 py-0.5 rounded-md border border-emerald-500/30">
              VERIFIED
            </span>
          </div>

          {/* User Details */}
          <div className="flex items-center gap-4 mb-5">
            <img
              src={user.avatar}
              alt={user.name}
              className="w-16 h-16 rounded-2xl object-cover border-2 border-emerald-400 shadow-md"
            />
            <div>
              <h4 className="text-xl font-black">{user.fullName}</h4>
              <p className="text-xs text-emerald-300 font-bold">{user.gender} • Age {user.age} • DOB {user.dob}</p>
              <div className="mt-1 inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full bg-emerald-500/30 text-emerald-200 text-xs font-extrabold border border-emerald-400/30">
                Patient ID: {user.patientId}
              </div>
            </div>
          </div>

          {/* QR Code & Clinical Summary */}
          <div className="grid grid-cols-2 gap-4 p-4 rounded-2xl bg-white/10 backdrop-blur-md border border-white/15">
            <div>
              <span className="text-[10px] text-slate-300 uppercase tracking-widest block font-bold">Blood Group</span>
              <span className="text-base font-black text-rose-400 block">{user.bloodGroup}</span>

              <span className="text-[10px] text-slate-300 uppercase tracking-widest block font-bold mt-2">Insurance Cover</span>
              <span className="text-xs font-extrabold text-emerald-300 block">{user.insurance.provider}</span>
            </div>

            {/* Simulated Dynamic QR Code */}
            <div className="flex flex-col items-center justify-center p-2 rounded-xl bg-white text-slate-900">
              <div className="w-16 h-16 bg-slate-900 p-1.5 rounded-lg flex items-center justify-center text-white font-mono text-[9px] text-center">
                [ADIHAT-QR-{user.patientId}]
              </div>
              <span className="text-[9px] font-extrabold text-slate-500 mt-1">Scan for EHR Sync</span>
            </div>
          </div>
        </div>

        {/* Action Buttons */}
        <div className="flex items-center justify-end gap-3">
          <button
            onClick={() => {
              navigator.clipboard.writeText(user.patientId);
              alert(`Patient ID ${user.patientId} copied to clipboard!`);
            }}
            className="flex items-center gap-1.5 px-4 py-2 rounded-2xl bg-white text-slate-800 border border-slate-300 font-bold text-xs hover:bg-slate-50 shadow-xs"
          >
            <Copy className="w-3.5 h-3.5" /> Copy Patient ID
          </button>
          
          <button
            onClick={() => alert(`Saving Digital Health Card for offline access...`)}
            className="flex items-center gap-1.5 px-4 py-2 rounded-2xl bg-emerald-600 hover:bg-emerald-700 text-white font-bold text-xs shadow-md shadow-emerald-500/20"
          >
            <Download className="w-3.5 h-3.5" /> Download Wallet Pass
          </button>
        </div>

      </motion.div>
    </div>
  );
};

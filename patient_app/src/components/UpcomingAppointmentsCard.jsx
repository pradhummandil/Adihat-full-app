import React from 'react';
import { useHealthData } from '../context/HealthDataContext';
import { Calendar, Video, MapPin, Clock, ArrowRight, UserCheck } from 'lucide-react';
import { motion } from 'framer-motion';

export const UpcomingAppointmentsCard = ({ onJoinVideo, onOpenAppointments }) => {
  const { appointments } = useHealthData();

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      <div className="flex items-center justify-between mb-5">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-2xl bg-teal-600 text-white flex items-center justify-center shadow-md">
            <Calendar className="w-5 h-5" />
          </div>
          <div>
            <h3 className="text-xl font-extrabold text-slate-900">Upcoming Doctor Appointments</h3>
            <p className="text-xs text-slate-600">Active consultations & video medical links.</p>
          </div>
        </div>

        <button
          onClick={onOpenAppointments}
          className="flex items-center gap-1 text-xs font-extrabold text-emerald-700 hover:underline"
        >
          <span>All Appointments</span>
          <ArrowRight className="w-3.5 h-3.5" />
        </button>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        {appointments.map((app) => (
          <div
            key={app.id}
            className="p-5 rounded-2xl bg-white/85 border border-white/90 shadow-sm flex flex-col justify-between"
          >
            <div>
              <div className="flex items-center gap-3 mb-3">
                <img
                  src={app.avatar}
                  alt={app.doctor}
                  className="w-12 h-12 rounded-2xl object-cover border-2 border-emerald-400"
                />
                <div>
                  <h4 className="text-base font-extrabold text-slate-900">{app.doctor}</h4>
                  <p className="text-xs font-semibold text-emerald-700">{app.specialty}</p>
                  <p className="text-[11px] text-slate-500 font-medium">{app.hospital}</p>
                </div>
              </div>

              <div className="p-3 rounded-xl bg-emerald-50/70 border border-emerald-100 mb-4 flex items-center justify-between">
                <div className="flex items-center gap-2 text-xs font-bold text-slate-800">
                  <Clock className="w-4 h-4 text-emerald-600" />
                  <span>{app.date}</span>
                </div>
                <span className="text-[10px] font-extrabold uppercase bg-emerald-200 text-emerald-900 px-2 py-0.5 rounded-md">
                  {app.type}
                </span>
              </div>
            </div>

            <div className="flex items-center gap-2">
              {app.type === 'Video Consultation' ? (
                <motion.button
                  whileHover={{ scale: 1.04 }}
                  whileTap={{ scale: 0.95 }}
                  onClick={() => onJoinVideo(app)}
                  className="w-full py-2.5 rounded-2xl bg-gradient-to-r from-emerald-600 to-teal-600 text-white font-extrabold text-xs shadow-md shadow-emerald-500/20 flex items-center justify-center gap-2"
                >
                  <Video className="w-4 h-4" /> Join Telehealth Call
                </motion.button>
              ) : (
                <button
                  onClick={onOpenAppointments}
                  className="w-full py-2.5 rounded-2xl bg-white text-slate-800 border border-slate-300 font-extrabold text-xs shadow-xs flex items-center justify-center gap-2 hover:bg-slate-50"
                >
                  <MapPin className="w-4 h-4 text-emerald-600" /> Get Directions
                </button>
              )}
            </div>
          </div>
        ))}
      </div>

    </div>
  );
};

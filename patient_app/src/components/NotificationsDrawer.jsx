import React from 'react';
import { useHealthData } from '../context/HealthDataContext';
import { Bell, X, Check, Pill, TestTube2, Droplets, ShieldAlert } from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';

export const NotificationsDrawer = ({ isOpen, onClose }) => {
  const { notifications, dismissNotification } = useHealthData();

  if (!isOpen) return null;

  const getNotifIcon = (type) => {
    switch (type) {
      case 'MEDICINE': return Pill;
      case 'LAB': return TestTube2;
      case 'HYDRATION': return Droplets;
      case 'EMERGENCY': return ShieldAlert;
      default: return Bell;
    }
  };

  return (
    <div className="fixed inset-0 z-50 flex justify-end p-4 bg-slate-900/40 backdrop-blur-md">
      <motion.div
        initial={{ opacity: 0, x: 100 }}
        animate={{ opacity: 1, x: 0 }}
        exit={{ opacity: 0, x: 100 }}
        className="w-full max-w-md h-full vision-glass rounded-3xl p-6 border border-white/90 shadow-2xl flex flex-col justify-between overflow-hidden"
      >
        {/* Top bar */}
        <div className="flex items-center justify-between border-b border-slate-200/60 pb-4 mb-4">
          <div className="flex items-center gap-2">
            <Bell className="w-5 h-5 text-emerald-600" />
            <h3 className="text-lg font-extrabold text-slate-900">Notifications & Alerts</h3>
          </div>

          <button
            onClick={onClose}
            className="w-8 h-8 rounded-full bg-white/80 flex items-center justify-center text-slate-500 hover:text-slate-900"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        {/* Notifications List */}
        <div className="flex-1 overflow-y-auto space-y-3 pr-1">
          <AnimatePresence mode="popLayout">
            {notifications.length === 0 ? (
              <div className="text-center py-12 text-slate-400 font-semibold text-xs">
                🎉 All caught up! No unread notifications.
              </div>
            ) : (
              notifications.map((n) => {
                const IconComp = getNotifIcon(n.type);
                return (
                  <motion.div
                    key={n.id}
                    layout
                    initial={{ opacity: 0, y: 10 }}
                    animate={{ opacity: 1, y: 0 }}
                    exit={{ opacity: 0, scale: 0.9 }}
                    className="p-4 rounded-2xl bg-white/85 border border-white/90 shadow-xs flex items-start justify-between gap-3"
                  >
                    <div className="flex items-start gap-3">
                      <div className="w-9 h-9 rounded-xl bg-emerald-100 text-emerald-800 flex items-center justify-center flex-shrink-0 mt-0.5">
                        <IconComp className="w-4.5 h-4.5" />
                      </div>
                      <div>
                        <div className="flex items-center gap-2">
                          <h4 className="text-sm font-extrabold text-slate-900">{n.title}</h4>
                          <span className="text-[10px] text-slate-400 font-bold">{n.time}</span>
                        </div>
                        <p className="text-xs text-slate-600 font-medium mt-0.5">{n.message}</p>
                      </div>
                    </div>

                    <button
                      onClick={() => dismissNotification(n.id)}
                      className="text-slate-400 hover:text-slate-700 p-1"
                      title="Dismiss"
                    >
                      <Check className="w-4 h-4" />
                    </button>
                  </motion.div>
                );
              })
            )}
          </AnimatePresence>
        </div>

        {/* Bottom Button */}
        <div className="pt-4 border-t border-slate-200/60 text-center">
          <p className="text-[11px] text-slate-400 font-semibold">VisionOS Floating Glass Notification Center</p>
        </div>

      </motion.div>
    </div>
  );
};

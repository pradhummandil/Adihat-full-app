import React from 'react';
import { useAiHealth } from '../context/AiHealthContext';
import { Sparkles, AlertCircle, Calendar, CheckCircle2, ArrowRight, Lightbulb } from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';

export const ContextualAiBanner = ({ onTriggerAction }) => {
  const { contextualAlerts } = useAiHealth();

  if (contextualAlerts.length === 0) return null;

  return (
    <div className="space-y-3 mb-8">
      <AnimatePresence>
        {contextualAlerts.map((alert) => (
          <motion.div
            key={alert.id}
            initial={{ opacity: 0, y: 15 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, scale: 0.95 }}
            className={`vision-glass rounded-3xl p-5 sm:p-6 border relative overflow-hidden shadow-adihat-glass ${
              alert.severity === 'warning'
                ? 'border-amber-300/80 bg-amber-50/40'
                : alert.severity === 'success'
                ? 'border-emerald-300/80 bg-emerald-50/40'
                : 'border-cyan-300/80 bg-cyan-50/40'
            }`}
          >
            <div className="flex flex-col md:flex-row md:items-center justify-between gap-4">
              
              {/* Left Side: Icon & Contextual Prompt */}
              <div className="flex items-start gap-3.5">
                <div className={`w-10 h-10 rounded-2xl flex items-center justify-center text-white shadow-md flex-shrink-0 mt-0.5 ${
                  alert.severity === 'warning' ? 'bg-amber-500' : alert.severity === 'success' ? 'bg-emerald-600' : 'bg-cyan-600'
                }`}>
                  <Sparkles className="w-5 h-5" />
                </div>

                <div>
                  <div className="flex items-center gap-2">
                    <span className="text-[10px] font-extrabold uppercase tracking-widest px-2.5 py-0.5 rounded-md bg-white/80 text-slate-800 shadow-2xs">
                      PROACTIVE CONTEXTUAL AI
                    </span>
                    <span className="text-[10px] font-bold text-slate-500">• {alert.title}</span>
                  </div>

                  <h4 className="text-base sm:text-lg font-extrabold text-slate-900 mt-1">
                    "{alert.prompt}"
                  </h4>

                  <p className="text-xs text-slate-700 font-medium leading-relaxed mt-1 flex items-center gap-1.5">
                    <Lightbulb className="w-4 h-4 text-amber-500 flex-shrink-0" />
                    <span><strong>WHY AI recommends this:</strong> {alert.why}</span>
                  </p>
                </div>
              </div>

              {/* Right Side: Action Button */}
              <motion.button
                whileHover={{ scale: 1.05 }}
                whileTap={{ scale: 0.95 }}
                onClick={() => onTriggerAction(alert)}
                className={`px-5 py-2.5 rounded-2xl text-white font-extrabold text-xs shadow-md flex items-center gap-1.5 whitespace-nowrap self-end md:self-center ${
                  alert.severity === 'warning' ? 'bg-amber-600 hover:bg-amber-700' : alert.severity === 'success' ? 'bg-emerald-600 hover:bg-emerald-700' : 'bg-cyan-600 hover:bg-cyan-700'
                }`}
              >
                <span>{alert.actionText}</span>
                <ArrowRight className="w-3.5 h-3.5" />
              </motion.button>

            </div>
          </motion.div>
        ))}
      </AnimatePresence>
    </div>
  );
};

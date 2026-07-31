import React from 'react';
import { X, TestTube2, Download, Share2, Sparkles, CheckCircle2 } from 'lucide-react';
import { motion } from 'framer-motion';

export const LabReportDetailModal = ({ isOpen, report, onClose }) => {
  if (!isOpen || !report) return null;

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/50 backdrop-blur-md">
      <motion.div
        initial={{ opacity: 0, scale: 0.9 }}
        animate={{ opacity: 1, scale: 1 }}
        exit={{ opacity: 0, scale: 0.9 }}
        className="w-full max-w-2xl vision-glass rounded-3xl p-6 sm:p-7 border border-white/90 shadow-2xl relative overflow-hidden"
      >
        <button
          onClick={onClose}
          className="absolute top-5 right-5 w-9 h-9 rounded-full bg-white/80 flex items-center justify-center text-slate-500 hover:text-slate-900"
        >
          <X className="w-5 h-5" />
        </button>

        <div className="flex items-center gap-3 mb-6">
          <div className="w-11 h-11 rounded-2xl bg-indigo-600 text-white flex items-center justify-center shadow-md">
            <TestTube2 className="w-6 h-6" />
          </div>
          <div>
            <span className="text-[10px] font-extrabold uppercase tracking-widest text-indigo-700 bg-indigo-100 px-2.5 py-0.5 rounded-md">
              {report.facility}
            </span>
            <h3 className="text-xl font-black text-slate-900 mt-1">{report.title}</h3>
          </div>
        </div>

        {/* AI Insight Box */}
        <div className="p-4 rounded-2xl bg-indigo-50 border border-indigo-200 mb-6 flex items-start gap-3">
          <Sparkles className="w-5 h-5 text-indigo-600 flex-shrink-0 mt-0.5" />
          <div>
            <h4 className="text-xs font-extrabold text-indigo-900 uppercase">AI Pathology Synthesis</h4>
            <p className="text-xs text-slate-700 font-medium leading-relaxed mt-1">
              {report.aiSummary}
            </p>
          </div>
        </div>

        {/* Values Table */}
        <div className="space-y-2 mb-6">
          <h4 className="text-xs font-extrabold uppercase tracking-wider text-slate-500 mb-2">Biomarker Values Breakdown</h4>
          {report.keyValues.map((kv, idx) => (
            <div key={idx} className="p-3 rounded-xl bg-white/90 border border-slate-200/80 flex items-center justify-between">
              <div>
                <span className="text-xs font-extrabold text-slate-900">{kv.name}</span>
                <span className="text-[11px] text-slate-500 font-semibold block">Clinical Standard Unit</span>
              </div>

              <div className="text-right">
                <span className="text-sm font-black text-slate-900">{kv.val}</span>
                <span className="text-[10px] font-extrabold text-emerald-700 uppercase block">{kv.status}</span>
              </div>
            </div>
          ))}
        </div>

        <div className="flex items-center justify-end gap-3 pt-4 border-t border-slate-200">
          <button
            onClick={() => alert(`Downloading official signed PDF...`)}
            className="flex items-center gap-1.5 px-4 py-2 rounded-2xl bg-indigo-600 hover:bg-indigo-700 text-white font-bold text-xs shadow-md"
          >
            <Download className="w-3.5 h-3.5" /> Download Full PDF
          </button>
        </div>

      </motion.div>
    </div>
  );
};

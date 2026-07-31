import React from 'react';
import { useHealthData } from '../context/HealthDataContext';
import { TestTube2, Download, Share2, Sparkles, FileText, CheckCircle2 } from 'lucide-react';
import { motion } from 'framer-motion';

export const LabReportsCard = ({ onOpenLabDetail }) => {
  const { labReports } = useHealthData();

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      <div className="flex items-center justify-between mb-5">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-2xl bg-indigo-600 text-white flex items-center justify-center shadow-md">
            <TestTube2 className="w-5 h-5" />
          </div>
          <div>
            <h3 className="text-xl font-extrabold text-slate-900">Laboratory Diagnostic Reports</h3>
            <p className="text-xs text-slate-600">AI-analyzed blood work & clinical pathology.</p>
          </div>
        </div>

        <span className="px-3 py-1 rounded-full bg-indigo-100 text-indigo-800 text-xs font-extrabold">
          2 Reports Active
        </span>
      </div>

      <div className="space-y-4">
        {labReports.map((report) => (
          <div
            key={report.id}
            className="p-5 rounded-2xl bg-white/85 border border-white/90 shadow-sm flex flex-col gap-3"
          >
            <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
              <div>
                <span className="text-[10px] font-extrabold text-indigo-700 bg-indigo-50 px-2 py-0.5 rounded-md">
                  {report.facility} • {report.date}
                </span>
                <h4 className="text-base font-extrabold text-slate-900 mt-1">{report.title}</h4>
              </div>

              <div className="flex items-center gap-2">
                <motion.button
                  whileHover={{ scale: 1.05 }}
                  whileTap={{ scale: 0.95 }}
                  onClick={() => onOpenLabDetail(report)}
                  className="px-3.5 py-1.5 rounded-xl bg-indigo-600 text-white text-xs font-bold shadow-sm"
                >
                  View Details & AI Analysis
                </motion.button>
              </div>
            </div>

            {/* AI Summary Box */}
            <div className="p-3.5 rounded-xl bg-indigo-50/70 border border-indigo-100 flex items-start gap-2.5">
              <Sparkles className="w-4 h-4 text-indigo-600 flex-shrink-0 mt-0.5" />
              <p className="text-xs text-slate-700 font-medium leading-relaxed">
                <strong>AI Summary:</strong> {report.aiSummary}
              </p>
            </div>

            {/* Quick Values */}
            <div className="grid grid-cols-2 sm:grid-cols-4 gap-2 pt-1">
              {report.keyValues.map((kv, idx) => (
                <div key={idx} className="p-2 rounded-xl bg-slate-50 border border-slate-200/60 text-center">
                  <span className="text-[10px] text-slate-500 font-bold block truncate">{kv.name}</span>
                  <span className="text-xs font-extrabold text-slate-900 mt-0.5 block">{kv.val}</span>
                  <span className="text-[9px] font-extrabold text-emerald-700 block uppercase">{kv.status}</span>
                </div>
              ))}
            </div>

            {/* Action Bar */}
            <div className="flex items-center justify-end gap-3 pt-2 border-t border-slate-100">
              <button 
                onClick={() => alert(`Downloading official PDF report for ${report.title}...`)}
                className="flex items-center gap-1 text-xs font-bold text-slate-600 hover:text-indigo-700"
              >
                <Download className="w-3.5 h-3.5" /> Download PDF
              </button>
              <span>•</span>
              <button 
                onClick={() => alert(`Report shared with Dr. Matteo Romano via ADIHAT EHR Network.`)}
                className="flex items-center gap-1 text-xs font-bold text-slate-600 hover:text-emerald-700"
              >
                <Share2 className="w-3.5 h-3.5" /> Share with Doctor
              </button>
            </div>

          </div>
        ))}
      </div>

    </div>
  );
};

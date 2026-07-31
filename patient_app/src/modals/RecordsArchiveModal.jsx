import React from 'react';
import { X, FileText, Download, Share2, Search, Filter } from 'lucide-react';
import { motion } from 'framer-motion';

export const RecordsArchiveModal = ({ isOpen, onClose }) => {
  if (!isOpen) return null;

  const records = [
    { title: 'Cardiology Consultation Note', doctor: 'Dr. Matteo Romano', date: '20 July 2026', type: 'EHR Clinical Note', size: '1.4 MB' },
    { title: 'Lipid & Cardiac Panel Report', doctor: 'ADIHAT Central Lab', date: '24 July 2026', type: 'Pathology PDF', size: '2.1 MB' },
    { title: 'Chest X-Ray Digital DICOM', doctor: 'ADIHAT Imaging Center', date: '15 May 2026', type: 'Radiology DICOM', size: '18.4 MB' },
    { title: 'Prescription & Dosage Log', doctor: 'Dr. Anshika Gupta', date: '10 June 2026', type: 'Rx Order', size: '850 KB' }
  ];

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
          <div className="w-11 h-11 rounded-2xl bg-slate-900 text-white flex items-center justify-center shadow-md">
            <FileText className="w-6 h-6" />
          </div>
          <div>
            <h3 className="text-xl font-black text-slate-900">EHR Medical Records Archive</h3>
            <p className="text-xs text-slate-600">Encrypted clinical history & downloadable files.</p>
          </div>
        </div>

        <div className="space-y-3 mb-6">
          {records.map((r, idx) => (
            <div key={idx} className="p-4 rounded-2xl bg-white/90 border border-slate-200/80 flex items-center justify-between gap-3">
              <div>
                <span className="text-[10px] font-extrabold uppercase text-emerald-800 bg-emerald-100 px-2 py-0.5 rounded-md">
                  {r.type} • {r.date}
                </span>
                <h4 className="text-sm font-extrabold text-slate-900 mt-1">{r.title}</h4>
                <p className="text-xs text-slate-500 font-medium">{r.doctor} • {r.size}</p>
              </div>

              <button
                onClick={() => alert(`Exporting ${r.title} (${r.size})...`)}
                className="px-3.5 py-1.5 rounded-xl bg-slate-900 text-white text-xs font-bold shadow-sm flex items-center gap-1"
              >
                <Download className="w-3.5 h-3.5" /> Export
              </button>
            </div>
          ))}
        </div>

      </motion.div>
    </div>
  );
};

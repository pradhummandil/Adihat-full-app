import React, { useState } from 'react';
import { Search, Sparkles, X, UserCheck, Pill, TestTube2, Building2, FileText, ShieldAlert } from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';

export const GlobalAiSearch = ({ onSelectResult }) => {
  const [query, setQuery] = useState('');
  const [isFocused, setIsFocused] = useState(false);

  const database = [
    { title: 'Dr. Matteo Romano', category: 'Doctor', type: 'Cardiologist', icon: UserCheck, desc: 'Senior Cardiologist • ADIHAT Central Hospital' },
    { title: 'Dr. Anshika Gupta', category: 'Doctor', type: 'General Physician', icon: UserCheck, desc: 'Wellness & Preventive Health Specialist' },
    { title: 'Paracetamol 500mg', category: 'Medicine', type: 'Pain Relief & Fever', icon: Pill, desc: '1 Tablet after morning meal' },
    { title: 'Amoxicillin 250mg', category: 'Medicine', type: 'Antibiotic', icon: Pill, desc: '1 Capsule after lunch' },
    { title: 'Lipid & Cardiac Panel Report', category: 'Report', type: 'Pathology PDF', icon: TestTube2, desc: 'ADIHAT Central Diagnostics Lab • 24 July 2026' },
    { title: 'HbA1c Glucose Test', category: 'Lab Test', type: 'Diabetes Profile', icon: TestTube2, desc: 'Normal 5.4% Result' },
    { title: 'ADIHAT Central Trauma Hospital', category: 'Hospital', type: '24/7 ER Center', icon: Building2, desc: '1.8 km • 4 mins Emergency Ambulance' },
    { title: 'ADIHAT Care Shield Gold', category: 'Insurance', type: '$500,000 Coverage', icon: FileText, desc: 'Policy ADH-9982-2026' },
    { title: 'Cardiology Consultation EHR Note', category: 'Medical Record', type: 'Clinical EHR', icon: FileText, desc: 'Uploaded 20 July 2026' },
    { title: 'Chest Pain or Shortness of Breath', category: 'Symptom', type: 'Emergency Alert', icon: ShieldAlert, desc: 'Triggers 1-Tap SOS Dispatch' }
  ];

  const filtered = query.trim() === ''
    ? []
    : database.filter(item => 
        item.title.toLowerCase().includes(query.toLowerCase()) ||
        item.category.toLowerCase().includes(query.toLowerCase()) ||
        item.type.toLowerCase().includes(query.toLowerCase())
      );

  return (
    <div className="relative w-full z-30 mb-6">
      
      {/* Search Input Bar */}
      <div className="vision-glass rounded-2xl p-2 sm:p-2.5 flex items-center gap-3 border border-white/80 shadow-md transition-all focus-within:ring-2 focus-within:ring-emerald-500">
        <div className="w-9 h-9 rounded-xl bg-emerald-500 text-white flex items-center justify-center flex-shrink-0 shadow-sm">
          <Search className="w-4.5 h-4.5" />
        </div>

        <input
          type="text"
          value={query}
          onFocus={() => setIsFocused(true)}
          onChange={e => setQuery(e.target.value)}
          placeholder="Global AI Search... Type doctors, medicines, lab reports, symptoms, or insurance..."
          className="flex-1 bg-transparent text-xs sm:text-sm text-slate-900 font-semibold focus:outline-none placeholder-slate-400"
        />

        {query && (
          <button
            onClick={() => setQuery('')}
            className="w-7 h-7 rounded-full bg-slate-200/80 flex items-center justify-center text-slate-500 hover:text-slate-900"
          >
            <X className="w-3.5 h-3.5" />
          </button>
        )}

        <div className="hidden sm:flex items-center gap-1 px-2.5 py-1 rounded-lg bg-emerald-100/80 text-emerald-800 text-[10px] font-extrabold">
          <Sparkles className="w-3 h-3 text-emerald-600" />
          <span>AI Search OS</span>
        </div>
      </div>

      {/* Floating Dropdown Results */}
      <AnimatePresence>
        {query.trim() !== '' && (
          <motion.div
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: 10 }}
            className="absolute top-14 left-0 right-0 vision-glass rounded-3xl p-4 border border-white/90 shadow-2xl z-50 max-h-80 overflow-y-auto space-y-2"
          >
            <div className="flex items-center justify-between text-[11px] font-extrabold text-slate-400 uppercase tracking-wider px-2 mb-1">
              <span>Search Results ({filtered.length})</span>
              <span>ADIHAT Indexed Ecosystem</span>
            </div>

            {filtered.length === 0 ? (
              <div className="p-4 text-center text-xs font-semibold text-slate-500">
                No matching ecosystem record found for "{query}". Try searching "Doctor", "Lipid", or "Paracetamol".
              </div>
            ) : (
              filtered.map((res, idx) => {
                const IconComp = res.icon;
                return (
                  <motion.div
                    key={idx}
                    whileHover={{ scale: 1.01, x: 2 }}
                    onClick={() => {
                      if (onSelectResult) onSelectResult(res);
                      setQuery('');
                    }}
                    className="p-3 rounded-2xl bg-white/90 hover:bg-emerald-50/90 border border-slate-200/80 shadow-xs flex items-center justify-between gap-3 cursor-pointer transition-colors"
                  >
                    <div className="flex items-center gap-3">
                      <div className="w-9 h-9 rounded-xl bg-emerald-100 text-emerald-800 flex items-center justify-center flex-shrink-0">
                        <IconComp className="w-4.5 h-4.5" />
                      </div>
                      <div>
                        <div className="flex items-center gap-2">
                          <h4 className="text-xs sm:text-sm font-extrabold text-slate-900">{res.title}</h4>
                          <span className="text-[9px] font-black uppercase tracking-wider bg-slate-100 text-slate-700 px-2 py-0.5 rounded-md">
                            {res.category}
                          </span>
                        </div>
                        <p className="text-[11px] text-slate-500 font-medium">{res.desc}</p>
                      </div>
                    </div>
                  </motion.div>
                );
              })
            )}
          </motion.div>
        )}
      </AnimatePresence>

    </div>
  );
};

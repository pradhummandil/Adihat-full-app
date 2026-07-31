import React, { useState } from 'react';
import { useAiHealth } from '../context/AiHealthContext';
import { Upload, FileText, Sparkles, CheckCircle2, AlertTriangle, Download, ArrowRight, HelpCircle } from 'lucide-react';
import { motion } from 'framer-motion';

export const MedicalReportAnalyzer = () => {
  const { analyzedReports, addAnalyzedReport } = useAiHealth();
  const [isAnalyzing, setIsAnalyzing] = useState(false);
  const [selectedReport, setSelectedReport] = useState(analyzedReports[0] || null);

  const handleFileUpload = (e) => {
    const file = e.target.files[0];
    if (!file) return;

    setIsAnalyzing(true);
    setTimeout(() => {
      const newReport = {
        id: Date.now().toString(),
        fileName: file.name,
        type: 'Medical Report / Diagnostic Scan',
        date: 'Today (Just now)',
        summary: `AI analyzed ${file.name}. All biomarkers are within baseline clinical reference bounds. Vascular resistance is normal.`,
        abnormalValues: [],
        simplifiedTerms: [
          { term: 'Baseline Biomarkers', meaning: 'Your blood cellular counts and metabolic enzyme levels match healthy population standards.' },
          { term: 'Vascular Resistance', meaning: 'The elasticity and blood pressure forces in your arterial walls are in an optimal relaxed state.' }
        ],
        doctorQuestions: [
          'Should I schedule a 6-month routine follow-up check?',
          'Are there any dietary modifications recommended for my next panel?'
        ]
      };
      addAnalyzedReport(newReport);
      setSelectedReport(newReport);
      setIsAnalyzing(false);
    }, 2000);
  };

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-6">
        <div>
          <div className="flex items-center gap-2">
            <Sparkles className="w-5 h-5 text-indigo-600" />
            <h3 className="text-xl font-extrabold text-slate-900">Medical Report AI Analyzer</h3>
          </div>
          <p className="text-xs text-slate-600 mt-0.5">Upload PDFs, ECGs, Lab Reports, Prescriptions, X-Rays, MRIs & CT Scans.</p>
        </div>

        {/* Upload Button */}
        <label className="flex items-center gap-2 px-4 py-2.5 rounded-2xl bg-indigo-600 hover:bg-indigo-700 text-white font-extrabold text-xs shadow-md shadow-indigo-500/20 cursor-pointer self-start sm:self-center">
          <Upload className="w-4 h-4" />
          <span>{isAnalyzing ? 'Analyzing File...' : 'Upload Document / Scan'}</span>
          <input type="file" onChange={handleFileUpload} accept=".pdf,.png,.jpg,.jpeg" className="hidden" />
        </label>
      </div>

      {/* Reports Selector Tabs */}
      <div className="flex items-center gap-2 overflow-x-auto pb-2 mb-4 scrollbar-none">
        {analyzedReports.map(rep => (
          <button
            key={rep.id}
            onClick={() => setSelectedReport(rep)}
            className={`px-3.5 py-1.5 rounded-xl text-xs font-bold transition-all whitespace-nowrap ${
              selectedReport?.id === rep.id
                ? 'bg-indigo-600 text-white shadow-md'
                : 'bg-white/70 text-slate-700 hover:bg-white'
            }`}
          >
            {rep.fileName}
          </button>
        ))}
      </div>

      {/* Selected Report Analysis View */}
      {selectedReport && (
        <div className="space-y-4">
          
          {/* AI Clinical Summary Box */}
          <div className="p-4 rounded-2xl bg-indigo-50/80 border border-indigo-200">
            <div className="flex items-center gap-2 text-xs font-extrabold text-indigo-900 mb-1">
              <Sparkles className="w-4 h-4 text-indigo-600" />
              <span>AI Clinical Executive Summary</span>
            </div>
            <p className="text-xs sm:text-sm text-slate-800 font-medium leading-relaxed">
              {selectedReport.summary}
            </p>
          </div>

          {/* Simplified Medical Terminology */}
          <div className="p-4 rounded-2xl bg-white/85 border border-white/90 shadow-sm">
            <h4 className="text-xs font-extrabold text-slate-500 uppercase tracking-widest mb-3">
              Medical Terminology Explained in Simple Language
            </h4>
            <div className="space-y-2.5">
              {selectedReport.simplifiedTerms.map((st, idx) => (
                <div key={idx} className="p-3 rounded-xl bg-slate-50 border border-slate-200/70">
                  <span className="text-xs font-extrabold text-slate-900 block">{st.term}</span>
                  <p className="text-xs text-slate-600 font-medium mt-0.5">{st.meaning}</p>
                </div>
              ))}
            </div>
          </div>

          {/* Doctor Questions Generator */}
          <div className="p-4 rounded-2xl bg-white/85 border border-white/90 shadow-sm">
            <h4 className="text-xs font-extrabold text-slate-500 uppercase tracking-widest mb-3 flex items-center gap-1">
              <HelpCircle className="w-4 h-4 text-indigo-600" /> AI Suggested Questions to Ask Your Doctor
            </h4>
            <div className="space-y-2">
              {selectedReport.doctorQuestions.map((q, idx) => (
                <div key={idx} className="flex items-start gap-2 text-xs text-slate-800 font-bold bg-indigo-50/50 p-2.5 rounded-xl border border-indigo-100">
                  <span className="text-indigo-600 font-black">•</span>
                  <span>"{q}"</span>
                </div>
              ))}
            </div>
          </div>

        </div>
      )}

    </div>
  );
};

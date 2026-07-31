import React, { useState } from 'react';
import { useAiHealth } from '../context/AiHealthContext';
import { Sparkles, ShieldCheck, Heart, Activity, Droplets, CheckCircle2, Info, Database, Clock } from 'lucide-react';
import { motion } from 'framer-motion';

export const AiHealthInsightsFeed = () => {
  const { insightsFeed } = useAiHealth();
  const [selectedCategory, setSelectedCategory] = useState('ALL');

  const categories = ['ALL', 'Cardiology & HR', 'Lipid Interpretation', 'Hydration & Metabolism'];

  const filtered = selectedCategory === 'ALL'
    ? insightsFeed
    : insightsFeed.filter(i => i.category === selectedCategory);

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      {/* Header & Filter Pills */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-6">
        <div>
          <div className="flex items-center gap-2">
            <Sparkles className="w-5 h-5 text-emerald-600" />
            <h3 className="text-xl font-extrabold text-slate-900">AI Health Insights Feed</h3>
          </div>
          <p className="text-xs text-slate-600 mt-0.5">Continuous clinical pattern recognition with explainable rationale.</p>
        </div>

        <div className="flex items-center gap-1.5 overflow-x-auto pb-1 scrollbar-none">
          {categories.map(cat => (
            <button
              key={cat}
              onClick={() => setSelectedCategory(cat)}
              className={`px-3.5 py-1.5 rounded-2xl text-xs font-bold transition-all whitespace-nowrap ${
                selectedCategory === cat
                  ? 'bg-emerald-600 text-white shadow-md shadow-emerald-500/20'
                  : 'bg-white/70 text-slate-700 hover:bg-white'
              }`}
            >
              {cat}
            </button>
          ))}
        </div>
      </div>

      {/* Insights Cards List */}
      <div className="space-y-4">
        {filtered.map((item) => (
          <motion.div
            key={item.id}
            whileHover={{ y: -3 }}
            className="p-5 rounded-2xl bg-white/85 border border-white/90 shadow-sm flex flex-col justify-between gap-3"
          >
            {/* Top Bar: Title & Confidence Badge */}
            <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
              <div className="flex items-center gap-2">
                <span className="text-[10px] font-extrabold uppercase tracking-wider bg-emerald-100 text-emerald-900 px-2.5 py-0.5 rounded-md">
                  {item.category}
                </span>
                <h4 className="text-base font-extrabold text-slate-900">{item.title}</h4>
              </div>

              <div className="flex items-center gap-2">
                <span className="text-xs font-black text-emerald-700 bg-emerald-50 px-2.5 py-1 rounded-full border border-emerald-200">
                  {item.confidence}% Confidence
                </span>
                <span className="text-[11px] font-bold text-slate-400 flex items-center gap-1">
                  <Clock className="w-3 h-3" /> {item.timeGenerated}
                </span>
              </div>
            </div>

            {/* Clinical Summary */}
            <p className="text-xs sm:text-sm text-slate-700 font-medium leading-relaxed">
              {item.summary}
            </p>

            {/* Why This Matters & Action Grid */}
            <div className="grid grid-cols-1 md:grid-cols-2 gap-3 p-3.5 rounded-xl bg-slate-50 border border-slate-200/80">
              <div>
                <span className="text-[10px] font-extrabold text-slate-500 uppercase tracking-widest block mb-0.5">
                  Why This Matters
                </span>
                <p className="text-xs font-bold text-slate-800">{item.whyMatters}</p>
              </div>

              <div>
                <span className="text-[10px] font-extrabold text-emerald-800 uppercase tracking-widest block mb-0.5">
                  Recommended Action
                </span>
                <p className="text-xs font-bold text-emerald-900">{item.recommendedAction}</p>
              </div>
            </div>

            {/* Source Data Footer */}
            <div className="flex items-center justify-between text-[11px] text-slate-400 font-semibold pt-1">
              <span className="flex items-center gap-1">
                <Database className="w-3 h-3 text-slate-400" /> Source Data: <strong>{item.sourceData}</strong>
              </span>
              <span className="text-emerald-700 font-bold hover:underline cursor-pointer">
                View Underlying Biometrics →
              </span>
            </div>

          </motion.div>
        ))}
      </div>

    </div>
  );
};

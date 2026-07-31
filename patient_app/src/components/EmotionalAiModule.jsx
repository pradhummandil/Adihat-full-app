import React, { useState } from 'react';
import { Brain, Smile, Heart, Sparkles, Mic, BookOpen, Volume2, UserCheck, ShieldAlert } from 'lucide-react';
import { motion } from 'framer-motion';

export const EmotionalAiModule = () => {
  const [userAffirmation, setUserAffirmation] = useState("I am capable of achieving balance, peace, and deep vitality today.");

  const affirmations = [
    "I am capable of achieving balance, peace, and deep vitality today.",
    "My body heals and strengthens with every breath I take.",
    "I choose calm thoughts and nurture my well-being.",
    "My cardiovascular and mental systems are resilient and thriving."
  ];

  const rotateAffirmation = () => {
    const next = affirmations[(affirmations.indexOf(userAffirmation) + 1) % affirmations.length];
    setUserAffirmation(next);
  };

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-6">
        <div>
          <div className="flex items-center gap-2">
            <Brain className="w-5 h-5 text-purple-600" />
            <h3 className="text-xl font-extrabold text-slate-900">Emotional AI & Mental Companion</h3>
          </div>
          <p className="text-xs text-slate-600 mt-0.5">Emotion-aware bio-feedback & supportive psychological suggestions.</p>
        </div>

        <span className="px-3 py-1 rounded-full bg-purple-100 text-purple-800 text-xs font-extrabold">
          Supportive AI Mode Active
        </span>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        
        {/* Emotion Detection & Observations */}
        <div className="p-5 rounded-2xl bg-white/85 border border-white/90 shadow-sm">
          <div className="flex items-center gap-2 text-xs font-extrabold text-purple-900 mb-2">
            <Sparkles className="w-4 h-4 text-purple-600" />
            <span>AI Supportive Mood Observations</span>
          </div>

          <p className="text-xs text-slate-700 font-medium leading-relaxed mb-3">
            Based on quiet vocal pitch analysis and steady 72 BPM heart rate variability, you appear to be experiencing a <strong>Serene & Reflective Baseline (92%)</strong> today.
          </p>

          <div className="p-3 rounded-xl bg-purple-50 border border-purple-100 text-xs text-purple-900 font-bold flex items-center justify-between">
            <span>Current Emotional State: Serene</span>
            <span className="text-[10px] bg-purple-200 px-2 py-0.5 rounded-md">Vitals Correlated</span>
          </div>
        </div>

        {/* Daily Positive Affirmation Engine */}
        <div className="p-5 rounded-2xl bg-gradient-to-tr from-purple-900 to-indigo-900 text-white shadow-xl flex flex-col justify-between border border-purple-800">
          <div>
            <span className="text-[10px] font-black uppercase tracking-widest text-purple-300 block mb-1">
              DAILY POSITIVE AFFIRMATION
            </span>
            <p className="text-sm font-extrabold italic text-purple-100 mt-1">
              "{userAffirmation}"
            </p>
          </div>

          <button
            onClick={rotateAffirmation}
            className="mt-4 px-4 py-2 rounded-xl bg-white/20 hover:bg-white/30 text-white text-xs font-bold self-end backdrop-blur-md border border-white/20 transition-colors"
          >
            New Affirmation ✨
          </button>
        </div>

      </div>

    </div>
  );
};

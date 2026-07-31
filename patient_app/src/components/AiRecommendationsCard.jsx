import React, { useState } from 'react';
import { Sparkles, Volume2, VolumeX, CheckCircle, ArrowRight, Lightbulb } from 'lucide-react';
import { motion } from 'framer-motion';

export const AiRecommendationsCard = () => {
  const [isPlaying, setIsPlaying] = useState(false);
  const [activeTab, setActiveTab] = useState(0);

  const recommendations = [
    {
      id: 1,
      title: 'Take Vitamin D3 60,000 IU',
      why: 'Serum Vitamin D was 22 ng/mL in your June lab panel. Weekly supplementation boosts immune efficiency & bone density.',
      category: 'Nutrition',
      actionText: 'Mark Taken'
    },
    {
      id: 2,
      title: 'Drink 400ml Water Now',
      why: 'You are currently at 2.4L / 3.0L target. Hydration maintains microvascular flow and reduces evening fatigue.',
      category: 'Hydration',
      actionText: 'Log Water'
    },
    {
      id: 3,
      title: 'Take a 12-Minute Light Walk',
      why: 'Current local weather is 24°C with low humidity. A short post-lunch walk stabilizes postprandial glucose spikes.',
      category: 'Activity',
      actionText: 'Start Timer'
    },
    {
      id: 4,
      title: 'Book Cardiology Follow-up',
      why: 'Routine 90-day ECG checkup with Dr. Matteo Romano is due next week to maintain your optimal cardiac clearance.',
      category: 'Doctor',
      actionText: 'Book Now'
    }
  ];

  const speakText = (text) => {
    if (!('speechSynthesis' in window)) return;
    window.speechSynthesis.cancel();
    if (isPlaying) {
      setIsPlaying(false);
      return;
    }

    const utterance = new SpeechSynthesisUtterance(text);
    utterance.rate = 0.95;
    utterance.pitch = 1.0;
    utterance.onend = () => setIsPlaying(false);
    utterance.onerror = () => setIsPlaying(false);

    setIsPlaying(true);
    window.speechSynthesis.speak(utterance);
  };

  const currentRec = recommendations[activeTab];

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8 overflow-hidden">
      {/* Background ambient lighting */}
      <div className="absolute -top-12 -left-12 w-60 h-60 bg-emerald-400/20 rounded-full blur-3xl pointer-events-none" />

      <div className="flex flex-col md:flex-row items-start md:items-center justify-between gap-4 mb-6 relative z-10">
        
        {/* Header Title */}
        <div className="flex items-center gap-3">
          <div className="relative">
            <div className="w-10 h-10 rounded-2xl bg-gradient-to-tr from-emerald-600 to-mint flex items-center justify-center text-white shadow-md">
              <Sparkles className="w-5 h-5" />
            </div>
            <span className="absolute -top-1 -right-1 w-3 h-3 bg-emerald-400 rounded-full animate-ping" />
          </div>
          <div>
            <h3 className="text-xl font-extrabold text-slate-900">ADIHAT AI Recommendations</h3>
            <p className="text-xs text-slate-600">Personalized clinical insights with explicit reasoning (*WHY*).</p>
          </div>
        </div>

        {/* Audio Speech Playback Button */}
        <motion.button
          whileHover={{ scale: 1.05 }}
          whileTap={{ scale: 0.95 }}
          onClick={() => speakText(`${currentRec.title}. ${currentRec.why}`)}
          className={`flex items-center gap-2 px-4 py-2 rounded-2xl text-xs font-bold transition-all shadow-sm ${
            isPlaying
              ? 'bg-rose-500 text-white animate-pulse'
              : 'bg-emerald-100/90 text-emerald-800 hover:bg-emerald-600 hover:text-white'
          }`}
        >
          {isPlaying ? <VolumeX className="w-4 h-4" /> : <Volume2 className="w-4 h-4 text-emerald-600" />}
          <span>{isPlaying ? 'Stop Voice AI' : 'Voice Playback'}</span>
        </motion.button>

      </div>

      {/* Tabs list */}
      <div className="flex items-center gap-2 overflow-x-auto pb-2 mb-4 scrollbar-none relative z-10">
        {recommendations.map((rec, idx) => (
          <button
            key={rec.id}
            onClick={() => setActiveTab(idx)}
            className={`px-3.5 py-1.5 rounded-xl text-xs font-bold transition-all whitespace-nowrap ${
              activeTab === idx
                ? 'bg-slate-900 text-white shadow-md'
                : 'bg-white/70 text-slate-600 hover:bg-white'
            }`}
          >
            {rec.title}
          </button>
        ))}
      </div>

      {/* Selected Recommendation Detail Card */}
      <div className="p-5 rounded-2xl bg-white/90 border border-emerald-200/70 shadow-sm relative z-10 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-4">
        <div className="flex items-start gap-3.5">
          <div className="w-9 h-9 rounded-xl bg-amber-100 text-amber-700 flex items-center justify-center flex-shrink-0 mt-0.5">
            <Lightbulb className="w-5 h-5" />
          </div>
          <div>
            <span className="text-[10px] font-extrabold text-emerald-800 uppercase tracking-widest bg-emerald-100 px-2 py-0.5 rounded-md">
              {currentRec.category} • AI Action
            </span>
            <h4 className="text-base sm:text-lg font-extrabold text-slate-900 mt-1">
              {currentRec.title}
            </h4>
            <p className="text-xs sm:text-sm text-slate-700 font-medium leading-relaxed mt-1">
              <strong>WHY:</strong> {currentRec.why}
            </p>
          </div>
        </div>

        <motion.button
          whileHover={{ scale: 1.05 }}
          whileTap={{ scale: 0.95 }}
          className="flex items-center gap-1.5 px-4 py-2.5 rounded-2xl bg-emerald-600 hover:bg-emerald-700 text-white text-xs font-bold shadow-md shadow-emerald-500/20 whitespace-nowrap self-end sm:self-center"
        >
          <span>{currentRec.actionText}</span>
          <ArrowRight className="w-3.5 h-3.5" />
        </motion.button>
      </div>

    </div>
  );
};

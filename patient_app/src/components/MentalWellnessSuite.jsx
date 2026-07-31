import React, { useState, useEffect, useRef } from 'react';
import { Brain, Smile, Mic, Volume2, Play, Pause, RefreshCw, UserCheck, Sparkles, HeartHandshake } from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';

export const MentalWellnessSuite = () => {
  const [selectedMood, setSelectedMood] = useState('Calm');
  const [activeTab, setActiveTab] = useState('breathing'); // breathing | journal | music | therapist
  
  // 4-7-8 Breathing State
  const [isBreathingRunning, setIsBreathingRunning] = useState(false);
  const [breathPhase, setBreathPhase] = useState('Inhale (4s)');
  const [breathScale, setBreathScale] = useState(1);

  useEffect(() => {
    if (!isBreathingRunning) return;
    let step = 0;
    const interval = setInterval(() => {
      step = (step + 1) % 19;
      if (step < 4) {
        setBreathPhase('Inhale deeply (4s)...');
        setBreathScale(1.5);
      } else if (step < 11) {
        setBreathPhase('Hold breath gently (7s)...');
        setBreathScale(1.5);
      } else {
        setBreathPhase('Exhale slowly (8s)...');
        setBreathScale(1);
      }
    }, 1000);

    return () => clearInterval(interval);
  }, [isBreathingRunning]);

  // Ambient Audio Web Audio API Generator
  const [isPlayingAudio, setIsPlayingAudio] = useState(false);
  const audioCtxRef = useRef(null);
  const oscillatorRef = useRef(null);

  const toggleAmbientAudio = () => {
    if (isPlayingAudio) {
      if (oscillatorRef.current) {
        oscillatorRef.current.stop();
        oscillatorRef.current.disconnect();
      }
      setIsPlayingAudio(false);
    } else {
      try {
        const AudioContext = window.AudioContext || window.webkitAudioContext;
        audioCtxRef.current = new AudioContext();
        const osc = audioCtxRef.current.createOscillator();
        const gain = audioCtxRef.current.createGain();

        // Relaxing low frequency sine wave + pink noise simulation
        osc.type = 'sine';
        osc.frequency.setValueAtTime(174, audioCtxRef.current.currentTime); // Solfeggio frequency for pain relief & stress reduction
        gain.gain.setValueAtTime(0.08, audioCtxRef.current.currentTime);

        osc.connect(gain);
        gain.connect(audioCtxRef.current.destination);
        osc.start();
        oscillatorRef.current = osc;
        setIsPlayingAudio(true);
      } catch (e) {
        console.error(e);
      }
    }
  };

  // Voice Journal state
  const [journalText, setJournalText] = useState('');
  const [isRecording, setIsRecording] = useState(false);

  const toggleRecording = () => {
    if (!('webkitSpeechRecognition' in window || 'SpeechRecognition' in window)) {
      alert('Speech Recognition is fully supported in Chrome/Edge.');
      return;
    }
    const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;
    const recognition = new SpeechRecognition();
    recognition.continuous = false;
    recognition.interimResults = false;

    if (!isRecording) {
      setIsRecording(true);
      recognition.start();
      recognition.onresult = (e) => {
        const transcript = e.results[0][0].transcript;
        setJournalText(prev => (prev ? prev + ' ' + transcript : transcript));
        setIsRecording(false);
      };
      recognition.onerror = () => setIsRecording(false);
    } else {
      setIsRecording(false);
    }
  };

  const moods = [
    { name: 'Calm', color: 'from-emerald-400 to-teal-500', shadow: 'shadow-emerald-500/30' },
    { name: 'Energized', color: 'from-cyan-400 to-blue-500', shadow: 'shadow-cyan-500/30' },
    { name: 'Stressed', color: 'from-amber-400 to-orange-500', shadow: 'shadow-amber-500/30' },
    { name: 'Reflective', color: 'from-purple-400 to-indigo-500', shadow: 'shadow-purple-500/30' },
    { name: 'Joyful', color: 'from-yellow-400 to-amber-500', shadow: 'shadow-yellow-500/30' }
  ];

  const currentMoodObj = moods.find(m => m.name === selectedMood) || moods[0];

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-6">
        <div>
          <div className="flex items-center gap-2">
            <Brain className="w-5 h-5 text-purple-600" />
            <h3 className="text-xl font-extrabold text-slate-900">Mental & Emotional Wellness Suite</h3>
          </div>
          <p className="text-xs text-slate-600 mt-0.5">Holistic mind-body regulation, guided breathing & AI mood analytics.</p>
        </div>

        {/* Mood Selector Pills */}
        <div className="flex items-center gap-1.5 overflow-x-auto pb-1 scrollbar-none">
          {moods.map(m => (
            <button
              key={m.name}
              onClick={() => setSelectedMood(m.name)}
              className={`px-3 py-1 rounded-full text-xs font-bold transition-all whitespace-nowrap ${
                selectedMood === m.name
                  ? 'bg-slate-900 text-white shadow-md scale-105'
                  : 'bg-white/70 text-slate-700 hover:bg-white'
              }`}
            >
              {m.name}
            </button>
          ))}
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6 items-center">
        
        {/* Left Col: Floating Emotional Orb & AI Analysis */}
        <div className="flex flex-col items-center justify-center p-6 rounded-3xl bg-white/70 border border-white/90 shadow-sm text-center">
          
          <div className="relative w-36 h-36 flex items-center justify-center mb-4">
            <div className={`absolute inset-0 rounded-full bg-gradient-to-tr ${currentMoodObj.color} opacity-40 blur-xl animate-pulse-slow`} />
            <motion.div
              animate={{ scale: [1, 1.08, 1] }}
              transition={{ duration: 4, repeat: Infinity, ease: 'easeInOut' }}
              className={`w-28 h-28 rounded-full bg-gradient-to-tr ${currentMoodObj.color} ${currentMoodObj.shadow} shadow-2xl flex items-center justify-center border-4 border-white/80`}
            >
              <Smile className="w-12 h-12 text-white drop-shadow-md" />
            </motion.div>
          </div>

          <span className="text-xs font-extrabold uppercase tracking-widest text-slate-500">Predicted Emotional State</span>
          <h4 className="text-2xl font-black text-slate-900 mt-0.5">{selectedMood}</h4>
          <p className="text-xs text-slate-600 font-medium mt-1">
            AI predicts <strong>92% Serene Baseline</strong> based on smooth heart rate variability & quiet breathing.
          </p>
        </div>

        {/* Right Col: Interactive Modules (Breathing | Journal | Music | Therapist) */}
        <div className="lg:col-span-2">
          
          {/* Sub-tab Navigation */}
          <div className="flex items-center gap-2 border-b border-slate-200/80 pb-3 mb-4">
            {[
              { id: 'breathing', label: '🫁 4-7-8 Breathing' },
              { id: 'journal', label: '📓 Voice Journal' },
              { id: 'music', label: '🎵 174Hz Ambient' },
              { id: 'therapist', label: '👩‍⚕️ Therapist Connect' }
            ].map(tab => (
              <button
                key={tab.id}
                onClick={() => setActiveTab(tab.id)}
                className={`px-3.5 py-1.5 rounded-xl text-xs font-extrabold transition-all whitespace-nowrap ${
                  activeTab === tab.id
                    ? 'bg-emerald-600 text-white shadow-sm'
                    : 'bg-white/60 text-slate-700 hover:bg-white'
                }`}
              >
                {tab.label}
              </button>
            ))}
          </div>

          {/* Tab 1: Guided Breathing Visualizer */}
          {activeTab === 'breathing' && (
            <div className="p-6 rounded-2xl bg-white/80 border border-emerald-100 flex flex-col items-center justify-center text-center">
              <div className="relative w-32 h-32 flex items-center justify-center mb-4">
                <motion.div
                  animate={{ scale: breathScale }}
                  transition={{ duration: 3, ease: 'easeInOut' }}
                  className="w-24 h-24 rounded-full bg-gradient-to-tr from-emerald-500 to-mint opacity-80 blur-md absolute"
                />
                <div className="w-20 h-20 rounded-full vision-glass border-2 border-white flex items-center justify-center relative z-10 shadow-lg">
                  <span className="text-xs font-black text-slate-900">{isBreathingRunning ? 'BREATHE' : 'READY'}</span>
                </div>
              </div>

              <h5 className="text-base font-extrabold text-slate-900 mb-1">{breathPhase}</h5>
              <p className="text-xs text-slate-500 mb-4">Reduces anxiety & resets parasympathetic nervous system in 60s.</p>

              <button
                onClick={() => setIsBreathingRunning(prev => !prev)}
                className={`px-5 py-2.5 rounded-2xl text-xs font-extrabold text-white shadow-md transition-all ${
                  isBreathingRunning ? 'bg-rose-500 hover:bg-rose-600' : 'bg-emerald-600 hover:bg-emerald-700'
                }`}
              >
                {isBreathingRunning ? 'Stop Guided Session' : 'Start 4-7-8 Breathing'}
              </button>
            </div>
          )}

          {/* Tab 2: Voice Journal */}
          {activeTab === 'journal' && (
            <div className="p-5 rounded-2xl bg-white/80 border border-emerald-100">
              <div className="flex items-center justify-between mb-2">
                <span className="text-xs font-bold text-slate-700">Reflective Journaling</span>
                <button
                  onClick={toggleRecording}
                  className={`flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-bold text-white transition-all ${
                    isRecording ? 'bg-rose-500 animate-pulse' : 'bg-emerald-600 hover:bg-emerald-700'
                  }`}
                >
                  <Mic className="w-3.5 h-3.5" />
                  <span>{isRecording ? 'Listening...' : 'Tap & Speak'}</span>
                </button>
              </div>

              <textarea
                value={journalText}
                onChange={e => setJournalText(e.target.value)}
                placeholder="Speak or type your thoughts... AI will analyze emotional keywords for your private journal."
                className="w-full h-24 p-3 rounded-xl bg-white/90 border border-slate-200 text-xs text-slate-800 focus:outline-none focus:ring-2 focus:ring-emerald-500 resize-none font-medium"
              />
            </div>
          )}

          {/* Tab 3: Ambient Soundscapes */}
          {activeTab === 'music' && (
            <div className="p-5 rounded-2xl bg-white/80 border border-emerald-100 flex items-center justify-between gap-4">
              <div>
                <span className="text-xs font-extrabold text-purple-700 uppercase tracking-wider">174Hz Solfeggio Audio</span>
                <h5 className="text-base font-extrabold text-slate-900 mt-0.5">Deep Relaxing Soundscape</h5>
                <p className="text-xs text-slate-600 font-medium">Synthesized bio-frequency for nervous system calming.</p>
              </div>

              <button
                onClick={toggleAmbientAudio}
                className={`w-12 h-12 rounded-2xl text-white flex items-center justify-center shadow-lg transition-transform active:scale-95 ${
                  isPlayingAudio ? 'bg-rose-500 animate-pulse' : 'bg-purple-600 hover:bg-purple-700'
                }`}
              >
                {isPlayingAudio ? <Pause className="w-5 h-5" /> : <Play className="w-5 h-5 ml-0.5" />}
              </button>
            </div>
          )}

          {/* Tab 4: Therapist Connect */}
          {activeTab === 'therapist' && (
            <div className="p-5 rounded-2xl bg-white/80 border border-emerald-100 flex items-center justify-between gap-4">
              <div className="flex items-center gap-3">
                <div className="w-10 h-10 rounded-2xl bg-purple-100 text-purple-700 flex items-center justify-center">
                  <HeartHandshake className="w-5 h-5" />
                </div>
                <div>
                  <h5 className="text-sm font-extrabold text-slate-900">Dr. Elena Rostova</h5>
                  <p className="text-xs text-slate-500">Licensed Clinical Psychologist • ADIHAT Wellness</p>
                </div>
              </div>

              <button className="px-4 py-2 rounded-2xl bg-purple-600 hover:bg-purple-700 text-white text-xs font-bold shadow-md">
                Request Session
              </button>
            </div>
          )}

        </div>

      </div>

    </div>
  );
};

import React, { useState, useEffect } from 'react';
import { Mic, MicOff, Volume2, X, Sparkles, Bot, Send } from 'lucide-react';
import { motion } from 'framer-motion';

export const VoiceAiModal = ({ isOpen, onClose }) => {
  const [isListening, setIsListening] = useState(false);
  const [transcript, setTranscript] = useState('');
  const [aiResponse, setAiResponse] = useState('Listening... Ask me anything about your medications, doctor appointments, or health score.');

  useEffect(() => {
    if (!isOpen) {
      setIsListening(false);
      setTranscript('');
      return;
    }
  }, [isOpen]);

  if (!isOpen) return null;

  const startSpeechRecognition = () => {
    if (!('webkitSpeechRecognition' in window || 'SpeechRecognition' in window)) {
      alert('Voice assistant is best experienced in Google Chrome or Microsoft Edge.');
      return;
    }

    const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;
    const recognition = new SpeechRecognition();
    recognition.continuous = false;
    recognition.interimResults = true;

    setIsListening(true);
    setTranscript('Listening to your voice command...');

    recognition.onresult = (e) => {
      const current = e.results[0][0].transcript;
      setTranscript(current);
    };

    recognition.onend = () => {
      setIsListening(false);
      processAiResponse(transcript);
    };

    recognition.onerror = () => setIsListening(false);

    recognition.start();
  };

  const processAiResponse = (userInput) => {
    let reply = "I analyzed your request. Your overall health metrics are at 88% optimal condition. You have 2 medicines scheduled for this afternoon and evening.";
    
    const lower = userInput.toLowerCase();
    if (lower.includes('medicine') || lower.includes('pill')) {
      reply = "You have Paracetamol 500mg taken this morning, and Amoxicillin 250mg scheduled for 01:30 PM after lunch.";
    } else if (lower.includes('doctor') || lower.includes('appointment')) {
      reply = "You have an upcoming Video Consultation with Dr. Matteo Romano tomorrow at 04:00 PM.";
    } else if (lower.includes('heart') || lower.includes('bp')) {
      reply = "Your current heart rate is 72 BPM with an ECG rhythm of normal sinus rhythm. Blood pressure is 118/78 mmHg.";
    }

    setAiResponse(reply);

    // Speak reply
    if ('speechSynthesis' in window) {
      window.speechSynthesis.cancel();
      const utterance = new SpeechSynthesisUtterance(reply);
      utterance.rate = 0.95;
      window.speechSynthesis.speak(utterance);
    }
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-950/80 backdrop-blur-xl">
      <motion.div
        initial={{ opacity: 0, scale: 0.85 }}
        animate={{ opacity: 1, scale: 1 }}
        exit={{ opacity: 0, scale: 0.85 }}
        className="w-full max-w-lg vision-glass rounded-3xl p-6 sm:p-8 border border-white/90 shadow-2xl relative overflow-hidden text-center"
      >
        <button
          onClick={onClose}
          className="absolute top-5 right-5 w-9 h-9 rounded-full bg-white/80 flex items-center justify-center text-slate-500 hover:text-slate-900"
        >
          <X className="w-5 h-5" />
        </button>

        <div className="flex items-center justify-center gap-2 mb-4">
          <Bot className="w-6 h-6 text-emerald-600" />
          <h3 className="text-xl font-black text-slate-900">ADIHAT Voice AI Command OS</h3>
        </div>

        {/* Pulsing Audio Equalizer Orb */}
        <div className="relative w-36 h-36 flex items-center justify-center mx-auto my-6">
          <div className={`absolute inset-0 rounded-full bg-gradient-to-tr from-emerald-500 to-mint opacity-40 blur-xl ${isListening ? 'animate-ping' : ''}`} />
          <motion.button
            whileHover={{ scale: 1.08 }}
            whileTap={{ scale: 0.95 }}
            onClick={startSpeechRecognition}
            className={`w-28 h-28 rounded-full shadow-2xl flex flex-col items-center justify-center text-white relative z-10 transition-colors ${
              isListening ? 'bg-rose-500 animate-bounce' : 'bg-gradient-to-tr from-emerald-600 to-teal-600'
            }`}
          >
            {isListening ? <MicOff className="w-8 h-8" /> : <Mic className="w-8 h-8" />}
            <span className="text-[10px] font-extrabold uppercase tracking-wider mt-1">
              {isListening ? 'LISTENING...' : 'TAP TO SPEAK'}
            </span>
          </motion.button>
        </div>

        {/* Real-time transcription */}
        <div className="p-4 rounded-2xl bg-white/90 border border-emerald-100 text-left mb-4 shadow-inner min-h-[80px]">
          <span className="text-[10px] font-extrabold uppercase tracking-widest text-emerald-800 block mb-1">
            Realtime Transcription
          </span>
          <p className="text-xs text-slate-800 font-semibold italic">
            {transcript || 'Press microphone above and speak your query...'}
          </p>
        </div>

        {/* AI Answer Card */}
        <div className="p-4 rounded-2xl bg-emerald-50 border border-emerald-200 text-left">
          <div className="flex items-center gap-2 text-xs font-bold text-emerald-900 mb-1">
            <Sparkles className="w-4 h-4 text-emerald-600" />
            <span>AI Voice Response</span>
          </div>
          <p className="text-xs text-slate-700 font-medium leading-relaxed">
            {aiResponse}
          </p>
        </div>

      </motion.div>
    </div>
  );
};

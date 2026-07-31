import React, { useState } from 'react';
import { useAiHealth } from '../context/AiHealthContext';
import { Mic, MicOff, Volume2, Globe, Sparkles, UserCheck, Building2, TestTube2, Pill, ShieldAlert } from 'lucide-react';
import { motion } from 'framer-motion';

export const MultiLingualVoiceAi = ({ onExecuteCommand }) => {
  const { selectedLanguage, setSelectedLanguage, languages } = useAiHealth();
  const [isListening, setIsListening] = useState(false);
  const [transcript, setTranscript] = useState('');
  const [aiOutput, setAiOutput] = useState('Voice AI OS is active. Select language above or tap microphone to speak commands.');

  const commands = [
    { label: 'Book Doctor Consultation', icon: UserCheck, cmd: 'Book doctor' },
    { label: 'Find Nearby ER Hospitals', icon: Building2, cmd: 'Find hospitals' },
    { label: 'Explain Blood Test Report', icon: TestTube2, cmd: 'Explain blood test' },
    { label: 'Order Medication Refill', icon: Pill, cmd: 'Remind medicine' },
    { label: 'Trigger Emergency SOS', icon: ShieldAlert, cmd: 'Call emergency' }
  ];

  const handleCommandClick = (cmdText) => {
    setTranscript(`Command: "${cmdText}"`);
    let reply = `Executing command: ${cmdText}. Transmitting to ADIHAT Ecosystem Gateway in ${selectedLanguage}.`;
    
    if (cmdText === 'Book doctor') reply = `Opening Doctor Portal directory to schedule with Dr. Matteo Romano or Dr. Anshika Gupta.`;
    else if (cmdText === 'Find hospitals') reply = `Locating ADIHAT Central Trauma Center (1.8 km away, 4 mins dispatch).`;
    else if (cmdText === 'Explain blood test') reply = `Your Lipid Panel shows total cholesterol 172 mg/dL with optimal LDL 94 mg/dL.`;
    else if (cmdText === 'Remind medicine') reply = `Medication schedule synced. Next dose is Amoxicillin 250mg at 01:30 PM.`;
    else if (cmdText === 'Call emergency') reply = `ACTIVATING SOS SIREN COMMAND! Dispatching GPS lock to emergency contacts.`;

    setAiOutput(reply);

    // Speak aloud using SpeechSynthesis
    if ('speechSynthesis' in window) {
      window.speechSynthesis.cancel();
      const utterance = new SpeechSynthesisUtterance(reply);
      utterance.rate = 0.95;
      window.speechSynthesis.speak(utterance);
    }

    if (onExecuteCommand) onExecuteCommand(cmdText);
  };

  const startVoiceInput = () => {
    if (!('webkitSpeechRecognition' in window || 'SpeechRecognition' in window)) {
      alert('Speech Recognition is fully supported in Chrome/Edge.');
      return;
    }
    const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;
    const recognition = new SpeechRecognition();
    recognition.continuous = false;
    recognition.interimResults = true;

    setIsListening(true);
    setTranscript('Listening to your spoken health command...');

    recognition.onresult = (e) => {
      const res = e.results[0][0].transcript;
      setTranscript(res);
    };

    recognition.onend = () => {
      setIsListening(false);
      handleCommandClick(transcript);
    };

    recognition.onerror = () => setIsListening(false);

    recognition.start();
  };

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      {/* Header & Language Selector */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-6">
        <div>
          <div className="flex items-center gap-2">
            <Globe className="w-5 h-5 text-emerald-600" />
            <h3 className="text-xl font-extrabold text-slate-900">Multi-Lingual Voice AI Engine</h3>
          </div>
          <p className="text-xs text-slate-600 mt-0.5">Conversational healthcare speech intelligence supporting 11 languages.</p>
        </div>

        {/* 11 Languages Selector Pill Dropdown */}
        <div className="flex items-center gap-2">
          <Globe className="w-4 h-4 text-slate-500" />
          <select
            value={selectedLanguage}
            onChange={e => setSelectedLanguage(e.target.value)}
            className="px-3.5 py-1.5 rounded-2xl bg-white/90 border border-slate-300 text-xs font-bold text-slate-900 focus:outline-none focus:ring-2 focus:ring-emerald-500"
          >
            {languages.map(lang => (
              <option key={lang.code} value={lang.name}>
                {lang.name} ({lang.native})
              </option>
            ))}
          </select>
        </div>
      </div>

      {/* Voice Controls Hero */}
      <div className="p-5 rounded-2xl bg-slate-900 text-white shadow-xl flex flex-col md:flex-row items-center justify-between gap-6 border border-slate-800 mb-6">
        
        <div className="flex items-center gap-4">
          <motion.button
            whileHover={{ scale: 1.08 }}
            whileTap={{ scale: 0.95 }}
            onClick={startVoiceInput}
            className={`w-16 h-16 rounded-2xl flex items-center justify-center text-white shadow-xl transition-all ${
              isListening ? 'bg-rose-500 animate-bounce' : 'bg-gradient-to-tr from-emerald-500 to-teal-500'
            }`}
          >
            {isListening ? <MicOff className="w-7 h-7" /> : <Mic className="w-7 h-7" />}
          </motion.button>

          <div>
            <span className="text-[10px] font-black text-emerald-400 uppercase tracking-widest block">
              SPEECH-TO-TEXT • {selectedLanguage.toUpperCase()} MODE
            </span>
            <h4 className="text-lg font-black text-white mt-0.5">
              {isListening ? 'Listening to your voice...' : 'Tap Mic to Speak Commands'}
            </h4>
            <p className="text-xs text-slate-300 font-medium italic mt-0.5">
              "{transcript || 'Say "Book Doctor", "Show Reports", or "Remind Medicine"'}"
            </p>
          </div>
        </div>

        <div className="w-full md:w-1/2 p-3.5 rounded-xl bg-white/10 backdrop-blur-md border border-white/15">
          <span className="text-[10px] font-extrabold uppercase text-emerald-300 block mb-1">
            AI Voice Output ({selectedLanguage})
          </span>
          <p className="text-xs text-slate-200 font-medium leading-relaxed">
            {aiOutput}
          </p>
        </div>

      </div>

      {/* Quick Voice Command Buttons */}
      <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-2.5">
        {commands.map((c, idx) => {
          const IconComp = c.icon;
          return (
            <motion.button
              key={idx}
              whileHover={{ y: -2, scale: 1.02 }}
              whileTap={{ scale: 0.96 }}
              onClick={() => handleCommandClick(c.cmd)}
              className="p-3 rounded-2xl bg-white/80 hover:bg-white border border-white/90 shadow-xs flex flex-col items-center text-center gap-1.5 group cursor-pointer transition-colors"
            >
              <div className="w-8 h-8 rounded-xl bg-emerald-100 text-emerald-800 flex items-center justify-center group-hover:bg-emerald-600 group-hover:text-white transition-colors">
                <IconComp className="w-4 h-4" />
              </div>
              <span className="text-xs font-extrabold text-slate-900 group-hover:text-emerald-700">{c.label}</span>
            </motion.button>
          );
        })}
      </div>

    </div>
  );
};

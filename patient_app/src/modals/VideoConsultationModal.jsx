import React, { useState } from 'react';
import { Video, Mic, MicOff, VideoOff, PhoneOff, MessageSquare, X, Send } from 'lucide-react';
import { motion } from 'framer-motion';

export const VideoConsultationModal = ({ isOpen, appointment, onClose }) => {
  const [isMuted, setIsMuted] = useState(false);
  const [isVideoOff, setIsVideoOff] = useState(false);
  const [chatMessages, setChatMessages] = useState([
    { sender: 'Dr. Matteo Romano', text: 'Hello Pradhum, I have your latest ECG results open. How are you feeling today?' },
    { sender: 'You', text: 'Hi Doctor, I feel great! My sleep has improved significantly.' }
  ]);
  const [inputMsg, setInputMsg] = useState('');

  if (!isOpen || !appointment) return null;

  const handleSend = () => {
    if (!inputMsg.trim()) return;
    setChatMessages(prev => [...prev, { sender: 'You', text: inputMsg }]);
    setInputMsg('');
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-950/80 backdrop-blur-xl">
      <motion.div
        initial={{ opacity: 0, scale: 0.9 }}
        animate={{ opacity: 1, scale: 1 }}
        exit={{ opacity: 0, scale: 0.9 }}
        className="w-full max-w-4xl h-[85vh] vision-glass rounded-3xl p-6 border border-white/90 shadow-2xl flex flex-col md:flex-row gap-4 overflow-hidden relative"
      >
        {/* Close X */}
        <button
          onClick={onClose}
          className="absolute top-4 right-4 z-20 w-9 h-9 rounded-full bg-white/80 flex items-center justify-center text-slate-700 hover:text-slate-900"
        >
          <X className="w-5 h-5" />
        </button>

        {/* Left Col: Main Video Feed Visual */}
        <div className="flex-1 rounded-2xl bg-slate-900 relative overflow-hidden flex items-center justify-center border border-slate-800 shadow-inner">
          
          {/* Doctor Simulated Feed */}
          {!isVideoOff ? (
            <img
              src={appointment.avatar}
              alt={appointment.doctor}
              className="w-full h-full object-cover"
            />
          ) : (
            <div className="text-center text-slate-400 font-semibold text-xs">
              Camera Paused
            </div>
          )}

          {/* Self Preview PIP */}
          <div className="absolute top-4 left-4 w-28 h-36 rounded-xl bg-slate-800 border-2 border-emerald-400 overflow-hidden shadow-lg">
            <img
              src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&auto=format&fit=crop&q=80"
              alt="Self"
              className="w-full h-full object-cover"
            />
            <span className="absolute bottom-1 left-1 text-[9px] font-extrabold text-white bg-slate-900/80 px-1.5 py-0.5 rounded">You</span>
          </div>

          {/* Doctor Info Badge */}
          <div className="absolute bottom-16 left-4 z-10 px-4 py-2 rounded-2xl bg-slate-900/80 backdrop-blur-md border border-white/20 text-white">
            <h4 className="text-sm font-extrabold">{appointment.doctor}</h4>
            <p className="text-[11px] text-emerald-300 font-semibold">{appointment.specialty} • ADIHAT Telehealth HD</p>
          </div>

          {/* Bottom Call Controls */}
          <div className="absolute bottom-4 inset-x-0 z-10 flex items-center justify-center gap-3">
            <button
              onClick={() => setIsMuted(prev => !prev)}
              className={`w-11 h-11 rounded-2xl flex items-center justify-center text-white shadow-lg transition-transform active:scale-95 ${
                isMuted ? 'bg-rose-500' : 'bg-slate-800/80 hover:bg-slate-800'
              }`}
            >
              {isMuted ? <MicOff className="w-5 h-5" /> : <Mic className="w-5 h-5" />}
            </button>

            <button
              onClick={() => setIsVideoOff(prev => !prev)}
              className={`w-11 h-11 rounded-2xl flex items-center justify-center text-white shadow-lg transition-transform active:scale-95 ${
                isVideoOff ? 'bg-rose-500' : 'bg-slate-800/80 hover:bg-slate-800'
              }`}
            >
              {isVideoOff ? <VideoOff className="w-5 h-5" /> : <Video className="w-5 h-5" />}
            </button>

            <button
              onClick={onClose}
              className="px-6 py-2.5 rounded-2xl bg-rose-600 hover:bg-rose-700 text-white font-extrabold text-xs shadow-lg shadow-rose-600/30 flex items-center gap-2"
            >
              <PhoneOff className="w-4 h-4" /> End Call
            </button>
          </div>

        </div>

        {/* Right Col: In-call Telehealth Chat */}
        <div className="w-full md:w-80 h-full vision-glass rounded-2xl p-4 flex flex-col justify-between border border-white/80">
          <div className="border-b border-slate-200/60 pb-3 mb-3">
            <h4 className="text-sm font-extrabold text-slate-900 flex items-center gap-2">
              <MessageSquare className="w-4 h-4 text-emerald-600" /> Clinical Notes & Chat
            </h4>
          </div>

          <div className="flex-1 overflow-y-auto space-y-2.5 pr-1">
            {chatMessages.map((m, idx) => (
              <div
                key={idx}
                className={`p-3 rounded-xl text-xs ${
                  m.sender === 'You'
                    ? 'bg-emerald-600 text-white ml-6'
                    : 'bg-white text-slate-800 border border-slate-200 mr-6'
                }`}
              >
                <span className="text-[10px] font-bold block opacity-75">{m.sender}</span>
                <p className="mt-0.5 font-medium">{m.text}</p>
              </div>
            ))}
          </div>

          {/* Chat Input */}
          <div className="flex items-center gap-2 mt-3 pt-3 border-t border-slate-200/60">
            <input
              type="text"
              value={inputMsg}
              onChange={e => setInputMsg(e.target.value)}
              placeholder="Type message to doctor..."
              onKeyDown={e => e.key === 'Enter' && handleSend()}
              className="flex-1 px-3 py-2 rounded-xl bg-white border border-slate-200 text-xs text-slate-900 focus:outline-none focus:ring-2 focus:ring-emerald-500"
            />
            <button
              onClick={handleSend}
              className="w-9 h-9 rounded-xl bg-emerald-600 text-white flex items-center justify-center shadow-sm hover:bg-emerald-700"
            >
              <Send className="w-4 h-4" />
            </button>
          </div>

        </div>

      </motion.div>
    </div>
  );
};

import React from 'react';
import { Home, Bot, Heart, FileText, User } from 'lucide-react';
import { motion } from 'framer-motion';

export const BottomNavigation = ({ activeTab, setActiveTab }) => {
  const tabs = [
    { id: 'home', label: 'Home', icon: Home },
    { id: 'ai', label: 'AI Assistant', icon: Bot },
    { id: 'vitals', label: 'Health', icon: Heart },
    { id: 'records', label: 'Records', icon: FileText },
    { id: 'profile', label: 'Profile', icon: User }
  ];

  return (
    <div className="fixed bottom-4 left-0 right-0 z-40 flex justify-center px-4 pointer-events-none">
      <div className="vision-glass rounded-full px-4 py-2.5 flex items-center gap-2 border border-white/90 shadow-2xl pointer-events-auto backdrop-blur-vision-heavy">
        {tabs.map((tab) => {
          const IconComp = tab.icon;
          const isActive = activeTab === tab.id;

          return (
            <button
              key={tab.id}
              onClick={() => setActiveTab(tab.id)}
              className={`relative px-4 py-2 rounded-full flex items-center gap-2 text-xs font-extrabold transition-all ${
                isActive
                  ? 'text-white'
                  : 'text-slate-600 hover:text-emerald-700 hover:bg-white/50'
              }`}
            >
              {isActive && (
                <motion.div
                  layoutId="activeTabIndicator"
                  className="absolute inset-0 rounded-full bg-gradient-to-r from-emerald-600 to-teal-600 shadow-md shadow-emerald-500/30 -z-10"
                  transition={{ type: 'spring', stiffness: 380, damping: 30 }}
                />
              )}
              <IconComp className={`w-4 h-4 ${isActive ? 'text-white' : ''}`} />
              <span className="hidden sm:inline">{tab.label}</span>
            </button>
          );
        })}
      </div>
    </div>
  );
};

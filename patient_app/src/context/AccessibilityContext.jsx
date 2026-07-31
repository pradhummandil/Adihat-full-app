import React, { createContext, useContext, useState, useEffect } from 'react';

const AccessibilityContext = createContext();

export const AccessibilityProvider = ({ children }) => {
  const [highContrast, setHighContrast] = useState(false);
  const [reducedMotion, setReducedMotion] = useState(false);
  const [voiceGuidance, setVoiceGuidance] = useState(false);
  const [isOffline, setIsOffline] = useState(false);
  const [offlineQueue, setOfflineQueue] = useState([]);

  useEffect(() => {
    const handleOnline = () => setIsOffline(false);
    const handleOffline = () => setIsOffline(true);

    window.addEventListener('online', handleOnline);
    window.addEventListener('offline', handleOffline);

    return () => {
      window.removeEventListener('online', handleOnline);
      window.removeEventListener('offline', handleOffline);
    };
  }, []);

  const toggleHighContrast = () => setHighContrast(prev => !prev);
  const toggleReducedMotion = () => setReducedMotion(prev => !prev);
  const toggleVoiceGuidance = () => setVoiceGuidance(prev => !prev);
  const toggleSimulateOffline = () => setIsOffline(prev => !prev);

  const queueOfflineAction = (action) => {
    setOfflineQueue(prev => [...prev, { id: Date.now(), action, time: new Date().toLocaleTimeString() }]);
  };

  const syncOfflineQueue = () => {
    setOfflineQueue([]);
  };

  return (
    <AccessibilityContext.Provider value={{
      highContrast, toggleHighContrast,
      reducedMotion, toggleReducedMotion,
      voiceGuidance, toggleVoiceGuidance,
      isOffline, toggleSimulateOffline,
      offlineQueue, queueOfflineAction, syncOfflineQueue
    }}>
      {children}
    </AccessibilityContext.Provider>
  );
};

export const useAccessibility = () => useContext(AccessibilityContext);

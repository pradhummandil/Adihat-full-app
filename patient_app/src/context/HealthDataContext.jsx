import React, { createContext, useContext, useState, useEffect } from 'react';

const HealthDataContext = createContext();

export const HealthDataProvider = ({ children }) => {
  // Live Vitals State
  const [vitals, setVitals] = useState({
    heartRate: 72,
    bpSystolic: 118,
    bpDiastolic: 78,
    spO2: 99,
    bloodSugar: 98,
    stressIndex: 18,
    temperature: 98.6,
    sleepHours: 7.8,
    sleepQuality: 'Deep & Restful (+12%)',
    steps: 8420,
    stepsTarget: 10000,
    calories: 540,
    hydrationCurrent: 2.4,
    hydrationTarget: 3.0,
    lastSync: 'Just now (Apple Watch Series 9)',
    syncDevice: 'Apple Watch Ultra 2'
  });

  // Real-time subtle fluctuation simulator for vitals
  useEffect(() => {
    const interval = setInterval(() => {
      setVitals(prev => ({
        ...prev,
        heartRate: Math.max(65, Math.min(85, prev.heartRate + (Math.random() > 0.5 ? 1 : -1))),
        spO2: Math.random() > 0.9 ? (prev.spO2 === 99 ? 98 : 99) : prev.spO2,
        steps: prev.steps + (Math.random() > 0.7 ? 2 : 0)
      }));
    }, 3000);
    return () => clearInterval(interval);
  }, []);

  // Today Timeline Items
  const [timelineItems, setTimelineItems] = useState([
    {
      id: 't1',
      timeSlot: 'Morning',
      time: '08:00 AM',
      type: 'MEDICINE',
      title: 'Paracetamol 500mg',
      detail: 'After Meal — 1 Tablet (Fever & Muscle Recovery)',
      status: 'COMPLETED', // COMPLETED | MISSED | UPCOMING
      category: 'Medicine'
    },
    {
      id: 't2',
      timeSlot: 'Morning',
      time: '08:30 AM',
      type: 'MEAL',
      title: 'High-Protein Breakfast',
      detail: 'Oatmeal, Chia Seeds, Blueberries & Eggs',
      status: 'COMPLETED',
      category: 'Nutrition'
    },
    {
      id: 't3',
      timeSlot: 'Afternoon',
      time: '01:30 PM',
      type: 'MEDICINE',
      title: 'Amoxicillin 250mg',
      detail: 'After Lunch — 1 Capsule',
      status: 'UPCOMING',
      category: 'Medicine'
    },
    {
      id: 't4',
      timeSlot: 'Afternoon',
      time: '04:00 PM',
      type: 'APPOINTMENT',
      title: 'Dr. Matteo Romano Consultation',
      detail: 'Cardiology Routine Checkup & ECG Review',
      status: 'UPCOMING',
      category: 'Appointment'
    },
    {
      id: 't5',
      timeSlot: 'Evening',
      time: '06:30 PM',
      type: 'WORKOUT',
      title: 'Outdoor Short Walk',
      detail: 'Target 20 Minutes (Weather is ideal: 24°C)',
      status: 'UPCOMING',
      category: 'Activity'
    },
    {
      id: 't6',
      timeSlot: 'Evening',
      time: '08:00 PM',
      type: 'MEDICINE',
      title: 'Multivitamin & Omega-3',
      detail: 'With Dinner — 1 Softgel',
      status: 'UPCOMING',
      category: 'Medicine'
    },
    {
      id: 't7',
      timeSlot: 'Night',
      time: '10:00 PM',
      type: 'MEDITATION',
      title: 'Mindfulness & Deep Breathing',
      detail: '10 mins 4-7-8 Breathing for Sleep Prep',
      status: 'UPCOMING',
      category: 'Mental Wellness'
    }
  ]);

  const toggleItemStatus = (id) => {
    setTimelineItems(prev =>
      prev.map(item => {
        if (item.id === id) {
          const nextStatus = item.status === 'COMPLETED' ? 'UPCOMING' : 'COMPLETED';
          return { ...item, status: nextStatus };
        }
        return item;
      })
    );
  };

  // Medications List & Pharmacy Integration
  const [medications, setMedications] = useState([
    {
      id: 'm1',
      name: 'Amoxicillin 500mg',
      dose: '1 Capsule',
      frequency: 'Twice daily',
      timeOfDay: 'Morning & Night',
      remaining: 6,
      total: 30,
      prescribedBy: 'Dr. Matteo Romano',
      refillStatus: 'DUE_SOON', // OK | DUE_SOON | REFILLED
      pharmacyDelivery: 'Expected Today by 6:00 PM'
    },
    {
      id: 'm2',
      name: 'Paracetamol 500mg',
      dose: '1 Tablet',
      frequency: 'Once daily after breakfast',
      timeOfDay: 'Morning',
      remaining: 18,
      total: 20,
      prescribedBy: 'Dr. Anshika Gupta',
      refillStatus: 'OK',
      pharmacyDelivery: 'In Stock'
    },
    {
      id: 'm3',
      name: 'Vitamin D3 60,000 IU',
      dose: '1 Softgel',
      frequency: 'Weekly on Sundays',
      timeOfDay: 'Morning',
      remaining: 2,
      total: 8,
      prescribedBy: 'Dr. Matteo Romano',
      refillStatus: 'DUE_SOON',
      pharmacyDelivery: 'Refill Available'
    }
  ]);

  const requestRefill = (medId) => {
    setMedications(prev =>
      prev.map(m => m.id === medId ? { ...m, refillStatus: 'REFILLED', pharmacyDelivery: 'Refill Order Dispatched' } : m)
    );
    addNotification({
      id: Date.now(),
      title: 'Pharmacy Refill Placed',
      message: `Your prescription refill request has been transmitted to ADIHAT Partner Pharmacy.`,
      type: 'PHARMACY',
      time: 'Just now'
    });
  };

  // Lab Reports List
  const [labReports, setLabReports] = useState([
    {
      id: 'lr1',
      title: 'Comprehensive Lipid & Cardiac Panel',
      facility: 'ADIHAT Central Diagnostics Lab',
      date: '24 July 2026',
      status: 'READY',
      score: 'Optimal',
      aiSummary: 'Total cholesterol levels decreased by 14 mg/dL. HDL cholesterol is in high protective range. Overall cardiovascular risk score is LOW.',
      keyValues: [
        { name: 'Total Cholesterol', val: '172 mg/dL', status: 'Normal' },
        { name: 'HDL (Good)', val: '58 mg/dL', status: 'Optimal' },
        { name: 'LDL (Bad)', val: '94 mg/dL', status: 'Optimal' },
        { name: 'Triglycerides', val: '110 mg/dL', status: 'Normal' }
      ]
    },
    {
      id: 'lr2',
      title: 'HbA1c & Blood Glucose Profile',
      facility: 'ADIHAT Precision Diagnostics',
      date: '18 June 2026',
      status: 'READY',
      score: 'Good',
      aiSummary: 'HbA1c of 5.4% indicates normal glycemic control over the past 90 days. Excellent metabolic stability.',
      keyValues: [
        { name: 'HbA1c', val: '5.4%', status: 'Normal' },
        { name: 'Fasting Plasma Glucose', val: '92 mg/dL', status: 'Normal' }
      ]
    }
  ]);

  // Doctor Appointments List
  const [appointments, setAppointments] = useState([
    {
      id: 'ap1',
      doctor: 'Dr. Matteo Romano',
      specialty: 'Senior Cardiologist',
      hospital: 'ADIHAT Heart & Vascular Center',
      date: 'Tomorrow, 04:00 PM',
      type: 'Video Consultation',
      avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80',
      status: 'CONFIRMED',
      meetingUrl: '#video-consult'
    },
    {
      id: 'ap2',
      doctor: 'Dr. Anshika Gupta',
      specialty: 'General Physician & Wellness',
      hospital: 'ADIHAT Smart Clinic - City Center',
      date: '12 August 2026, 11:30 AM',
      type: 'In-Person Visit',
      avatar: 'https://images.unsplash.com/photo-1594824813566-88855ce78c9c?w=150&auto=format&fit=crop&q=80',
      status: 'CONFIRMED',
      directionsUrl: '#directions'
    }
  ]);

  // Notifications Stack
  const [notifications, setNotifications] = useState([
    {
      id: 1,
      title: 'Medicine Reminder',
      message: 'Take Amoxicillin 250mg with 250ml water after lunch.',
      type: 'MEDICINE',
      time: '10 mins ago',
      urgent: false
    },
    {
      id: 2,
      title: 'Lab Report Ready',
      message: 'Your Lipid Panel results from ADIHAT Central Lab are ready for review.',
      type: 'LAB',
      time: '1 hour ago',
      urgent: false
    },
    {
      id: 3,
      title: 'Hydration Target Alert',
      message: 'You are 600ml away from reaching your 3.0L daily hydration goal.',
      type: 'HYDRATION',
      time: '2 hours ago',
      urgent: false
    }
  ]);

  const addNotification = (notif) => {
    setNotifications(prev => [notif, ...prev]);
  };

  const dismissNotification = (id) => {
    setNotifications(prev => prev.filter(n => n.id !== id));
  };

  // Health Streak & Gamification State
  const [streakData, setStreakData] = useState({
    currentStreak: 14,
    longestStreak: 21,
    xp: 2850,
    nextLevelXp: 3000,
    level: 12,
    levelTitle: 'ADIHAT Health Master',
    badges: [
      { id: 'b1', name: '7-Day Sleep Master', icon: '😴', desc: 'Slept 7+ hours for 7 consecutive days' },
      { id: 'b2', name: 'Hydration Hero', icon: '💧', desc: 'Hit 3L hydration target 10 times' },
      { id: 'b3', name: 'Meditation Sage', icon: '🧘', desc: 'Completed 15 guided breathing sessions' },
      { id: 'b4', name: 'Medicine Guardian', icon: '💊', desc: '100% adherence for 14 days' }
    ]
  });

  // Emergency Mode State
  const [isEmergencyActive, setIsEmergencyActive] = useState(false);

  return (
    <HealthDataContext.Provider value={{
      vitals, setVitals,
      timelineItems, toggleItemStatus,
      medications, requestRefill,
      labReports,
      appointments,
      notifications, addNotification, dismissNotification,
      streakData,
      isEmergencyActive, setIsEmergencyActive
    }}>
      {children}
    </HealthDataContext.Provider>
  );
};

export const useHealthData = () => useContext(HealthDataContext);

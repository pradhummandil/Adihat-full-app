import React, { useEffect, useRef } from 'react';
import { useHealthData } from '../context/HealthDataContext';
import { Heart, Activity, Wind, Droplets, Thermometer, Moon, Flame, Footprints, RefreshCw, Zap } from 'lucide-react';
import { motion } from 'framer-motion';

export const LiveHealthVitals = () => {
  const { vitals } = useHealthData();
  const ecgCanvasRef = useRef(null);

  // Live ECG Heart Rate Waveform Ticker Canvas
  useEffect(() => {
    const canvas = ecgCanvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    let animId;

    let width = (canvas.width = canvas.parentElement.clientWidth);
    let height = (canvas.height = 70);

    let x = 0;
    const points = [];
    const maxPoints = width;

    const renderECG = () => {
      ctx.clearRect(0, 0, width, height);

      // Grid lines
      ctx.strokeStyle = 'rgba(16, 185, 129, 0.08)';
      ctx.lineWidth = 1;
      for (let i = 0; i < width; i += 20) {
        ctx.beginPath();
        ctx.moveTo(i, 0);
        ctx.lineTo(i, height);
        ctx.stroke();
      }

      // Generate ECG Spike rhythm
      x = (x + 2) % width;
      let y = height / 2;
      const cycle = x % 100;
      if (cycle > 40 && cycle < 45) y = height / 2 - 25; // P wave
      else if (cycle >= 45 && cycle < 48) y = height / 2 + 10; // Q wave
      else if (cycle >= 48 && cycle < 53) y = height / 2 - 32; // R peak!
      else if (cycle >= 53 && cycle < 56) y = height / 2 + 15; // S wave
      else if (cycle >= 65 && cycle < 75) y = height / 2 - 12; // T wave

      points.push({ x, y });
      if (points.length > maxPoints / 2) points.shift();

      ctx.beginPath();
      ctx.strokeStyle = '#10B981';
      ctx.lineWidth = 2.5;
      ctx.shadowColor = '#34D399';
      ctx.shadowBlur = 8;

      for (let i = 0; i < points.length - 1; i++) {
        if (Math.abs(points[i].x - points[i + 1].x) < 10) {
          ctx.moveTo(points[i].x, points[i].y);
          ctx.lineTo(points[i + 1].x, points[i + 1].y);
        }
      }
      ctx.stroke();

      animId = requestAnimationFrame(renderECG);
    };

    renderECG();

    return () => cancelAnimationFrame(animId);
  }, []);

  const vitalCards = [
    { label: 'Heart Rate', value: `${vitals.heartRate} BPM`, sub: 'Optimal Rhythm', icon: Heart, color: 'text-rose-500', bg: 'bg-rose-100', live: true },
    { label: 'Blood Pressure', value: `${vitals.bpSystolic}/${vitals.bpDiastolic}`, sub: 'mmHg (Normal)', icon: Activity, color: 'text-emerald-600', bg: 'bg-emerald-100' },
    { label: 'Blood Oxygen (SpO2)', value: `${vitals.spO2}%`, sub: 'High Saturation', icon: Wind, color: 'text-cyan-600', bg: 'bg-cyan-100' },
    { label: 'Blood Sugar', value: `${vitals.bloodSugar} mg/dL`, sub: 'Fasting Normal', icon: Droplets, color: 'text-amber-600', bg: 'bg-amber-100' },
    { label: 'Stress Index', value: `${vitals.stressIndex}%`, sub: 'Low (Relaxed)', icon: Zap, color: 'text-purple-600', bg: 'bg-purple-100' },
    { label: 'Temperature', value: `${vitals.temperature}°F`, sub: 'Normal Body Temp', icon: Thermometer, color: 'text-orange-500', bg: 'bg-orange-100' },
    { label: 'Sleep Rest', value: `${vitals.sleepHours} hrs`, sub: vitals.sleepQuality, icon: Moon, color: 'text-indigo-600', bg: 'bg-indigo-100' },
    { label: 'Active Calories', value: `${vitals.calories} kcal`, sub: 'Burned Today', icon: Flame, color: 'text-rose-600', bg: 'bg-rose-100' },
    { label: 'Daily Steps', value: vitals.steps.toLocaleString(), sub: `Target ${vitals.stepsTarget.toLocaleString()}`, icon: Footprints, color: 'text-emerald-700', bg: 'bg-emerald-100' }
  ];

  return (
    <div className="vision-glass rounded-3xl p-6 sm:p-7 relative border border-white/80 shadow-adihat-glass mb-8">
      
      {/* Header & Wearable Sync Badge */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-6">
        <div>
          <div className="flex items-center gap-2">
            <Activity className="w-5 h-5 text-emerald-600" />
            <h3 className="text-xl font-extrabold text-slate-900">Live Health Vitals & Wearables</h3>
          </div>
          <p className="text-xs text-slate-600 mt-0.5">Continuous biometric monitoring synced via Apple Watch Ultra 2.</p>
        </div>

        <div className="flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-emerald-100/90 text-emerald-800 text-xs font-bold border border-emerald-300/60 shadow-xs">
          <RefreshCw className="w-3.5 h-3.5 text-emerald-600 animate-spin" />
          <span>Synced {vitals.lastSync}</span>
        </div>
      </div>

      {/* Live ECG Waveform Ticker Hero Card */}
      <div className="p-5 rounded-2xl bg-slate-900 text-white shadow-xl relative overflow-hidden mb-6 border border-slate-800">
        <div className="flex items-center justify-between mb-2">
          <div className="flex items-center gap-2">
            <span className="w-3 h-3 rounded-full bg-rose-500 animate-ping" />
            <span className="text-xs font-bold text-slate-300 uppercase tracking-widest">REAL-TIME ECG WAVEFORM</span>
          </div>
          <span className="text-2xl font-black text-emerald-400 tracking-tight">{vitals.heartRate} <span className="text-xs font-semibold text-slate-400">BPM</span></span>
        </div>

        {/* Canvas Ticker */}
        <div className="w-full h-[70px] relative">
          <canvas ref={ecgCanvasRef} className="w-full h-full block" />
        </div>
      </div>

      {/* Grid of Vitals Cards */}
      <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-3 gap-4">
        {vitalCards.map((vc, idx) => {
          const IconComp = vc.icon;
          return (
            <motion.div
              key={idx}
              whileHover={{ y: -4, scale: 1.02 }}
              className="p-4 rounded-2xl bg-white/80 hover:bg-white border border-white/90 shadow-sm transition-all"
            >
              <div className="flex items-center justify-between mb-2">
                <div className={`w-9 h-9 rounded-xl ${vc.bg} flex items-center justify-center ${vc.color}`}>
                  <IconComp className="w-4.5 h-4.5" />
                </div>
                {vc.live && (
                  <span className="px-2 py-0.5 rounded-full bg-rose-100 text-rose-600 text-[10px] font-extrabold uppercase animate-pulse">
                    LIVE
                  </span>
                )}
              </div>

              <p className="text-xs font-bold text-slate-500">{vc.label}</p>
              <h4 className="text-lg sm:text-xl font-black text-slate-900 mt-0.5">{vc.value}</h4>
              <p className="text-[11px] font-medium text-emerald-700 mt-0.5">{vc.sub}</p>
            </motion.div>
          );
        })}
      </div>

    </div>
  );
};

import React, { useEffect, useRef, useState } from 'react';
import * as THREE from 'three';
import { useAccessibility } from '../context/AccessibilityContext';
import { Sparkles, Bot, Zap, ChevronRight, Activity } from 'lucide-react';
import { motion } from 'framer-motion';

export const AiCoreOrb3D = ({ onExpandWorkspace }) => {
  const containerRef = useRef(null);
  const { reducedMotion } = useAccessibility();

  const [aiStatusIndex, setAiStatusIndex] = useState(0);
  const statuses = [
    'Analyzing Your Health...',
    'Ready to Help',
    'Monitoring Biometric Trends',
    'Generating Clinical Insights'
  ];

  // Rotate status message every 3.5 seconds
  useEffect(() => {
    const timer = setInterval(() => {
      setAiStatusIndex(prev => (prev + 1) % statuses.length);
    }, 3500);
    return () => clearInterval(timer);
  }, []);

  // Three.js WebGL AI Core Orb Scene Setup
  useEffect(() => {
    const container = containerRef.current;
    if (!container) return;

    const scene = new THREE.Scene();
    const camera = new THREE.PerspectiveCamera(45, container.clientWidth / container.clientHeight, 0.1, 1000);
    camera.position.z = 7;

    const renderer = new THREE.WebGLRenderer({ alpha: true, antialias: true });
    renderer.setSize(container.clientWidth, container.clientHeight);
    renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
    container.appendChild(renderer.domElement);

    const orbGroup = new THREE.Group();
    scene.add(orbGroup);

    // 1. Central Glass Core Sphere
    const sphereGeo = new THREE.IcosahedronGeometry(1.6, 6);
    const orbMaterial = new THREE.MeshPhysicalMaterial({
      color: 0x10b981,
      emissive: 0x059669,
      emissiveIntensity: 0.45,
      metalness: 0.1,
      roughness: 0.15,
      transmission: 0.88,
      ior: 1.45,
      reflectivity: 0.9,
      transparent: true,
      opacity: 0.92,
      clearcoat: 1.0,
      clearcoatRoughness: 0.1
    });

    const orbMesh = new THREE.Mesh(sphereGeo, orbMaterial);
    orbGroup.add(orbMesh);

    // 2. Inner Glowing Energy Core
    const innerGeo = new THREE.SphereGeometry(0.9, 32, 32);
    const innerMat = new THREE.MeshBasicMaterial({
      color: 0x34d399,
      transparent: true,
      opacity: 0.85
    });
    const innerMesh = new THREE.Mesh(innerGeo, innerMat);
    orbGroup.add(innerMesh);

    // 3. Orbiting Emerald Wireframe Rings
    const ringGeo1 = new THREE.TorusGeometry(2.2, 0.03, 16, 100);
    const ringMat1 = new THREE.MeshBasicMaterial({ color: 0xa7f3d0, transparent: true, opacity: 0.6 });
    const ring1 = new THREE.Mesh(ringGeo1, ringMat1);
    ring1.rotation.x = Math.PI / 3;
    orbGroup.add(ring1);

    const ringGeo2 = new THREE.TorusGeometry(2.5, 0.02, 16, 100);
    const ringMat2 = new THREE.MeshBasicMaterial({ color: 0x34d399, transparent: true, opacity: 0.4 });
    const ring2 = new THREE.Mesh(ringGeo2, ringMat2);
    ring2.rotation.y = Math.PI / 4;
    orbGroup.add(ring2);

    // 4. Soft Emerald Particles Swarm
    const particleCount = 80;
    const particleGeo = new THREE.BufferGeometry();
    const positions = new Float32Array(particleCount * 3);

    for (let i = 0; i < particleCount * 3; i += 3) {
      positions[i] = (Math.random() - 0.5) * 5.5;
      positions[i + 1] = (Math.random() - 0.5) * 5.5;
      positions[i + 2] = (Math.random() - 0.5) * 5.5;
    }
    particleGeo.setAttribute('position', new THREE.BufferAttribute(positions, 3));
    const particleMat = new THREE.PointsMaterial({ color: 0x6ee7b7, size: 0.09, transparent: true, opacity: 0.8 });
    const particles = new THREE.Points(particleGeo, particleMat);
    orbGroup.add(particles);

    // Lighting
    const ambientLight = new THREE.AmbientLight(0xffffff, 1.3);
    scene.add(ambientLight);

    const pointLight = new THREE.PointLight(0x34d399, 3, 12);
    pointLight.position.set(2, 4, 4);
    scene.add(pointLight);

    // Mouse tilt & parallax
    let targetX = 0;
    let targetY = 0;
    let currentX = 0;
    let currentY = 0;

    const handleMouseMove = (e) => {
      const rect = container.getBoundingClientRect();
      const x = (e.clientX - rect.left) / rect.width - 0.5;
      const y = (e.clientY - rect.top) / rect.height - 0.5;
      targetX = x * 0.7;
      targetY = y * 0.7;
    };

    window.addEventListener('mousemove', handleMouseMove);

    const handleResize = () => {
      if (!container) return;
      camera.aspect = container.clientWidth / container.clientHeight;
      camera.updateProjectionMatrix();
      renderer.setSize(container.clientWidth, container.clientHeight);
    };

    window.addEventListener('resize', handleResize);

    // Animation Loop
    let clock = new THREE.Clock();
    let animId;

    const animate = () => {
      const elapsedTime = clock.getElapsedTime();

      if (!reducedMotion) {
        // Slow idle breathing & pulse
        const breathScale = 1 + Math.sin(elapsedTime * 2) * 0.06;
        orbMesh.scale.set(breathScale, breathScale, breathScale);
        innerMesh.scale.set(breathScale * 0.95, breathScale * 0.95, breathScale * 0.95);

        // Rotation
        orbGroup.rotation.y = elapsedTime * 0.35;
        ring1.rotation.z = elapsedTime * 0.5;
        ring2.rotation.z = -elapsedTime * 0.4;
        particles.rotation.y = -elapsedTime * 0.15;

        // Smooth mouse tilt parallax
        currentX += (targetX - currentX) * 0.06;
        currentY += (targetY - currentY) * 0.06;
        orbGroup.rotation.x = currentY;
        orbGroup.rotation.z = -currentX * 0.5;
      }

      renderer.render(scene, camera);
      animId = requestAnimationFrame(animate);
    };

    animate();

    return () => {
      window.removeEventListener('mousemove', handleMouseMove);
      window.removeEventListener('resize', handleResize);
      cancelAnimationFrame(animId);
      if (container && renderer.domElement) {
        container.removeChild(renderer.domElement);
      }
      renderer.dispose();
    };
  }, [reducedMotion]);

  return (
    <div 
      onClick={onExpandWorkspace}
      className="relative w-full h-[260px] sm:h-[320px] rounded-3xl overflow-hidden vision-glass flex flex-col items-center justify-center border border-white/80 shadow-adihat-glass group cursor-pointer my-6"
    >
      {/* Background ambient lighting */}
      <div className="absolute inset-0 bg-radial from-emerald-400/25 via-transparent to-transparent pointer-events-none" />

      {/* 3D Canvas */}
      <div ref={containerRef} className="w-full h-full relative z-10" />

      {/* Dynamic Status Ticker overlay */}
      <div className="absolute bottom-5 z-20 flex flex-col items-center justify-center">
        <motion.div 
          key={aiStatusIndex}
          initial={{ opacity: 0, y: 8 }}
          animate={{ opacity: 1, y: 0 }}
          exit={{ opacity: 0, y: -8 }}
          className="flex items-center gap-2 px-4 py-2 rounded-2xl bg-white/85 backdrop-blur-md border border-white/90 shadow-md"
        >
          <span className="w-2.5 h-2.5 rounded-full bg-emerald-500 animate-ping" />
          <span className="text-xs font-black text-slate-900 uppercase tracking-wider">
            {statuses[aiStatusIndex]}
          </span>
          <ChevronRight className="w-4 h-4 text-emerald-600 group-hover:translate-x-1 transition-transform" />
        </motion.div>
        
        <span className="text-[10px] text-emerald-800 font-extrabold mt-1.5 drop-shadow-sm">
          Tap orb to expand AI Health Workspace
        </span>
      </div>

    </div>
  );
};

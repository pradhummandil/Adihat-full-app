import React, { useEffect, useRef } from 'react';
import * as THREE from 'three';
import { useAccessibility } from '../context/AccessibilityContext';

export const HealthcareCore3D = () => {
  const containerRef = useRef(null);
  const { reducedMotion } = useAccessibility();

  useEffect(() => {
    const container = containerRef.current;
    if (!container) return;

    // Scene, Camera, Renderer
    const scene = new THREE.Scene();
    const camera = new THREE.PerspectiveCamera(45, container.clientWidth / container.clientHeight, 0.1, 1000);
    camera.position.z = 8;

    const renderer = new THREE.WebGLRenderer({ alpha: true, antialias: true });
    renderer.setSize(container.clientWidth, container.clientHeight);
    renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
    renderer.shadowMap.enabled = true;
    container.appendChild(renderer.domElement);

    // Group to hold all core elements
    const coreGroup = new THREE.Group();
    scene.add(coreGroup);

    // 1. Create Glass 3D Medical Cross Shape
    const createCrossGroup = () => {
      const crossGroup = new THREE.Group();

      const boxGeo1 = new THREE.BoxGeometry(0.9, 2.7, 0.7);
      const boxGeo2 = new THREE.BoxGeometry(2.7, 0.9, 0.7);

      // Glass Physical Material for ADIHAT Emerald Glass
      const glassMaterial = new THREE.MeshPhysicalMaterial({
        color: 0x10b981,
        emissive: 0x059669,
        emissiveIntensity: 0.35,
        metalness: 0.1,
        roughness: 0.15,
        transmission: 0.85,
        ior: 1.5,
        reflectivity: 0.9,
        transparent: true,
        opacity: 0.9,
        clearcoat: 1.0,
        clearcoatRoughness: 0.1
      });

      const verticalMesh = new THREE.Mesh(boxGeo1, glassMaterial);
      const horizontalMesh = new THREE.Mesh(boxGeo2, glassMaterial);

      crossGroup.add(verticalMesh);
      crossGroup.add(horizontalMesh);

      // Inner Glowing Core Sphere inside cross
      const innerGeo = new THREE.SphereGeometry(0.55, 32, 32);
      const innerMat = new THREE.MeshBasicMaterial({
        color: 0x34d399,
        transparent: true,
        opacity: 0.8
      });
      const innerCore = new THREE.Mesh(innerGeo, innerMat);
      crossGroup.add(innerCore);

      return crossGroup;
    };

    const medicalCross = createCrossGroup();
    coreGroup.add(medicalCross);

    // 2. Rotating DNA Orbit Ring
    const dnaGroup = new THREE.Group();
    const dnaPointsCount = 40;
    const dnaRadius = 2.4;
    const dnaSpheres = [];

    const sphereGeo = new THREE.SphereGeometry(0.08, 16, 16);
    const dnaMat1 = new THREE.MeshStandardMaterial({ color: 0x34d399, roughness: 0.2, metalness: 0.5 });
    const dnaMat2 = new THREE.MeshStandardMaterial({ color: 0x10b981, roughness: 0.2, metalness: 0.5 });

    for (let i = 0; i < dnaPointsCount; i++) {
      const angle = (i / dnaPointsCount) * Math.PI * 2;
      const y = Math.sin(angle * 2) * 0.6;
      const x1 = Math.cos(angle) * dnaRadius;
      const z1 = Math.sin(angle) * dnaRadius;

      const s1 = new THREE.Mesh(sphereGeo, dnaMat1);
      s1.position.set(x1, y, z1);
      dnaGroup.add(s1);

      const x2 = Math.cos(angle + Math.PI) * dnaRadius;
      const z2 = Math.sin(angle + Math.PI) * dnaRadius;
      const s2 = new THREE.Mesh(sphereGeo, dnaMat2);
      s2.position.set(x2, -y, z2);
      dnaGroup.add(s2);

      dnaSpheres.push({ mesh1: s1, mesh2: s2, angle, baseHeight: y });
    }
    coreGroup.add(dnaGroup);

    // 3. Heartbeat Pulse Ring
    const ringGeo = new THREE.RingGeometry(2.1, 2.15, 64);
    const ringMat = new THREE.MeshBasicMaterial({ color: 0xa7f3d0, side: THREE.DoubleSide, transparent: true, opacity: 0.4 });
    const pulseRing = new THREE.Mesh(ringGeo, ringMat);
    pulseRing.rotation.x = Math.PI / 2.5;
    coreGroup.add(pulseRing);

    // 4. Orbiting Medical Icon Particles
    const particleCount = 60;
    const particleGeo = new THREE.BufferGeometry();
    const positions = new Float32Array(particleCount * 3);

    for (let i = 0; i < particleCount * 3; i += 3) {
      positions[i] = (Math.random() - 0.5) * 6;
      positions[i + 1] = (Math.random() - 0.5) * 6;
      positions[i + 2] = (Math.random() - 0.5) * 6;
    }
    particleGeo.setAttribute('position', new THREE.BufferAttribute(positions, 3));
    const particleMat = new THREE.PointsMaterial({ color: 0x6ee7b7, size: 0.08, transparent: true, opacity: 0.7 });
    const particles = new THREE.Points(particleGeo, particleMat);
    coreGroup.add(particles);

    // Lighting Setup
    const ambientLight = new THREE.AmbientLight(0xffffff, 1.2);
    scene.add(ambientLight);

    const dirLight1 = new THREE.DirectionalLight(0x34d399, 2.5);
    dirLight1.position.set(5, 8, 5);
    scene.add(dirLight1);

    const dirLight2 = new THREE.DirectionalLight(0x10b981, 2.0);
    dirLight2.position.set(-5, -5, -5);
    scene.add(dirLight2);

    const pointLight = new THREE.PointLight(0xa7f3d0, 3, 10);
    pointLight.position.set(0, 0, 2);
    scene.add(pointLight);

    // Mouse & Touch Parallax Tilt
    let mouseX = 0;
    let mouseY = 0;
    let targetX = 0;
    let targetY = 0;

    const handleMouseMove = (e) => {
      const rect = container.getBoundingClientRect();
      const x = (e.clientX - rect.left) / rect.width - 0.5;
      const y = (e.clientY - rect.top) / rect.height - 0.5;
      targetX = x * 0.8;
      targetY = y * 0.8;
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
        // Slow idle breathing rotation
        coreGroup.rotation.y = elapsedTime * 0.25;
        medicalCross.rotation.y = elapsedTime * 0.4;
        medicalCross.position.y = Math.sin(elapsedTime * 1.5) * 0.12;

        // DNA Helix rotation
        dnaGroup.rotation.y = -elapsedTime * 0.5;

        // Heartbeat ring pulse scale
        const pulseScale = 1 + Math.sin(elapsedTime * 4) * 0.05;
        pulseRing.scale.set(pulseScale, pulseScale, pulseScale);
        pulseRing.material.opacity = 0.3 + Math.sin(elapsedTime * 4) * 0.2;

        // Particles rotation
        particles.rotation.y = elapsedTime * 0.1;

        // Smooth mouse parallax interpolation
        mouseX += (targetX - mouseX) * 0.05;
        mouseY += (targetY - mouseY) * 0.05;
        coreGroup.rotation.x = mouseY;
        coreGroup.rotation.z = -mouseX * 0.5;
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
    <div className="relative w-full h-[280px] sm:h-[340px] rounded-3xl overflow-hidden vision-glass flex items-center justify-center group cursor-grab active:cursor-grabbing">
      {/* Background radial glow */}
      <div className="absolute inset-0 bg-radial from-emerald-400/20 via-transparent to-transparent pointer-events-none" />

      {/* 3D Canvas Container */}
      <div ref={containerRef} className="w-full h-full relative z-10" />

      {/* Floating 3D Badge Overlay */}
      <div className="absolute bottom-4 left-6 z-20 flex items-center gap-3 px-4 py-2 rounded-2xl bg-white/75 backdrop-blur-md border border-white/80 shadow-md">
        <div className="w-3 h-3 rounded-full bg-emerald-500 animate-ping" />
        <div>
          <p className="text-xs font-bold text-slate-800 uppercase tracking-wider">ADIHAT 3D Core</p>
          <p className="text-[11px] text-emerald-700 font-medium">Real-time Biometric Link Active</p>
        </div>
      </div>

      {/* Interactive Hint */}
      <div className="absolute top-4 right-6 z-20 hidden sm:flex items-center gap-2 px-3 py-1.5 rounded-full bg-emerald-900/10 backdrop-blur-md border border-emerald-500/20 text-emerald-800 text-xs font-semibold">
        <span>✨ Drag & Tilt 3D Vision</span>
      </div>
    </div>
  );
};

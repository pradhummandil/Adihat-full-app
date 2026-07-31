import React, { useEffect, useRef } from 'react';
import { useAccessibility } from '../context/AccessibilityContext';

export const BackgroundEnvironment = () => {
  const canvasRef = useRef(null);
  const { reducedMotion } = useAccessibility();

  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    let animationFrameId;

    let width = (canvas.width = window.innerWidth);
    let height = (canvas.height = window.innerHeight);

    const handleResize = () => {
      width = canvas.width = window.innerWidth;
      height = canvas.height = window.innerHeight;
    };
    window.addEventListener('resize', handleResize);

    // Floating Particles
    const particleCount = 45;
    const particles = Array.from({ length: particleCount }).map(() => ({
      x: Math.random() * width,
      y: Math.random() * height,
      radius: Math.random() * 3 + 1,
      vx: (Math.random() - 0.5) * 0.35,
      vy: (Math.random() - 0.5) * 0.35,
      alpha: Math.random() * 0.45 + 0.15,
      pulse: Math.random() * Math.PI * 2
    }));

    // Floating DNA Nodes
    const nodeCount = 18;
    const nodes = Array.from({ length: nodeCount }).map(() => ({
      x: Math.random() * width,
      y: Math.random() * height,
      vx: (Math.random() - 0.5) * 0.25,
      vy: (Math.random() - 0.5) * 0.25,
      radius: Math.random() * 4 + 2,
    }));

    let pulseRadius = 0;
    let time = 0;

    const render = () => {
      time += 0.01;
      ctx.clearRect(0, 0, width, height);

      // 1. Moving Soft Gradient Mesh Backdrop
      const grad1X = width * 0.3 + Math.sin(time * 0.5) * 100;
      const grad1Y = height * 0.3 + Math.cos(time * 0.4) * 80;
      const bgGrad = ctx.createRadialGradient(grad1X, grad1Y, 50, grad1X, grad1Y, width * 0.8);
      bgGrad.addColorStop(0, 'rgba(16, 185, 129, 0.12)');
      bgGrad.addColorStop(0.5, 'rgba(52, 211, 153, 0.06)');
      bgGrad.addColorStop(1, 'rgba(236, 253, 245, 0.02)');
      ctx.fillStyle = bgGrad;
      ctx.fillRect(0, 0, width, height);

      // 2. Soft Glowing Blobs
      const blob2X = width * 0.75 + Math.cos(time * 0.3) * 120;
      const blob2Y = height * 0.65 + Math.sin(time * 0.5) * 90;
      const blobGrad = ctx.createRadialGradient(blob2X, blob2Y, 20, blob2X, blob2Y, 400);
      blobGrad.addColorStop(0, 'rgba(5, 150, 105, 0.10)');
      blobGrad.addColorStop(1, 'rgba(240, 253, 244, 0)');
      ctx.fillStyle = blobGrad;
      ctx.fillRect(0, 0, width, height);

      // 3. Heartbeat Pulse Wave (subtle expanding green ring)
      if (!reducedMotion) {
        pulseRadius = (pulseRadius + 1.2) % (Math.max(width, height) * 0.75);
        ctx.beginPath();
        ctx.arc(width * 0.5, height * 0.4, pulseRadius, 0, Math.PI * 2);
        ctx.strokeStyle = `rgba(16, 185, 129, ${Math.max(0, 0.08 - (pulseRadius / (Math.max(width, height) * 0.75)) * 0.08)})`;
        ctx.lineWidth = 2;
        ctx.stroke();
      }

      // 4. Neural Network Links
      ctx.lineWidth = 0.75;
      for (let i = 0; i < nodes.length; i++) {
        for (let j = i + 1; j < nodes.length; j++) {
          const dx = nodes[i].x - nodes[j].x;
          const dy = nodes[i].y - nodes[j].y;
          const dist = Math.sqrt(dx * dx + dy * dy);
          if (dist < 180) {
            const opacity = (1 - dist / 180) * 0.15;
            ctx.strokeStyle = `rgba(16, 185, 129, ${opacity})`;
            ctx.beginPath();
            ctx.moveTo(nodes[i].x, nodes[i].y);
            ctx.lineTo(nodes[j].x, nodes[j].y);
            ctx.stroke();
          }
        }
      }

      // Update and Draw Nodes
      nodes.forEach(node => {
        if (!reducedMotion) {
          node.x += node.vx;
          node.y += node.vy;
          if (node.x < 0 || node.x > width) node.vx *= -1;
          if (node.y < 0 || node.y > height) node.vy *= -1;
        }

        ctx.beginPath();
        ctx.arc(node.x, node.y, node.radius, 0, Math.PI * 2);
        ctx.fillStyle = 'rgba(52, 211, 153, 0.25)';
        ctx.fill();
      });

      // 5. Floating Particles
      particles.forEach(p => {
        if (!reducedMotion) {
          p.x += p.vx;
          p.y += p.vy;
          p.pulse += 0.02;

          if (p.x < 0) p.x = width;
          if (p.x > width) p.x = 0;
          if (p.y < 0) p.y = height;
          if (p.y > height) p.y = 0;
        }

        const currentAlpha = p.alpha + Math.sin(p.pulse) * 0.15;
        ctx.beginPath();
        ctx.arc(p.x, p.y, p.radius, 0, Math.PI * 2);
        ctx.fillStyle = `rgba(16, 185, 129, ${Math.max(0.05, currentAlpha)})`;
        ctx.fill();
      });

      if (!reducedMotion) {
        animationFrameId = requestAnimationFrame(render);
      }
    };

    render();

    return () => {
      window.removeEventListener('resize', handleResize);
      cancelAnimationFrame(animationFrameId);
    };
  }, [reducedMotion]);

  return (
    <div className="fixed inset-0 pointer-events-none z-0 overflow-hidden">
      <canvas ref={canvasRef} className="w-full h-full block" />
      {/* Dynamic ambient blur overlay */}
      <div className="absolute inset-0 bg-gradient-to-b from-emerald-50/40 via-transparent to-emerald-100/30 backdrop-blur-[2px]" />
    </div>
  );
};

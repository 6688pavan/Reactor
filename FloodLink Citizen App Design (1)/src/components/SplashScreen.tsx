import React, { useEffect } from 'react';
import { Waves, Shield } from 'lucide-react';

interface SplashScreenProps {
  onNext: () => void;
}

export default function SplashScreen({ onNext }: SplashScreenProps) {
  useEffect(() => {
    const timer = setTimeout(() => {
      onNext();
    }, 2500);
    return () => clearTimeout(timer);
  }, [onNext]);

  return (
    <div className="h-screen bg-gradient-to-br from-blue-600 via-blue-700 to-blue-900 flex flex-col items-center justify-center p-6 relative overflow-hidden">
      {/* Animated background waves */}
      <div className="absolute inset-0 opacity-10">
        <div className="absolute bottom-0 left-0 right-0 h-32 bg-white rounded-t-full animate-pulse" />
        <div className="absolute bottom-0 left-0 right-0 h-24 bg-white rounded-t-full animate-pulse delay-150" />
      </div>
      
      {/* Logo */}
      <div className="relative z-10 flex items-center justify-center mb-8">
        <div className="relative">
          <div className="absolute inset-0 bg-white/20 rounded-full blur-xl animate-pulse" />
          <div className="relative bg-white rounded-full p-6 shadow-2xl">
            <Waves className="w-16 h-16 text-blue-600" strokeWidth={2.5} />
          </div>
        </div>
      </div>

      {/* App Name */}
      <h1 className="text-white text-4xl mb-3 tracking-tight relative z-10">
        Reactor
      </h1>

      {/* Tagline */}
      <div className="flex items-center gap-2 text-blue-100 text-lg mb-12 relative z-10">
        <Shield className="w-5 h-5" />
        <p>Together We Survive</p>
      </div>

      {/* Loading indicator */}
      <div className="relative z-10 flex gap-2">
        <div className="w-2 h-2 bg-white rounded-full animate-bounce" style={{ animationDelay: '0ms' }} />
        <div className="w-2 h-2 bg-white rounded-full animate-bounce" style={{ animationDelay: '150ms' }} />
        <div className="w-2 h-2 bg-white rounded-full animate-bounce" style={{ animationDelay: '300ms' }} />
      </div>
    </div>
  );
}

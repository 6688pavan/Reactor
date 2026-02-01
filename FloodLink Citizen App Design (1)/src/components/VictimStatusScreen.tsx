import React, { useState, useEffect } from 'react';
import { ArrowLeft, Phone, MessageCircle, User, MapPin, Clock, CheckCircle2, Navigation } from 'lucide-react';
import { Button } from './ui/button';
import { Screen } from '../App';

interface VictimStatusScreenProps {
  onNavigate: (screen: Screen) => void;
}

export default function VictimStatusScreen({ onNavigate }: VictimStatusScreenProps) {
  const [status, setStatus] = useState<'matching' | 'dispatched' | 'on-way' | 'arrived'>('matching');
  const [eta, setEta] = useState(12);

  useEffect(() => {
    // Simulate status progression
    const timer1 = setTimeout(() => setStatus('dispatched'), 2000);
    const timer2 = setTimeout(() => setStatus('on-way'), 4000);
    
    return () => {
      clearTimeout(timer1);
      clearTimeout(timer2);
    };
  }, []);

  return (
    <div className="h-screen bg-gray-50 flex flex-col">
      {/* Header */}
      <div className="bg-gradient-to-r from-blue-600 to-blue-700 px-4 py-3 shadow-lg flex items-center gap-3">
        <button onClick={() => onNavigate('dashboard')} className="text-white">
          <ArrowLeft className="w-6 h-6" />
        </button>
        <div className="flex-1">
          <h2 className="text-white">Help on the Way</h2>
          <p className="text-blue-100 text-sm">Request ID: #FL-2847</p>
        </div>
      </div>

      {/* Status Progress */}
      <div className="bg-white px-6 py-6 shadow-md">
        <div className="flex items-center justify-between mb-4">
          <div className="flex flex-col items-center flex-1">
            <div className={`w-10 h-10 rounded-full flex items-center justify-center ${
              status === 'matching' ? 'bg-blue-600' : 'bg-green-600'
            }`}>
              <CheckCircle2 className="w-6 h-6 text-white" />
            </div>
            <p className="text-xs text-gray-600 mt-2">Matched</p>
          </div>
          <div className={`h-1 flex-1 ${
            status === 'matching' ? 'bg-gray-200' : 'bg-green-600'
          }`} />
          <div className="flex flex-col items-center flex-1">
            <div className={`w-10 h-10 rounded-full flex items-center justify-center ${
              status === 'matching' ? 'bg-gray-200' : status === 'dispatched' ? 'bg-blue-600' : 'bg-green-600'
            }`}>
              {status === 'matching' ? (
                <div className="w-3 h-3 bg-gray-400 rounded-full" />
              ) : (
                <CheckCircle2 className="w-6 h-6 text-white" />
              )}
            </div>
            <p className="text-xs text-gray-600 mt-2">Dispatched</p>
          </div>
          <div className={`h-1 flex-1 ${
            ['on-way', 'arrived'].includes(status) ? 'bg-green-600' : 'bg-gray-200'
          }`} />
          <div className="flex flex-col items-center flex-1">
            <div className={`w-10 h-10 rounded-full flex items-center justify-center ${
              status === 'on-way' ? 'bg-blue-600 animate-pulse' : status === 'arrived' ? 'bg-green-600' : 'bg-gray-200'
            }`}>
              {['matching', 'dispatched'].includes(status) ? (
                <div className="w-3 h-3 bg-gray-400 rounded-full" />
              ) : (
                <Navigation className="w-6 h-6 text-white" />
              )}
            </div>
            <p className="text-xs text-gray-600 mt-2">On Way</p>
          </div>
        </div>

        {/* Current Status Message */}
        <div className="bg-blue-50 rounded-xl p-4 border-l-4 border-blue-600">
          <p className="text-blue-900">
            {status === 'matching' && '🔍 Finding nearest reactor...'}
            {status === 'dispatched' && '✓ Reactor has been notified'}
            {status === 'on-way' && '🚗 Reactor is on the way to you'}
            {status === 'arrived' && '✓ Reactor has arrived'}
          </p>
        </div>
      </div>

      {/* Reactor Card */}
      <div className="px-6 py-4">
        <h3 className="text-gray-900 mb-3">Assigned Reactor</h3>
        <div className="bg-white rounded-2xl shadow-lg p-5">
          <div className="flex items-start gap-4 mb-4">
            <div className="bg-blue-100 rounded-full w-16 h-16 flex items-center justify-center flex-shrink-0">
              <User className="w-8 h-8 text-blue-600" />
            </div>
            <div className="flex-1">
              <h4 className="text-gray-900">Sarah Johnson</h4>
              <p className="text-gray-600 text-sm">Emergency Reactor</p>
              <div className="flex items-center gap-1 mt-1">
                <div className="flex text-yellow-400">
                  {'★'.repeat(5)}
                </div>
                <span className="text-gray-600 text-sm">(4.9)</span>
              </div>
            </div>
            <div className="text-right">
              <div className="bg-green-100 text-green-700 px-3 py-1 rounded-full text-sm">
                Active
              </div>
            </div>
          </div>

          {/* ETA */}
          <div className="bg-orange-50 rounded-xl p-4 mb-4 flex items-center gap-3">
            <Clock className="w-6 h-6 text-orange-600" />
            <div className="flex-1">
              <p className="text-gray-900">Estimated Arrival</p>
              <p className="text-orange-600 text-xl">{eta} minutes</p>
            </div>
          </div>

          {/* Contact Buttons */}
          <div className="grid grid-cols-2 gap-3">
            <Button className="bg-blue-600 hover:bg-blue-700 text-white gap-2">
              <Phone className="w-5 h-5" />
              Call
            </Button>
            <Button variant="outline" className="border-blue-600 text-blue-600 gap-2">
              <MessageCircle className="w-5 h-5" />
              Message
            </Button>
          </div>
        </div>
      </div>

      {/* Map */}
      <div className="px-6 flex-1">
        <h3 className="text-gray-900 mb-3">Live Tracking</h3>
        <div className="bg-white rounded-2xl shadow-lg overflow-hidden h-64 relative">
          {/* Simulated Map */}
          <div className="absolute inset-0 bg-gradient-to-br from-blue-100 to-green-100">
            {/* Grid pattern for map effect */}
            <div className="absolute inset-0 opacity-20"
              style={{
                backgroundImage: 'linear-gradient(rgba(0,0,0,0.1) 1px, transparent 1px), linear-gradient(90deg, rgba(0,0,0,0.1) 1px, transparent 1px)',
                backgroundSize: '20px 20px'
              }}
            />
            
            {/* Your Location */}
            <div className="absolute bottom-1/4 left-1/3 transform -translate-x-1/2 -translate-y-1/2">
              <div className="relative">
                <div className="absolute inset-0 bg-blue-500 rounded-full animate-ping opacity-75" />
                <div className="relative bg-blue-600 rounded-full p-2 shadow-lg">
                  <MapPin className="w-6 h-6 text-white" />
                </div>
              </div>
              <div className="absolute -bottom-8 left-1/2 transform -translate-x-1/2 whitespace-nowrap">
                <div className="bg-white px-2 py-1 rounded shadow text-xs">You</div>
              </div>
            </div>

            {/* Reactor Location */}
            <div className="absolute top-1/4 right-1/3 transform translate-x-1/2 -translate-y-1/2">
              <div className="relative">
                <div className="absolute inset-0 bg-green-500 rounded-full animate-pulse opacity-75" />
                <div className="relative bg-green-600 rounded-full p-2 shadow-lg">
                  <Navigation className="w-6 h-6 text-white" />
                </div>
              </div>
              <div className="absolute -bottom-8 left-1/2 transform -translate-x-1/2 whitespace-nowrap">
                <div className="bg-white px-2 py-1 rounded shadow text-xs">Sarah</div>
              </div>
            </div>

            {/* Route Line */}
            <svg className="absolute inset-0 w-full h-full pointer-events-none">
              <line
                x1="33%"
                y1="75%"
                x2="67%"
                y2="25%"
                stroke="#3b82f6"
                strokeWidth="3"
                strokeDasharray="10,5"
                opacity="0.6"
              />
            </svg>
          </div>
        </div>
      </div>

      {/* Update Condition */}
      <div className="px-6 py-4 bg-white border-t border-gray-200">
        <Button
          variant="outline"
          className="w-full border-gray-300 text-gray-700"
        >
          Update My Condition
        </Button>
      </div>
    </div>
  );
}

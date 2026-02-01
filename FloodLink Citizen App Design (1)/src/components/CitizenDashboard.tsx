import React from 'react';
import { Map, AlertTriangle, GraduationCap, Users, Home, Droplets, CloudRain, Wind, AlertCircle } from 'lucide-react';
import { Button } from './ui/button';
import { Screen } from '../App';

interface CitizenDashboardProps {
  onNavigate: (screen: Screen) => void;
  userProfile: any;
}

export default function CitizenDashboard({ onNavigate, userProfile }: CitizenDashboardProps) {
  return (
    <div className="min-h-screen bg-gray-50 pb-20">
      {/* Top Bar - Flood Index */}
      <div className="bg-gradient-to-r from-orange-500 to-orange-600 px-6 py-4 shadow-lg">
        <div className="flex items-center justify-between mb-2">
          <div className="flex items-center gap-2">
            <AlertCircle className="w-5 h-5 text-white" />
            <span className="text-white">Flood Alert Level</span>
          </div>
          <span className="bg-white/20 text-white px-3 py-1 rounded-full text-sm">Moderate</span>
        </div>
        <div className="h-2 bg-white/20 rounded-full overflow-hidden">
          <div className="h-full bg-white w-3/5 rounded-full" />
        </div>
      </div>

      {/* Weather Summary */}
      <div className="bg-white mx-4 -mt-2 rounded-2xl shadow-lg p-4 mb-4">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-3">
            <CloudRain className="w-8 h-8 text-blue-600" />
            <div>
              <p className="text-gray-900">Heavy Rain Expected</p>
              <p className="text-gray-600 text-sm">Next 6-12 hours</p>
            </div>
          </div>
          <div className="text-right">
            <p className="text-gray-900 text-2xl">28°C</p>
            <div className="flex items-center gap-1 text-gray-600 text-sm">
              <Wind className="w-3 h-3" />
              <span>15 km/h</span>
            </div>
          </div>
        </div>
      </div>

      {/* Welcome */}
      <div className="px-6 mb-6">
        <h1 className="text-gray-900 text-2xl mb-1">
          Welcome, {userProfile?.fullName?.split(' ')[0] || 'Citizen'}
        </h1>
        <p className="text-gray-600">Stay safe and informed</p>
      </div>

      {/* Card Navigation */}
      <div className="px-6 space-y-3 mb-6">
        {/* Map Card */}
        <button
          onClick={() => onNavigate('map')}
          className="w-full bg-white rounded-2xl shadow-md p-5 flex items-center gap-4 hover:shadow-lg transition-shadow active:scale-98"
        >
          <div className="bg-blue-100 rounded-full p-3">
            <Map className="w-6 h-6 text-blue-600" />
          </div>
          <div className="flex-1 text-left">
            <h3 className="text-gray-900 mb-1">Flood Forecast Map</h3>
            <p className="text-gray-600 text-sm">View real-time flood zones</p>
          </div>
          <div className="bg-red-100 text-red-600 px-3 py-1 rounded-full text-xs">
            3 Alerts
          </div>
        </button>

        {/* Alerts Card */}
        <button
          onClick={() => onNavigate('alerts')}
          className="w-full bg-white rounded-2xl shadow-md p-5 flex items-center gap-4 hover:shadow-lg transition-shadow active:scale-98"
        >
          <div className="bg-orange-100 rounded-full p-3">
            <AlertTriangle className="w-6 h-6 text-orange-600" />
          </div>
          <div className="flex-1 text-left">
            <h3 className="text-gray-900 mb-1">Alerts & Warnings</h3>
            <p className="text-gray-600 text-sm">Latest flood updates</p>
          </div>
          <div className="bg-orange-100 text-orange-600 px-3 py-1 rounded-full text-xs">
            New
          </div>
        </button>

        {/* Training Card */}
        <button
          onClick={() => onNavigate('training')}
          className="w-full bg-white rounded-2xl shadow-md p-5 flex items-center gap-4 hover:shadow-lg transition-shadow active:scale-98"
        >
          <div className="bg-green-100 rounded-full p-3">
            <GraduationCap className="w-6 h-6 text-green-600" />
          </div>
          <div className="flex-1 text-left">
            <h3 className="text-gray-900 mb-1">Training & Education</h3>
            <p className="text-gray-600 text-sm">Learn flood safety skills</p>
          </div>
          <div className="text-gray-400 text-sm">45% Done</div>
        </button>

        {/* Community Hub Card */}
        <button
          onClick={() => onNavigate('community')}
          className="w-full bg-white rounded-2xl shadow-md p-5 flex items-center gap-4 hover:shadow-lg transition-shadow active:scale-98"
        >
          <div className="bg-purple-100 rounded-full p-3">
            <Users className="w-6 h-6 text-purple-600" />
          </div>
          <div className="flex-1 text-left">
            <h3 className="text-gray-900 mb-1">Community Hub</h3>
            <p className="text-gray-600 text-sm">Connect with neighbors</p>
          </div>
          <div className="bg-purple-100 text-purple-600 px-3 py-1 rounded-full text-xs">
            15 New
          </div>
        </button>
      </div>

      {/* Quick Stats */}
      <div className="px-6 mb-6">
        <h3 className="text-gray-900 mb-3">Quick Stats</h3>
        <div className="grid grid-cols-3 gap-3">
          <div className="bg-white rounded-xl p-4 text-center shadow-md">
            <Droplets className="w-6 h-6 text-blue-600 mx-auto mb-2" />
            <p className="text-gray-900 text-xl">45mm</p>
            <p className="text-gray-600 text-xs">Rainfall</p>
          </div>
          <div className="bg-white rounded-xl p-4 text-center shadow-md">
            <AlertCircle className="w-6 h-6 text-orange-600 mx-auto mb-2" />
            <p className="text-gray-900 text-xl">3</p>
            <p className="text-gray-600 text-xs">Active Alerts</p>
          </div>
          <div className="bg-white rounded-xl p-4 text-center shadow-md">
            <Users className="w-6 h-6 text-green-600 mx-auto mb-2" />
            <p className="text-gray-900 text-xl">284</p>
            <p className="text-gray-600 text-xs">Community</p>
          </div>
        </div>
      </div>

      {/* SOS Floating Button */}
      <button
        onClick={() => onNavigate('sosChat')}
        className="fixed bottom-24 right-6 bg-gradient-to-r from-red-500 to-red-600 text-white rounded-full p-5 shadow-2xl hover:shadow-red-500/50 transition-all active:scale-95 z-50 animate-pulse"
      >
        <AlertCircle className="w-8 h-8" />
      </button>

      {/* Bottom Navigation */}
      <div className="fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200 shadow-lg">
        <div className="max-w-md mx-auto flex items-center justify-around py-3 px-2">
          <button
            onClick={() => onNavigate('dashboard')}
            className="flex flex-col items-center gap-1 text-blue-600"
          >
            <Home className="w-6 h-6" />
            <span className="text-xs">Home</span>
          </button>
          <button
            onClick={() => onNavigate('map')}
            className="flex flex-col items-center gap-1 text-gray-500"
          >
            <Map className="w-6 h-6" />
            <span className="text-xs">Map</span>
          </button>
          <button
            onClick={() => onNavigate('alerts')}
            className="flex flex-col items-center gap-1 text-gray-500 relative"
          >
            <AlertTriangle className="w-6 h-6" />
            <span className="text-xs">Alerts</span>
            <div className="absolute -top-1 -right-1 bg-red-500 text-white text-xs rounded-full w-4 h-4 flex items-center justify-center">3</div>
          </button>
          <button
            onClick={() => onNavigate('training')}
            className="flex flex-col items-center gap-1 text-gray-500"
          >
            <GraduationCap className="w-6 h-6" />
            <span className="text-xs">Training</span>
          </button>
          <button
            onClick={() => onNavigate('community')}
            className="flex flex-col items-center gap-1 text-gray-500"
          >
            <Users className="w-6 h-6" />
            <span className="text-xs">Community</span>
          </button>
        </div>
      </div>
    </div>
  );
}

import React, { useState } from 'react';
import { ArrowLeft, Layers, MapPin, Plus, AlertTriangle, Home, Map, GraduationCap, Users } from 'lucide-react';
import { Button } from './ui/button';
import { Screen } from '../App';

interface MapScreenProps {
  onNavigate: (screen: Screen) => void;
}

export default function MapScreen({ onNavigate }: MapScreenProps) {
  const [activeLayers, setActiveLayers] = useState({
    rainfall: true,
    drainage: false,
    river: true,
    reports: true
  });
  const [showLayerPanel, setShowLayerPanel] = useState(false);

  const toggleLayer = (layer: keyof typeof activeLayers) => {
    setActiveLayers(prev => ({ ...prev, [layer]: !prev[layer] }));
  };

  return (
    <div className="h-screen bg-gray-50 flex flex-col relative">
      {/* Header */}
      <div className="bg-white px-4 py-3 shadow-md flex items-center gap-3 relative z-20">
        <button onClick={() => onNavigate('dashboard')} className="text-gray-700">
          <ArrowLeft className="w-6 h-6" />
        </button>
        <div className="flex-1">
          <h2 className="text-gray-900">Flood Forecast Map</h2>
          <p className="text-gray-600 text-sm">Real-time flood zones</p>
        </div>
        <button
          onClick={() => setShowLayerPanel(!showLayerPanel)}
          className="bg-blue-600 text-white rounded-full p-2"
        >
          <Layers className="w-5 h-5" />
        </button>
      </div>

      {/* Layer Panel */}
      {showLayerPanel && (
        <div className="absolute top-16 right-4 bg-white rounded-2xl shadow-2xl p-4 z-30 w-64">
          <h3 className="text-gray-900 mb-3">Map Layers</h3>
          <div className="space-y-3">
            <label className="flex items-center justify-between">
              <span className="text-gray-700">Rainfall</span>
              <input
                type="checkbox"
                checked={activeLayers.rainfall}
                onChange={() => toggleLayer('rainfall')}
                className="w-4 h-4 accent-blue-600"
              />
            </label>
            <label className="flex items-center justify-between">
              <span className="text-gray-700">Drainage</span>
              <input
                type="checkbox"
                checked={activeLayers.drainage}
                onChange={() => toggleLayer('drainage')}
                className="w-4 h-4 accent-blue-600"
              />
            </label>
            <label className="flex items-center justify-between">
              <span className="text-gray-700">River Overflow</span>
              <input
                type="checkbox"
                checked={activeLayers.river}
                onChange={() => toggleLayer('river')}
                className="w-4 h-4 accent-blue-600"
              />
            </label>
            <label className="flex items-center justify-between">
              <span className="text-gray-700">Citizen Reports</span>
              <input
                type="checkbox"
                checked={activeLayers.reports}
                onChange={() => toggleLayer('reports')}
                className="w-4 h-4 accent-blue-600"
              />
            </label>
          </div>
        </div>
      )}

      {/* Map Container */}
      <div className="flex-1 relative">
        {/* Simulated Heatmap */}
        <div className="absolute inset-0 bg-gradient-to-br from-blue-50 to-green-50">
          {/* Grid pattern */}
          <div className="absolute inset-0 opacity-10"
            style={{
              backgroundImage: 'linear-gradient(rgba(0,0,0,0.1) 1px, transparent 1px), linear-gradient(90deg, rgba(0,0,0,0.1) 1px, transparent 1px)',
              backgroundSize: '30px 30px'
            }}
          />

          {/* High Risk Zone (Red) */}
          <div className="absolute top-1/4 left-1/4 w-48 h-48 bg-red-500 opacity-30 rounded-full blur-3xl" />
          <div className="absolute top-1/4 left-1/4 w-32 h-32 bg-red-600 opacity-40 rounded-full blur-2xl" />
          
          {/* Medium Risk Zone (Orange) */}
          <div className="absolute top-1/2 right-1/4 w-56 h-56 bg-orange-500 opacity-25 rounded-full blur-3xl" />
          
          {/* Low Risk Zone (Yellow) */}
          <div className="absolute bottom-1/4 left-1/3 w-40 h-40 bg-yellow-500 opacity-20 rounded-full blur-3xl" />

          {/* Citizen Report Pins */}
          {activeLayers.reports && (
            <>
              <div className="absolute top-1/3 left-1/3 cursor-pointer group">
                <div className="relative">
                  <div className="absolute inset-0 bg-red-500 rounded-full animate-ping opacity-75" />
                  <div className="relative bg-red-600 rounded-full p-2 shadow-lg">
                    <AlertTriangle className="w-5 h-5 text-white" />
                  </div>
                </div>
                <div className="absolute top-full left-1/2 transform -translate-x-1/2 mt-2 bg-white rounded-lg shadow-xl p-3 w-48 opacity-0 group-hover:opacity-100 transition-opacity pointer-events-none">
                  <p className="text-xs text-gray-900">Water level: 4 feet</p>
                  <p className="text-xs text-gray-600 mt-1">Reported 15 min ago</p>
                </div>
              </div>

              <div className="absolute top-1/2 right-1/3 cursor-pointer group">
                <div className="relative">
                  <div className="absolute inset-0 bg-orange-500 rounded-full animate-ping opacity-75" />
                  <div className="relative bg-orange-600 rounded-full p-2 shadow-lg">
                    <AlertTriangle className="w-5 h-5 text-white" />
                  </div>
                </div>
                <div className="absolute top-full left-1/2 transform -translate-x-1/2 mt-2 bg-white rounded-lg shadow-xl p-3 w-48 opacity-0 group-hover:opacity-100 transition-opacity pointer-events-none">
                  <p className="text-xs text-gray-900">Road blocked</p>
                  <p className="text-xs text-gray-600 mt-1">Reported 32 min ago</p>
                </div>
              </div>

              <div className="absolute bottom-1/3 left-1/2 cursor-pointer group">
                <div className="relative">
                  <div className="absolute inset-0 bg-blue-500 rounded-full animate-ping opacity-75" />
                  <div className="relative bg-blue-600 rounded-full p-2 shadow-lg">
                    <MapPin className="w-5 h-5 text-white" />
                  </div>
                </div>
                <div className="absolute top-full left-1/2 transform -translate-x-1/2 mt-2 bg-white rounded-lg shadow-xl p-3 w-48 opacity-0 group-hover:opacity-100 transition-opacity pointer-events-none">
                  <p className="text-xs text-gray-900">Your location</p>
                  <p className="text-xs text-gray-600 mt-1">123 Main St</p>
                </div>
              </div>
            </>
          )}
        </div>

        {/* Legend */}
        <div className="absolute top-4 left-4 bg-white rounded-xl shadow-lg p-3 z-10">
          <h4 className="text-xs text-gray-900 mb-2">Flood Severity</h4>
          <div className="space-y-1.5">
            <div className="flex items-center gap-2">
              <div className="w-4 h-4 bg-red-500 rounded" />
              <span className="text-xs text-gray-700">High Risk</span>
            </div>
            <div className="flex items-center gap-2">
              <div className="w-4 h-4 bg-orange-500 rounded" />
              <span className="text-xs text-gray-700">Moderate</span>
            </div>
            <div className="flex items-center gap-2">
              <div className="w-4 h-4 bg-yellow-500 rounded" />
              <span className="text-xs text-gray-700">Low Risk</span>
            </div>
            <div className="flex items-center gap-2">
              <div className="w-4 h-4 bg-green-500 rounded" />
              <span className="text-xs text-gray-700">Safe</span>
            </div>
          </div>
        </div>

        {/* Submit Report Button */}
        <button className="absolute bottom-20 right-4 bg-blue-600 text-white rounded-full p-4 shadow-2xl hover:bg-blue-700 transition-colors z-10">
          <Plus className="w-6 h-6" />
        </button>
      </div>

      {/* Bottom Navigation */}
      <div className="bg-white border-t border-gray-200 shadow-lg">
        <div className="flex items-center justify-around py-3 px-2">
          <button
            onClick={() => onNavigate('dashboard')}
            className="flex flex-col items-center gap-1 text-gray-500"
          >
            <Home className="w-6 h-6" />
            <span className="text-xs">Home</span>
          </button>
          <button
            onClick={() => onNavigate('map')}
            className="flex flex-col items-center gap-1 text-blue-600"
          >
            <Map className="w-6 h-6" />
            <span className="text-xs">Map</span>
          </button>
          <button
            onClick={() => onNavigate('alerts')}
            className="flex flex-col items-center gap-1 text-gray-500"
          >
            <AlertTriangle className="w-6 h-6" />
            <span className="text-xs">Alerts</span>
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

import React, { useState } from 'react';
import { Card } from './ui/card';
import { Button } from './ui/button';
import { Badge } from './ui/badge';
import {
  ArrowLeft,
  MapPin,
  Filter,
  Navigation,
  Users,
  Home,
  Droplet,
  Activity,
  Shirt,
  Apple,
  AlertCircle,
} from 'lucide-react';

interface ResponderMapProps {
  onBack: () => void;
  onVictimClick: (victim: any) => void;
}

export function ResponderMap({ onBack, onVictimClick }: ResponderMapProps) {
  const [selectedFilter, setSelectedFilter] = useState<string>('all');

  const filters = [
    { id: 'all', label: 'All', icon: MapPin },
    { id: 'food', label: 'Food', icon: Apple },
    { id: 'shelter', label: 'Shelter', icon: Home },
    { id: 'water', label: 'Water', icon: Droplet },
    { id: 'medical', label: 'Medical', icon: Activity },
    { id: 'clothes', label: 'Clothes', icon: Shirt },
  ];

  const sosPoints = [
    { id: 1, type: 'medical', urgency: 'high', x: 75, y: 30, name: 'Sarah Johnson', distance: '0.5 km' },
    { id: 2, type: 'food', urgency: 'medium', x: 45, y: 50, name: 'Michael Chen', distance: '1.2 km' },
    { id: 3, type: 'shelter', urgency: 'high', x: 65, y: 65, name: 'Emma Williams', distance: '0.8 km' },
    { id: 4, type: 'water', urgency: 'medium', x: 30, y: 40, name: 'David Brown', distance: '1.5 km' },
    { id: 5, type: 'clothes', urgency: 'low', x: 80, y: 75, name: 'Lisa Anderson', distance: '2.1 km' },
    { id: 6, type: 'medical', urgency: 'high', x: 55, y: 25, name: 'James Wilson', distance: '1.8 km' },
  ];

  const facilities = [
    { type: 'team', x: 20, y: 80, label: 'Rescue Team Alpha' },
    { type: 'depot', x: 85, y: 20, label: 'Supply Depot' },
    { type: 'shelter', x: 50, y: 85, label: 'Emergency Shelter' },
  ];

  const getUrgencyColor = (urgency: string) => {
    switch (urgency) {
      case 'high':
        return 'bg-red-500';
      case 'medium':
        return 'bg-orange-500';
      case 'low':
        return 'bg-yellow-500';
      default:
        return 'bg-gray-500';
    }
  };

  const filteredSos = selectedFilter === 'all'
    ? sosPoints
    : sosPoints.filter((point) => point.type === selectedFilter);

  const [selectedPoint, setSelectedPoint] = useState<any>(null);

  return (
    <div className="min-h-screen bg-gray-50 flex flex-col">
      {/* Header */}
      <div className="bg-gradient-to-r from-blue-600 to-blue-700 text-white p-4">
        <div className="flex items-center justify-between">
          <div>
            <h2 className="text-white">Live Map</h2>
            <p className="text-blue-100 text-sm">{filteredSos.length} active SOS</p>
          </div>
          <Button variant="ghost" size="icon" className="text-white hover:bg-blue-500">
            <Navigation className="w-5 h-5" />
          </Button>
        </div>
      </div>

      {/* Filter Chips */}
      <div className="bg-white border-b p-3 overflow-x-auto">
        <div className="flex gap-2 min-w-max">
          {filters.map((filter) => {
            const Icon = filter.icon;
            return (
              <Button
                key={filter.id}
                variant={selectedFilter === filter.id ? 'default' : 'outline'}
                size="sm"
                className={`gap-2 ${selectedFilter === filter.id ? 'bg-blue-600' : ''}`}
                onClick={() => setSelectedFilter(filter.id)}
              >
                <Icon className="w-4 h-4" />
                {filter.label}
              </Button>
            );
          })}
        </div>
      </div>

      {/* Map Area */}
      <div className="flex-1 relative bg-gradient-to-br from-blue-50 via-green-50 to-blue-100">
        {/* Map Grid Pattern */}
        <div
          className="absolute inset-0 opacity-20"
          style={{
            backgroundImage: `
              linear-gradient(to right, #e5e7eb 1px, transparent 1px),
              linear-gradient(to bottom, #e5e7eb 1px, transparent 1px)
            `,
            backgroundSize: '40px 40px',
          }}
        />

        {/* Heatmap overlay (simulated) */}
        <div className="absolute inset-0">
          <div
            className="absolute w-48 h-48 bg-red-400 rounded-full blur-3xl opacity-20"
            style={{ top: '20%', left: '60%' }}
          />
          <div
            className="absolute w-32 h-32 bg-orange-400 rounded-full blur-2xl opacity-20"
            style={{ top: '40%', left: '30%' }}
          />
        </div>

        {/* Facilities */}
        {facilities.map((facility, index) => (
          <div
            key={`facility-${index}`}
            className="absolute transform -translate-x-1/2 -translate-y-1/2"
            style={{ left: `${facility.x}%`, top: `${facility.y}%` }}
          >
            <div className="bg-blue-600 text-white rounded-lg p-2 shadow-lg flex items-center gap-2 text-xs whitespace-nowrap">
              {facility.type === 'team' && <Users className="w-4 h-4" />}
              {facility.type === 'depot' && <Home className="w-4 h-4" />}
              {facility.type === 'shelter' && <Home className="w-4 h-4" />}
              {facility.label}
            </div>
          </div>
        ))}

        {/* SOS Points */}
        {filteredSos.map((point) => (
          <div
            key={point.id}
            className="absolute transform -translate-x-1/2 -translate-y-1/2 cursor-pointer"
            style={{ left: `${point.x}%`, top: `${point.y}%` }}
            onClick={() => setSelectedPoint(point)}
          >
            {/* Pulse animation for high urgency */}
            {point.urgency === 'high' && (
              <div className={`absolute inset-0 ${getUrgencyColor(point.urgency)} rounded-full animate-ping opacity-75`} />
            )}
            {/* Pin */}
            <div className={`relative ${getUrgencyColor(point.urgency)} rounded-full w-10 h-10 flex items-center justify-center border-4 border-white shadow-lg hover:scale-110 transition-transform`}>
              <AlertCircle className="w-5 h-5 text-white" />
            </div>
          </div>
        ))}

        {/* Current Location */}
        <div
          className="absolute transform -translate-x-1/2 -translate-y-1/2"
          style={{ left: '50%', top: '50%' }}
        >
          <div className="relative">
            <div className="absolute inset-0 bg-green-500 rounded-full animate-ping opacity-40"></div>
            <div className="relative bg-green-500 rounded-full w-8 h-8 flex items-center justify-center border-4 border-white shadow-lg">
              <Navigation className="w-4 h-4 text-white" />
            </div>
          </div>
        </div>
      </div>

      {/* Selected Point Details Card */}
      {selectedPoint && (
        <div className="absolute bottom-0 left-0 right-0 p-4">
          <Card className="p-4 shadow-xl">
            <div className="flex items-start justify-between mb-3">
              <div>
                <h3 className="text-gray-900 mb-1">{selectedPoint.name}</h3>
                <div className="flex items-center gap-2">
                  <Badge variant="outline" className="capitalize">{selectedPoint.type}</Badge>
                  <Badge className={getUrgencyColor(selectedPoint.urgency)}>
                    {selectedPoint.urgency} priority
                  </Badge>
                </div>
              </div>
              <Button
                variant="ghost"
                size="icon"
                onClick={() => setSelectedPoint(null)}
              >
                ×
              </Button>
            </div>
            <div className="flex items-center gap-3 text-sm text-gray-600 mb-4">
              <MapPin className="w-4 h-4" />
              <span>{selectedPoint.distance}</span>
            </div>
            <div className="flex gap-2">
              <Button
                className="flex-1 bg-blue-600 hover:bg-blue-700"
                onClick={() => {
                  onVictimClick({
                    id: selectedPoint.id,
                    victimName: selectedPoint.name,
                    needType: selectedPoint.type,
                    urgency: selectedPoint.urgency,
                    distance: selectedPoint.distance,
                    time: 'Just now',
                  });
                }}
              >
                View Details
              </Button>
              <Button variant="outline" className="gap-2">
                <Navigation className="w-4 h-4" />
                Navigate
              </Button>
            </div>
          </Card>
        </div>
      )}

      {/* Legend */}
      <div className="absolute top-20 right-4 bg-white rounded-lg shadow-lg p-3">
        <p className="text-xs text-gray-600 mb-2">Urgency</p>
        <div className="space-y-1">
          <div className="flex items-center gap-2 text-xs">
            <div className="w-3 h-3 bg-red-500 rounded-full"></div>
            <span>High</span>
          </div>
          <div className="flex items-center gap-2 text-xs">
            <div className="w-3 h-3 bg-orange-500 rounded-full"></div>
            <span>Medium</span>
          </div>
          <div className="flex items-center gap-2 text-xs">
            <div className="w-3 h-3 bg-yellow-500 rounded-full"></div>
            <span>Low</span>
          </div>
        </div>
      </div>
    </div>
  );
}

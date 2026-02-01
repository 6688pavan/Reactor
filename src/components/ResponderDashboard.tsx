import React, { useState } from 'react';
import { Card } from './ui/card';
import { Button } from './ui/button';
import { Badge } from './ui/badge';
import { Switch } from './ui/switch';
import {
  MapPin,
  Map,
  MessageSquare,
  GraduationCap,
  User,
  AlertCircle,
  Navigation,
  Phone,
  Clock,
  ChevronRight,
  TrendingUp,
} from 'lucide-react';

interface ResponderDashboardProps {
  onNavigate: (screen: string, data?: any) => void;
}

export function ResponderDashboard({ onNavigate }: ResponderDashboardProps) {
  const [status, setStatus] = useState<'available' | 'busy' | 'offline'>('available');

  const activeMissions = [
    {
      id: 1,
      victimName: 'Sarah Johnson',
      needType: 'Medical',
      urgency: 'high',
      distance: '0.5 km',
      status: 'assigned',
      time: '5 min ago',
    },
    {
      id: 2,
      victimName: 'Michael Chen',
      needType: 'Food',
      urgency: 'medium',
      distance: '1.2 km',
      status: 'en-route',
      time: '12 min ago',
    },
  ];

  const nearbyVictims = [
    {
      id: 3,
      victimName: 'Emma Williams',
      needType: 'Shelter',
      urgency: 'high',
      distance: '0.8 km',
      time: '2 min ago',
    },
    {
      id: 4,
      victimName: 'David Brown',
      needType: 'Water',
      urgency: 'medium',
      distance: '1.5 km',
      time: '8 min ago',
    },
    {
      id: 5,
      victimName: 'Lisa Anderson',
      needType: 'Clothes',
      urgency: 'low',
      distance: '2.1 km',
      time: '15 min ago',
    },
  ];

  const getStatusColor = (currentStatus: string) => {
    switch (currentStatus) {
      case 'available':
        return 'bg-green-500';
      case 'busy':
        return 'bg-yellow-500';
      case 'offline':
        return 'bg-gray-500';
      default:
        return 'bg-gray-500';
    }
  };

  const getUrgencyColor = (urgency: string) => {
    switch (urgency) {
      case 'high':
        return 'bg-red-500 text-white';
      case 'medium':
        return 'bg-orange-500 text-white';
      case 'low':
        return 'bg-yellow-500 text-white';
      default:
        return 'bg-gray-500 text-white';
    }
  };

  const getNeedTypeIcon = (needType: string) => {
    const iconClass = 'w-5 h-5';
    switch (needType) {
      case 'Medical':
        return <AlertCircle className={iconClass} />;
      case 'Food':
        return <Clock className={iconClass} />;
      default:
        return <MapPin className={iconClass} />;
    }
  };

  const toggleStatus = () => {
    const statusOrder: ('available' | 'busy' | 'offline')[] = ['available', 'busy', 'offline'];
    const currentIndex = statusOrder.indexOf(status);
    const nextIndex = (currentIndex + 1) % statusOrder.length;
    setStatus(statusOrder[nextIndex]);
  };

  return (
    <div className="min-h-screen bg-gray-50">
      {/* Header with Status */}
      <div className="bg-gradient-to-r from-blue-600 to-blue-700 text-white p-4 pb-6">
        <div className="flex items-center justify-between mb-6">
          <div>
            <h1 className="mb-1">Reactor Dashboard</h1>
            <p className="text-blue-100 text-sm">Welcome back, Alex</p>
          </div>
          <Button
            variant="ghost"
            size="icon"
            className="text-white hover:bg-blue-500"
            onClick={() => onNavigate('profile')}
          >
            <User className="w-6 h-6" />
          </Button>
        </div>

        {/* Status Toggle */}
        <Card className="p-4 bg-white/10 backdrop-blur border-white/20">
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-3">
              <div className={`w-4 h-4 rounded-full ${getStatusColor(status)} animate-pulse`}></div>
              <div>
                <p className="text-white capitalize">Status: {status}</p>
                <p className="text-xs text-blue-100">Tap to change status</p>
              </div>
            </div>
            <Button
              variant="outline"
              size="sm"
              className="border-white/30 text-white hover:bg-white/20"
              onClick={toggleStatus}
            >
              Change
            </Button>
          </div>
        </Card>
      </div>

      <div className="p-4 space-y-4 -mt-2">
        {/* Stats Cards */}
        <div className="grid grid-cols-3 gap-3">
          <Card className="p-3 text-center">
            <p className="text-blue-600 mb-1">12</p>
            <p className="text-xs text-gray-600">Completed</p>
          </Card>
          <Card className="p-3 text-center">
            <p className="text-orange-600 mb-1">{activeMissions.length}</p>
            <p className="text-xs text-gray-600">Active</p>
          </Card>
          <Card className="p-3 text-center">
            <div className="flex items-center justify-center gap-1 mb-1">
              <TrendingUp className="w-4 h-4 text-green-600" />
              <p className="text-green-600">87%</p>
            </div>
            <p className="text-xs text-gray-600">Rating</p>
          </Card>
        </div>

        {/* Active Missions */}
        <div>
          <div className="flex items-center justify-between mb-3">
            <h2 className="text-gray-900">Active Missions</h2>
            <Badge variant="secondary">{activeMissions.length}</Badge>
          </div>
          <div className="space-y-2">
            {activeMissions.map((mission) => (
              <Card
                key={mission.id}
                className="p-4 cursor-pointer hover:shadow-md transition-shadow"
                onClick={() => onNavigate('victimDetails', mission)}
              >
                <div className="flex items-start justify-between mb-2">
                  <div className="flex items-start gap-3">
                    <div className={`w-2 h-2 rounded-full mt-2 ${mission.urgency === 'high' ? 'bg-red-500' : 'bg-orange-500'}`}></div>
                    <div>
                      <p className="text-gray-900">{mission.victimName}</p>
                      <div className="flex items-center gap-2 mt-1">
                        <Badge variant="outline" className="text-xs">
                          {mission.needType}
                        </Badge>
                        <span className="text-xs text-gray-500">• {mission.distance}</span>
                      </div>
                    </div>
                  </div>
                  <ChevronRight className="w-5 h-5 text-gray-400" />
                </div>
                <div className="flex items-center gap-2 text-xs text-gray-500">
                  <Clock className="w-3 h-3" />
                  <span>{mission.time}</span>
                  <span>•</span>
                  <Badge variant="secondary" className="text-xs capitalize">
                    {mission.status}
                  </Badge>
                </div>
              </Card>
            ))}
          </div>
        </div>

        {/* Nearby Victims */}
        <div>
          <div className="flex items-center justify-between mb-3">
            <h2 className="text-gray-900">Nearby Victims</h2>
            <Button variant="link" className="h-auto p-0" onClick={() => onNavigate('map')}>
              View All
            </Button>
          </div>
          <div className="space-y-2">
            {nearbyVictims.map((victim) => (
              <Card
                key={victim.id}
                className="p-4 cursor-pointer hover:shadow-md transition-shadow"
                onClick={() => onNavigate('victimDetails', victim)}
              >
                <div className="flex items-center justify-between">
                  <div className="flex items-center gap-3">
                    {getNeedTypeIcon(victim.needType)}
                    <div>
                      <p className="text-gray-900">{victim.victimName}</p>
                      <div className="flex items-center gap-2 mt-1">
                        <Badge variant="outline" className="text-xs">
                          {victim.needType}
                        </Badge>
                        <span className="text-xs text-gray-500">• {victim.distance}</span>
                      </div>
                    </div>
                  </div>
                  <div className="text-right">
                    <Badge className={`${getUrgencyColor(victim.urgency)} text-xs`}>
                      {victim.urgency}
                    </Badge>
                    <p className="text-xs text-gray-500 mt-1">{victim.time}</p>
                  </div>
                </div>
              </Card>
            ))}
          </div>
        </div>

        {/* Quick Actions */}
        <div className="grid grid-cols-2 gap-3 pb-24">
          <Button
            variant="outline"
            className="h-auto py-4 flex flex-col items-center gap-2"
            onClick={() => onNavigate('map')}
          >
            <Map className="w-6 h-6 text-blue-600" />
            <span>Map View</span>
          </Button>
          <Button
            variant="outline"
            className="h-auto py-4 flex flex-col items-center gap-2"
            onClick={() => onNavigate('community')}
          >
            <MessageSquare className="w-6 h-6 text-blue-600" />
            <span>Community</span>
          </Button>
          <Button
            variant="outline"
            className="h-auto py-4 flex flex-col items-center gap-2"
            onClick={() => onNavigate('training')}
          >
            <GraduationCap className="w-6 h-6 text-blue-600" />
            <span>Training</span>
          </Button>
          <Button
            variant="outline"
            className="h-auto py-4 flex flex-col items-center gap-2 border-orange-300 bg-orange-50"
            onClick={() => onNavigate('victimMode')}
          >
            <AlertCircle className="w-6 h-6 text-orange-600" />
            <span>Victim Mode</span>
          </Button>
        </div>
      </div>
    </div>
  );
}

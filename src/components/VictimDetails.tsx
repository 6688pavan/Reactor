import React, { useState } from 'react';
import { Card } from './ui/card';
import { Button } from './ui/button';
import { Badge } from './ui/badge';
import {
  ArrowLeft,
  MapPin,
  Phone,
  MessageSquare,
  Navigation,
  Image as ImageIcon,
  Video,
  CheckCircle2,
  Clock,
  AlertCircle,
} from 'lucide-react';
import { ImageWithFallback } from './figma/ImageWithFallback';

interface VictimDetailsProps {
  victim: any;
  onBack: () => void;
}

export function VictimDetails({ victim, onBack }: VictimDetailsProps) {
  const [currentStatus, setCurrentStatus] = useState(victim.status || 'assigned');

  const statusOptions = [
    { value: 'assigned', label: 'Assigned', color: 'bg-blue-500' },
    { value: 'en-route', label: 'En Route', color: 'bg-yellow-500' },
    { value: 'helping', label: 'Helping', color: 'bg-orange-500' },
    { value: 'completed', label: 'Completed', color: 'bg-green-500' },
  ];

  const getStatusIndex = () => {
    return statusOptions.findIndex((s) => s.value === currentStatus);
  };

  const markAsCompleted = () => {
    setCurrentStatus('completed');
    setTimeout(() => {
      onBack();
    }, 1500);
  };

  const nextNearbyVictim = {
    name: 'Robert Taylor',
    needType: 'Food',
    distance: '0.3 km',
  };

  return (
    <div className="min-h-screen bg-gray-50">
      {/* Header */}
      <div className="bg-gradient-to-r from-blue-600 to-blue-700 text-white p-4">
        <div className="flex items-center gap-3 mb-4">
          <Button
            variant="ghost"
            size="icon"
            className="text-white hover:bg-blue-500"
            onClick={onBack}
          >
            <ArrowLeft className="w-5 h-5" />
          </Button>
          <div>
            <h2 className="text-white">Victim Details</h2>
            <p className="text-blue-100 text-sm">Assignment #{victim.id}</p>
          </div>
        </div>

        {/* Status Progress */}
        <div className="bg-white/10 backdrop-blur rounded-lg p-4">
          <p className="text-sm text-blue-100 mb-3">Mission Status</p>
          <div className="flex items-center justify-between">
            {statusOptions.map((status, index) => (
              <React.Fragment key={status.value}>
                <div className="flex flex-col items-center">
                  <div
                    className={`w-8 h-8 rounded-full flex items-center justify-center ${
                      index <= getStatusIndex()
                        ? status.color
                        : 'bg-white/20'
                    } transition-all`}
                  >
                    {index < getStatusIndex() ? (
                      <CheckCircle2 className="w-5 h-5 text-white" />
                    ) : (
                      <span className="text-xs text-white">{index + 1}</span>
                    )}
                  </div>
                  <span className="text-xs mt-1 text-blue-100">{status.label}</span>
                </div>
                {index < statusOptions.length - 1 && (
                  <div
                    className={`flex-1 h-1 mx-1 rounded ${
                      index < getStatusIndex() ? 'bg-white' : 'bg-white/20'
                    }`}
                  />
                )}
              </React.Fragment>
            ))}
          </div>
        </div>
      </div>

      <div className="p-4 space-y-4">
        {/* Victim Info Card */}
        <Card className="p-4">
          <div className="flex items-start justify-between mb-4">
            <div>
              <h3 className="text-gray-900 mb-1">{victim.victimName}</h3>
              <div className="flex items-center gap-2">
                <Badge variant="outline">{victim.needType}</Badge>
                <Badge className="bg-red-500">{victim.urgency || 'High'} Priority</Badge>
              </div>
            </div>
            <div className="text-right">
              <p className="text-sm text-gray-600">Distance</p>
              <p className="text-blue-600">{victim.distance}</p>
            </div>
          </div>

          <div className="space-y-3">
            <div className="flex items-center gap-3 text-sm text-gray-600">
              <Clock className="w-4 h-4" />
              <span>Requested {victim.time}</span>
            </div>
            <div className="flex items-center gap-3 text-sm text-gray-600">
              <MapPin className="w-4 h-4" />
              <span>123 Flood Zone St, District 5</span>
            </div>
          </div>

          {/* Contact Buttons */}
          <div className="grid grid-cols-2 gap-2 mt-4 pt-4 border-t">
            <Button variant="outline" className="gap-2">
              <Phone className="w-4 h-4" />
              Call
            </Button>
            <Button variant="outline" className="gap-2">
              <MessageSquare className="w-4 h-4" />
              Message
            </Button>
          </div>
        </Card>

        {/* Map Preview */}
        <Card className="p-0 overflow-hidden">
          <div className="relative">
            <div className="aspect-video bg-gradient-to-br from-blue-100 via-green-50 to-blue-50 relative">
              {/* Simplified map representation */}
              <div className="absolute inset-0 flex items-center justify-center">
                <div className="relative w-full h-full">
                  {/* Route line */}
                  <svg className="absolute inset-0 w-full h-full">
                    <path
                      d="M 50 180 Q 150 100, 250 80"
                      stroke="#3B82F6"
                      strokeWidth="3"
                      strokeDasharray="8,4"
                      fill="none"
                    />
                  </svg>
                  {/* Responder location */}
                  <div className="absolute bottom-8 left-8 w-8 h-8 bg-green-500 rounded-full border-4 border-white shadow-lg flex items-center justify-center">
                    <Navigation className="w-4 h-4 text-white" />
                  </div>
                  {/* Victim location */}
                  <div className="absolute top-8 right-8 w-8 h-8 bg-red-500 rounded-full border-4 border-white shadow-lg flex items-center justify-center animate-ping"></div>
                  <div className="absolute top-8 right-8 w-8 h-8 bg-red-500 rounded-full border-4 border-white shadow-lg flex items-center justify-center">
                    <MapPin className="w-4 h-4 text-white" />
                  </div>
                </div>
              </div>
            </div>
            <div className="p-4 bg-white border-t">
              <div className="flex items-center justify-between">
                <div>
                  <p className="text-sm text-gray-600">Estimated Time</p>
                  <p className="text-gray-900">~8 minutes</p>
                </div>
                <Button className="bg-blue-600 hover:bg-blue-700 gap-2">
                  <Navigation className="w-4 h-4" />
                  Start Navigation
                </Button>
              </div>
            </div>
          </div>
        </Card>

        {/* Media Attachments */}
        <Card className="p-4">
          <h3 className="text-gray-900 mb-3">Submitted Media</h3>
          <div className="grid grid-cols-3 gap-2">
            <div className="aspect-square bg-gray-100 rounded-lg overflow-hidden relative cursor-pointer hover:opacity-80 transition-opacity">
              <ImageWithFallback
                src="https://images.unsplash.com/photo-1547683905-f686c993aae5?w=400"
                alt="Flood damage"
                className="w-full h-full object-cover"
              />
              <div className="absolute top-2 right-2 bg-white/90 rounded-full p-1">
                <ImageIcon className="w-3 h-3" />
              </div>
            </div>
            <div className="aspect-square bg-gray-100 rounded-lg overflow-hidden relative cursor-pointer hover:opacity-80 transition-opacity">
              <ImageWithFallback
                src="https://images.unsplash.com/photo-1547683905-34714e0bf940?w=400"
                alt="Flood damage 2"
                className="w-full h-full object-cover"
              />
              <div className="absolute top-2 right-2 bg-white/90 rounded-full p-1">
                <ImageIcon className="w-3 h-3" />
              </div>
            </div>
            <div className="aspect-square bg-blue-100 rounded-lg flex items-center justify-center cursor-pointer hover:bg-blue-200 transition-colors">
              <div className="text-center">
                <Video className="w-6 h-6 text-blue-600 mx-auto mb-1" />
                <p className="text-xs text-blue-600">Video</p>
              </div>
            </div>
          </div>
        </Card>

        {/* AI Recommendation */}
        {currentStatus === 'helping' && (
          <Card className="p-4 border-blue-200 bg-blue-50">
            <div className="flex items-start gap-3">
              <div className="bg-blue-600 rounded-full p-2">
                <AlertCircle className="w-5 h-5 text-white" />
              </div>
              <div className="flex-1">
                <p className="text-gray-900 mb-1">AI Recommendation</p>
                <p className="text-sm text-gray-600 mb-3">
                  After completing this mission, there's another victim nearby who needs {nextNearbyVictim.needType.toLowerCase()} assistance.
                </p>
                <div className="flex items-center justify-between text-sm">
                  <div>
                    <p className="text-gray-900">{nextNearbyVictim.name}</p>
                    <p className="text-gray-600">{nextNearbyVictim.distance} away</p>
                  </div>
                  <Button size="sm" variant="outline">
                    View Details
                  </Button>
                </div>
              </div>
            </div>
          </Card>
        )}

        {/* Action Buttons */}
        <div className="space-y-2 pb-6">
          {currentStatus !== 'completed' && (
            <>
              {currentStatus === 'assigned' && (
                <Button
                  className="w-full bg-blue-600 hover:bg-blue-700"
                  onClick={() => setCurrentStatus('en-route')}
                >
                  Mark as En Route
                </Button>
              )}
              {currentStatus === 'en-route' && (
                <Button
                  className="w-full bg-orange-600 hover:bg-orange-700"
                  onClick={() => setCurrentStatus('helping')}
                >
                  Mark as Helping
                </Button>
              )}
              {currentStatus === 'helping' && (
                <Button
                  className="w-full bg-green-600 hover:bg-green-700"
                  onClick={markAsCompleted}
                >
                  <CheckCircle2 className="w-4 h-4 mr-2" />
                  Mark as Completed
                </Button>
              )}
              <Button variant="outline" className="w-full">
                Report Issue
              </Button>
            </>
          )}
          {currentStatus === 'completed' && (
            <div className="text-center py-4">
              <CheckCircle2 className="w-12 h-12 text-green-600 mx-auto mb-2" />
              <p className="text-green-600">Mission Completed!</p>
              <p className="text-sm text-gray-600 mt-1">Great job helping {victim.victimName}</p>
            </div>
          )}
        </div>
      </div>
    </div>
  );
}

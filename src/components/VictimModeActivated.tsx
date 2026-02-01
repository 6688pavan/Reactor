import React from 'react';
import { Card } from './ui/card';
import { Button } from './ui/button';
import { Badge } from './ui/badge';
import {
  AlertCircle,
  Shield,
  MessageSquare,
  MapPin,
  ArrowRight,
  Info,
} from 'lucide-react';

interface VictimModeActivatedProps {
  onContinue: () => void;
  onBackToResponder: () => void;
}

export function VictimModeActivated({ onContinue, onBackToResponder }: VictimModeActivatedProps) {
  return (
    <div className="min-h-screen bg-gradient-to-b from-orange-50 to-white p-4 flex flex-col items-center justify-center">
      <div className="max-w-md w-full">
        {/* Icon */}
        <div className="text-center mb-8">
          <div className="inline-flex items-center justify-center w-20 h-20 bg-orange-100 rounded-full mb-4">
            <AlertCircle className="w-10 h-10 text-orange-600" />
          </div>
          <h1 className="text-gray-900 mb-2">Victim Mode Activated</h1>
          <p className="text-gray-600">
            You're now in Citizen/Victim mode and can request assistance
          </p>
        </div>

        {/* Info Card */}
        <Card className="p-5 mb-6 border-orange-200 bg-orange-50">
          <div className="flex items-start gap-3 mb-4">
            <Info className="w-5 h-5 text-orange-600 mt-0.5 flex-shrink-0" />
            <div>
              <p className="text-gray-900 mb-2">What happens next?</p>
              <ul className="text-sm text-gray-700 space-y-2">
                <li className="flex items-start gap-2">
                  <span className="text-orange-600 mt-0.5">•</span>
                  <span>Your reactor duties are paused</span>
                </li>
                <li className="flex items-start gap-2">
                  <span className="text-orange-600 mt-0.5">•</span>
                  <span>You can submit SOS requests for help</span>
                </li>
                <li className="flex items-start gap-2">
                  <span className="text-orange-600 mt-0.5">•</span>
                  <span>Chat with AI for guidance</span>
                </li>
                <li className="flex items-start gap-2">
                  <span className="text-orange-600 mt-0.5">•</span>
                  <span>All your reactor activity is saved</span>
                </li>
              </ul>
            </div>
          </div>
        </Card>

        {/* Available Features */}
        <div className="mb-6">
          <p className="text-sm text-gray-600 mb-3">Available features in Victim Mode:</p>
          <div className="grid grid-cols-2 gap-3">
            <Card className="p-4 text-center">
              <MessageSquare className="w-6 h-6 text-blue-600 mx-auto mb-2" />
              <p className="text-sm text-gray-900">AI Chat</p>
              <p className="text-xs text-gray-600">Get help</p>
            </Card>
            <Card className="p-4 text-center">
              <AlertCircle className="w-6 h-6 text-red-600 mx-auto mb-2" />
              <p className="text-sm text-gray-900">SOS Alert</p>
              <p className="text-xs text-gray-600">Request aid</p>
            </Card>
            <Card className="p-4 text-center">
              <MapPin className="w-6 h-6 text-green-600 mx-auto mb-2" />
              <p className="text-sm text-gray-900">Location</p>
              <p className="text-xs text-gray-600">Share position</p>
            </Card>
            <Card className="p-4 text-center">
              <Shield className="w-6 h-6 text-purple-600 mx-auto mb-2" />
              <p className="text-sm text-gray-900">Safety Tips</p>
              <p className="text-xs text-gray-600">Stay safe</p>
            </Card>
          </div>
        </div>

        {/* Responder Badge */}
        <Card className="p-4 mb-6 bg-blue-50 border-blue-200">
          <div className="flex items-center gap-3">
            <div className="bg-blue-600 rounded-full p-2">
              <Shield className="w-5 h-5 text-white" />
            </div>
            <div className="flex-1">
              <p className="text-sm text-gray-900 mb-1">Return to Reactor Mode</p>
              <p className="text-xs text-gray-600">
                Switch back anytime from the profile menu
              </p>
            </div>
          </div>
        </Card>

        {/* Action Buttons */}
        <div className="space-y-3">
          <Button 
            className="w-full bg-orange-600 hover:bg-orange-700 gap-2"
            onClick={onContinue}
          >
            Continue to Victim Mode
            <ArrowRight className="w-4 h-4" />
          </Button>
          <Button 
            variant="outline" 
            className="w-full"
            onClick={onBackToResponder}
          >
            Back to Reactor Dashboard
          </Button>
        </div>

        {/* Note */}
        <p className="text-xs text-gray-500 text-center mt-6">
          Your reactor profile and progress will be preserved
        </p>
      </div>
    </div>
  );
}

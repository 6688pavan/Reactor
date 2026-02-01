import React from 'react';
import { Users, Shield, Building2, ArrowRight } from 'lucide-react';
import { Button } from './ui/button';

interface ChooseRoleScreenProps {
  onRoleSelect: (role: 'citizen' | 'reactor' | 'corporate') => void;
}

export default function ChooseRoleScreen({ onRoleSelect }: ChooseRoleScreenProps) {
  return (
    <div className="min-h-screen bg-gradient-to-b from-blue-50 to-white flex flex-col p-6">
      {/* Header */}
      <div className="text-center mt-8 mb-12">
        <h1 className="text-gray-900 text-2xl mb-3">Choose Your Role</h1>
        <p className="text-gray-600">Select how you'll use Reactor</p>
      </div>

      {/* Role Cards */}
      <div className="space-y-4 flex-1">
        {/* Citizen Card */}
        <button
          onClick={() => onRoleSelect('citizen')}
          className="w-full bg-white rounded-2xl shadow-lg p-6 border-2 border-transparent hover:border-blue-500 transition-all active:scale-98"
        >
          <div className="flex items-start gap-4">
            <div className="bg-blue-100 rounded-full p-4 flex-shrink-0">
              <Users className="w-8 h-8 text-blue-600" />
            </div>
            <div className="flex-1 text-left">
              <h3 className="text-gray-900 text-lg mb-2">Citizen</h3>
              <p className="text-gray-600 text-sm mb-3">
                Stay informed with flood alerts, request help during emergencies, and connect with your community.
              </p>
              <div className="flex items-center text-blue-600 text-sm gap-1">
                <span>Get Started</span>
                <ArrowRight className="w-4 h-4" />
              </div>
            </div>
          </div>
        </button>

        {/* Reactor Card */}
        <button
          onClick={() => onRoleSelect('reactor')}
          className="w-full bg-white rounded-2xl shadow-lg p-6 border-2 border-transparent hover:border-orange-500 transition-all active:scale-98"
        >
          <div className="flex items-start gap-4">
            <div className="bg-orange-100 rounded-full p-4 flex-shrink-0">
              <Shield className="w-8 h-8 text-orange-600" />
            </div>
            <div className="flex-1 text-left">
              <h3 className="text-gray-900 text-lg mb-2">Reactor</h3>
              <p className="text-gray-600 text-sm mb-3">
                Help citizens in need, coordinate rescue operations, and provide emergency assistance during floods.
              </p>
              <div className="flex items-center text-orange-600 text-sm gap-1">
                <span>Get Started</span>
                <ArrowRight className="w-4 h-4" />
              </div>
            </div>
          </div>
        </button>

        {/* Corporate Partner Card */}
        <button
          onClick={() => onRoleSelect('corporate')}
          className="w-full bg-white rounded-2xl shadow-lg p-6 border-2 border-transparent hover:border-green-500 transition-all active:scale-98"
        >
          <div className="flex items-start gap-4">
            <div className="bg-green-100 rounded-full p-4 flex-shrink-0">
              <Building2 className="w-8 h-8 text-green-600" />
            </div>
            <div className="flex-1 text-left">
              <h3 className="text-gray-900 text-lg mb-2">Corporate Partner</h3>
              <p className="text-gray-600 text-sm mb-3">
                Support flood relief efforts, provide resources, and coordinate corporate social responsibility initiatives.
              </p>
              <div className="flex items-center text-green-600 text-sm gap-1">
                <span>Get Started</span>
                <ArrowRight className="w-4 h-4" />
              </div>
            </div>
          </div>
        </button>
      </div>

      {/* Footer Note */}
      <div className="mt-8 text-center">
        <p className="text-gray-500 text-sm">
          You can change your role later in settings
        </p>
      </div>
    </div>
  );
}

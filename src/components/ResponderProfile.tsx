import React, { useState } from 'react';
import { Card } from './ui/card';
import { Button } from './ui/button';
import { Badge } from './ui/badge';
import { Switch } from './ui/switch';
import { Label } from './ui/label';
import { Separator } from './ui/separator';
import {
  ArrowLeft,
  User,
  Shield,
  Award,
  MapPin,
  Phone,
  Mail,
  Bell,
  Moon,
  Globe,
  LogOut,
  AlertCircle,
  CheckCircle2,
  Edit,
} from 'lucide-react';
import { Avatar, AvatarFallback } from './ui/avatar';
import {
  AlertDialog,
  AlertDialogAction,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogTitle,
  AlertDialogTrigger,
} from './ui/alert-dialog';

interface ResponderProfileProps {
  onBack: () => void;
  onActivateVictimMode: () => void;
}

export function ResponderProfile({ onBack, onActivateVictimMode }: ResponderProfileProps) {
  const [notificationsEnabled, setNotificationsEnabled] = useState(true);
  const [darkMode, setDarkMode] = useState(false);

  const responderInfo = {
    name: 'Alex Martinez',
    phone: '+1 (555) 123-4567',
    email: 'alex.martinez@example.com',
    verificationStatus: 'verified',
    affiliation: 'CSR Employee',
    skillLevel: 'Advanced',
    responderTypes: ['Food', 'Medical', 'Shelter'],
    operationalArea: 'District 5 & 6',
    joinedDate: 'Jan 15, 2025',
  };

  const stats = [
    { label: 'Missions', value: '32', icon: CheckCircle2, color: 'text-blue-600' },
    { label: 'Points', value: '950', icon: Award, color: 'text-yellow-600' },
    { label: 'Rating', value: '4.8', icon: Shield, color: 'text-green-600' },
  ];

  return (
    <div className="min-h-screen bg-gray-50">
      {/* Header */}
      <div className="bg-gradient-to-r from-blue-600 to-blue-700 text-white p-4 pb-24">
        <div className="flex items-center justify-between mb-6">
          <Button
            variant="ghost"
            size="icon"
            className="text-white hover:bg-blue-500"
            onClick={onBack}
          >
            <ArrowLeft className="w-5 h-5" />
          </Button>
          <h2 className="text-white">Profile</h2>
          <Button variant="ghost" size="icon" className="text-white hover:bg-blue-500">
            <Edit className="w-5 h-5" />
          </Button>
        </div>

        {/* Profile Info */}
        <div className="text-center">
          <Avatar className="w-24 h-24 mx-auto mb-4 border-4 border-white">
            <AvatarFallback className="bg-blue-800 text-white text-2xl">
              AM
            </AvatarFallback>
          </Avatar>
          <h3 className="text-white mb-1">{responderInfo.name}</h3>
          <div className="flex items-center justify-center gap-2 mb-3">
            <Badge className="bg-green-500 hover:bg-green-600">
              <CheckCircle2 className="w-3 h-3 mr-1" />
              Verified Reactor
            </Badge>
          </div>
          <p className="text-blue-100 text-sm">Member since {responderInfo.joinedDate}</p>
        </div>
      </div>

      <div className="px-4 -mt-16 pb-6">
        {/* Stats Cards */}
        <div className="grid grid-cols-3 gap-3 mb-6">
          {stats.map((stat, index) => {
            const Icon = stat.icon;
            return (
              <Card key={index} className="p-4 text-center">
                <Icon className={`w-6 h-6 ${stat.color} mx-auto mb-2`} />
                <p className={`${stat.color} mb-1`}>{stat.value}</p>
                <p className="text-xs text-gray-600">{stat.label}</p>
              </Card>
            );
          })}
        </div>

        {/* Responder Details */}
        <Card className="p-4 mb-4">
          <h3 className="text-gray-900 mb-4">Reactor Information</h3>
          <div className="space-y-4">
            <div className="flex items-start gap-3">
              <Shield className="w-5 h-5 text-gray-400 mt-0.5" />
              <div className="flex-1">
                <p className="text-sm text-gray-600">Affiliation</p>
                <p className="text-gray-900">{responderInfo.affiliation}</p>
              </div>
            </div>
            <Separator />
            <div className="flex items-start gap-3">
              <Award className="w-5 h-5 text-gray-400 mt-0.5" />
              <div className="flex-1">
                <p className="text-sm text-gray-600">Skill Level</p>
                <Badge variant="secondary">{responderInfo.skillLevel}</Badge>
              </div>
            </div>
            <Separator />
            <div className="flex items-start gap-3">
              <User className="w-5 h-5 text-gray-400 mt-0.5" />
              <div className="flex-1">
                <p className="text-sm text-gray-600 mb-2">Reactor Types</p>
                <div className="flex flex-wrap gap-2">
                  {responderInfo.responderTypes.map((type) => (
                    <Badge key={type} variant="outline">
                      {type}
                    </Badge>
                  ))}
                </div>
              </div>
            </div>
            <Separator />
            <div className="flex items-start gap-3">
              <MapPin className="w-5 h-5 text-gray-400 mt-0.5" />
              <div className="flex-1">
                <p className="text-sm text-gray-600">Operational Area</p>
                <p className="text-gray-900">{responderInfo.operationalArea}</p>
              </div>
            </div>
          </div>
        </Card>

        {/* Contact Information */}
        <Card className="p-4 mb-4">
          <h3 className="text-gray-900 mb-4">Contact Information</h3>
          <div className="space-y-4">
            <div className="flex items-center gap-3">
              <Phone className="w-5 h-5 text-gray-400" />
              <div className="flex-1">
                <p className="text-sm text-gray-600">Phone</p>
                <p className="text-gray-900">{responderInfo.phone}</p>
              </div>
            </div>
            <Separator />
            <div className="flex items-center gap-3">
              <Mail className="w-5 h-5 text-gray-400" />
              <div className="flex-1">
                <p className="text-sm text-gray-600">Email</p>
                <p className="text-gray-900">{responderInfo.email}</p>
              </div>
            </div>
          </div>
        </Card>

        {/* Victim Mode Toggle */}
        <Card className="p-4 mb-4 border-orange-200 bg-orange-50">
          <div className="flex items-start gap-3 mb-3">
            <div className="bg-orange-600 rounded-full p-2">
              <AlertCircle className="w-5 h-5 text-white" />
            </div>
            <div className="flex-1">
              <h3 className="text-gray-900 mb-1">Victim Mode</h3>
              <p className="text-sm text-gray-600">
                Activate this mode if you need assistance during a flood emergency
              </p>
            </div>
          </div>
          <AlertDialog>
            <AlertDialogTrigger asChild>
              <Button variant="outline" className="w-full border-orange-300 hover:bg-orange-100">
                Activate Victim Mode
              </Button>
            </AlertDialogTrigger>
            <AlertDialogContent>
              <AlertDialogHeader>
                <AlertDialogTitle>Activate Victim Mode?</AlertDialogTitle>
                <AlertDialogDescription>
                  This will temporarily switch you to the Citizen/Victim interface where you can request help. Your reactor activities will be paused. You can switch back anytime.
                </AlertDialogDescription>
              </AlertDialogHeader>
              <AlertDialogFooter>
                <AlertDialogCancel>Cancel</AlertDialogCancel>
                <AlertDialogAction onClick={onActivateVictimMode} className="bg-orange-600 hover:bg-orange-700">
                  Activate
                </AlertDialogAction>
              </AlertDialogFooter>
            </AlertDialogContent>
          </AlertDialog>
        </Card>

        {/* Settings */}
        <Card className="p-4 mb-4">
          <h3 className="text-gray-900 mb-4">Settings</h3>
          <div className="space-y-4">
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-3">
                <Bell className="w-5 h-5 text-gray-400" />
                <div>
                  <Label htmlFor="notifications">Notifications</Label>
                  <p className="text-xs text-gray-600">Receive SOS alerts</p>
                </div>
              </div>
              <Switch
                id="notifications"
                checked={notificationsEnabled}
                onCheckedChange={setNotificationsEnabled}
              />
            </div>
            <Separator />
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-3">
                <Moon className="w-5 h-5 text-gray-400" />
                <div>
                  <Label htmlFor="darkMode">Dark Mode</Label>
                  <p className="text-xs text-gray-600">Change app theme</p>
                </div>
              </div>
              <Switch
                id="darkMode"
                checked={darkMode}
                onCheckedChange={setDarkMode}
              />
            </div>
            <Separator />
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-3">
                <Globe className="w-5 h-5 text-gray-400" />
                <div>
                  <Label>Language</Label>
                  <p className="text-xs text-gray-600">English (US)</p>
                </div>
              </div>
              <Button variant="ghost" size="sm">
                Change
              </Button>
            </div>
          </div>
        </Card>

        {/* Logout */}
        <Button variant="outline" className="w-full text-red-600 hover:text-red-700 hover:bg-red-50">
          <LogOut className="w-4 h-4 mr-2" />
          Logout
        </Button>
      </div>
    </div>
  );
}

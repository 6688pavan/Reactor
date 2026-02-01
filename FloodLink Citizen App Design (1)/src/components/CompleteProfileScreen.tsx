import React, { useState } from 'react';
import { ArrowLeft, User, Phone, MapPin, Download, Users, CheckCircle } from 'lucide-react';
import { Button } from './ui/button';
import { Input } from './ui/input';
import { Label } from './ui/label';
import { Switch } from './ui/switch';

interface CompleteProfileScreenProps {
  onComplete: (profile: any) => void;
}

export default function CompleteProfileScreen({ onComplete }: CompleteProfileScreenProps) {
  const [fullName, setFullName] = useState('');
  const [phone, setPhone] = useState('');
  const [otp, setOtp] = useState('');
  const [otpSent, setOtpSent] = useState(false);
  const [homeAddress, setHomeAddress] = useState('');
  const [officeAddress, setOfficeAddress] = useState('');
  const [offlineMap, setOfflineMap] = useState(false);
  const [volunteer, setVolunteer] = useState(false);

  const handleSendOTP = () => {
    setOtpSent(true);
  };

  const handleComplete = (e: React.FormEvent) => {
    e.preventDefault();
    onComplete({
      fullName,
      phone,
      homeAddress,
      officeAddress,
      offlineMap,
      volunteer
    });
  };

  return (
    <div className="min-h-screen bg-gradient-to-b from-blue-50 to-white flex flex-col">
      {/* Header */}
      <div className="bg-gradient-to-r from-blue-600 to-blue-700 pt-12 pb-16 px-6 rounded-b-3xl shadow-lg">
        <h2 className="text-white text-2xl mb-2">Complete Your Profile</h2>
        <p className="text-blue-100">Help us keep you safe during emergencies</p>
        
        {/* Progress */}
        <div className="mt-6 flex items-center gap-2">
          <div className="h-2 flex-1 bg-blue-500 rounded-full" />
          <div className="h-2 flex-1 bg-blue-500 rounded-full" />
          <div className="h-2 flex-1 bg-white/30 rounded-full" />
        </div>
      </div>

      {/* Form Container */}
      <div className="flex-1 px-6 -mt-8 pb-8 overflow-y-auto">
        <div className="bg-white rounded-2xl shadow-xl p-6">
          <form onSubmit={handleComplete} className="space-y-5">
            {/* Full Name */}
            <div className="space-y-2">
              <Label htmlFor="fullName" className="text-gray-700">Full Name</Label>
              <div className="relative">
                <User className="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
                <Input
                  id="fullName"
                  type="text"
                  placeholder="Enter your full name"
                  value={fullName}
                  onChange={(e) => setFullName(e.target.value)}
                  className="pl-10 h-12 border-gray-300"
                />
              </div>
            </div>

            {/* Phone Verification */}
            <div className="space-y-2">
              <Label htmlFor="phone" className="text-gray-700">Phone Number</Label>
              <div className="relative">
                <Phone className="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
                <Input
                  id="phone"
                  type="tel"
                  placeholder="+1 (555) 000-0000"
                  value={phone}
                  onChange={(e) => setPhone(e.target.value)}
                  className="pl-10 h-12 border-gray-300"
                />
              </div>
              {!otpSent ? (
                <Button
                  type="button"
                  variant="outline"
                  size="sm"
                  onClick={handleSendOTP}
                  className="text-blue-600"
                >
                  Send OTP
                </Button>
              ) : (
                <div className="space-y-2">
                  <div className="flex items-center gap-2 text-green-600 text-sm">
                    <CheckCircle className="w-4 h-4" />
                    <span>OTP sent to your phone</span>
                  </div>
                  <Input
                    type="text"
                    placeholder="Enter 6-digit OTP"
                    value={otp}
                    onChange={(e) => setOtp(e.target.value)}
                    className="h-10 border-gray-300"
                    maxLength={6}
                  />
                </div>
              )}
            </div>

            {/* Home Address */}
            <div className="space-y-2">
              <Label htmlFor="homeAddress" className="text-gray-700">Home Address</Label>
              <div className="relative">
                <MapPin className="absolute left-3 top-3 w-5 h-5 text-gray-400" />
                <textarea
                  id="homeAddress"
                  placeholder="Enter your home address"
                  value={homeAddress}
                  onChange={(e) => setHomeAddress(e.target.value)}
                  className="w-full pl-10 p-3 border border-gray-300 rounded-lg resize-none h-20"
                />
              </div>
              <Button
                type="button"
                variant="ghost"
                size="sm"
                className="text-blue-600 gap-2"
              >
                <MapPin className="w-4 h-4" />
                Pin on Map
              </Button>
            </div>

            {/* Office Address */}
            <div className="space-y-2">
              <Label htmlFor="officeAddress" className="text-gray-700">Office Address (Optional)</Label>
              <div className="relative">
                <MapPin className="absolute left-3 top-3 w-5 h-5 text-gray-400" />
                <textarea
                  id="officeAddress"
                  placeholder="Enter your office address"
                  value={officeAddress}
                  onChange={(e) => setOfficeAddress(e.target.value)}
                  className="w-full pl-10 p-3 border border-gray-300 rounded-lg resize-none h-20"
                />
              </div>
            </div>

            {/* Offline Maps */}
            <div className="flex items-center justify-between p-4 bg-blue-50 rounded-lg">
              <div className="flex items-start gap-3">
                <Download className="w-5 h-5 text-blue-600 mt-0.5" />
                <div>
                  <p className="text-gray-900">Enable Offline Maps</p>
                  <p className="text-gray-600 text-sm">Download maps for offline access</p>
                </div>
              </div>
              <Switch checked={offlineMap} onCheckedChange={setOfflineMap} />
            </div>

            {/* Volunteer */}
            <div className="flex items-center justify-between p-4 bg-green-50 rounded-lg">
              <div className="flex items-start gap-3">
                <Users className="w-5 h-5 text-green-600 mt-0.5" />
                <div>
                  <p className="text-gray-900">Volunteer for Training</p>
                  <p className="text-gray-600 text-sm">Get notified about community drills</p>
                </div>
              </div>
              <Switch checked={volunteer} onCheckedChange={setVolunteer} />
            </div>

            {/* Submit Button */}
            <Button 
              type="submit" 
              className="w-full h-12 bg-blue-600 hover:bg-blue-700 text-white mt-6"
            >
              Complete Profile
            </Button>
          </form>
        </div>
      </div>
    </div>
  );
}

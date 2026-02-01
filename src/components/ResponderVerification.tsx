import React, { useState } from 'react';
import { Card } from './ui/card';
import { Input } from './ui/input';
import { Label } from './ui/label';
import { Button } from './ui/button';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from './ui/select';
import { Badge } from './ui/badge';
import { Shield, Upload, MapPin, CheckCircle2 } from 'lucide-react';

interface ResponderVerificationProps {
  onVerificationComplete: () => void;
}

export function ResponderVerification({ onVerificationComplete }: ResponderVerificationProps) {
  const [step, setStep] = useState(1);
  const [formData, setFormData] = useState({
    fullName: '',
    phone: '',
    otp: '',
    idProof: null as File | null,
    affiliation: '',
    skillLevel: '',
    responderTypes: [] as string[],
    operationalArea: '',
  });
  const [submitting, setSubmitting] = useState(false);

  const responderTypeOptions = ['Food', 'Shelter', 'Water', 'Medical', 'Clothes'];

  const toggleResponderType = (type: string) => {
    setFormData(prev => ({
      ...prev,
      responderTypes: prev.responderTypes.includes(type)
        ? prev.responderTypes.filter(t => t !== type)
        : [...prev.responderTypes, type]
    }));
  };

  const handleSubmit = () => {
    setSubmitting(true);
    // Simulate verification process
    setTimeout(() => {
      onVerificationComplete();
    }, 2000);
  };

  return (
    <div className="min-h-screen bg-gradient-to-b from-blue-50 to-white p-4">
      <div className="max-w-md mx-auto pt-8">
        {/* Header */}
        <div className="text-center mb-8">
          <div className="flex items-center justify-center mb-4">
            <div className="bg-blue-600 rounded-full p-3">
              <Shield className="w-8 h-8 text-white" />
            </div>
          </div>
          <h1 className="text-blue-900 mb-2">Reactor Verification</h1>
          <p className="text-gray-600">Complete your profile to start helping</p>
        </div>

        {/* Progress Steps */}
        <div className="flex items-center justify-between mb-8">
          {[1, 2, 3].map((num) => (
            <React.Fragment key={num}>
              <div className={`flex flex-col items-center ${step >= num ? 'text-blue-600' : 'text-gray-400'}`}>
                <div className={`w-10 h-10 rounded-full flex items-center justify-center border-2 ${step >= num ? 'border-blue-600 bg-blue-600 text-white' : 'border-gray-300'}`}>
                  {step > num ? <CheckCircle2 className="w-6 h-6" /> : num}
                </div>
                <span className="text-xs mt-1">{num === 1 ? 'Identity' : num === 2 ? 'Skills' : 'Location'}</span>
              </div>
              {num < 3 && <div className={`flex-1 h-0.5 mx-2 ${step > num ? 'bg-blue-600' : 'bg-gray-300'}`} />}
            </React.Fragment>
          ))}
        </div>

        {/* Form */}
        <Card className="p-6">
          {step === 1 && (
            <div className="space-y-4">
              <div>
                <Label htmlFor="fullName">Full Name *</Label>
                <Input
                  id="fullName"
                  value={formData.fullName}
                  onChange={(e) => setFormData({ ...formData, fullName: e.target.value })}
                  placeholder="Enter your full name"
                />
              </div>

              <div>
                <Label htmlFor="phone">Phone Number *</Label>
                <Input
                  id="phone"
                  type="tel"
                  value={formData.phone}
                  onChange={(e) => setFormData({ ...formData, phone: e.target.value })}
                  placeholder="+1 (555) 000-0000"
                />
              </div>

              <div>
                <Label htmlFor="otp">OTP Verification *</Label>
                <Input
                  id="otp"
                  value={formData.otp}
                  onChange={(e) => setFormData({ ...formData, otp: e.target.value })}
                  placeholder="Enter 6-digit OTP"
                  maxLength={6}
                />
                <Button variant="link" className="px-0 h-auto mt-1">
                  Resend OTP
                </Button>
              </div>

              <div>
                <Label htmlFor="idProof">ID Proof Upload *</Label>
                <div className="mt-2 border-2 border-dashed border-gray-300 rounded-lg p-6 text-center hover:border-blue-400 transition-colors cursor-pointer">
                  <Upload className="w-8 h-8 text-gray-400 mx-auto mb-2" />
                  <p className="text-gray-600">Click to upload ID proof</p>
                  <p className="text-xs text-gray-500 mt-1">Driver's license, passport, or government ID</p>
                  <input
                    type="file"
                    id="idProof"
                    className="hidden"
                    accept="image/*,.pdf"
                    onChange={(e) => setFormData({ ...formData, idProof: e.target.files?.[0] || null })}
                  />
                </div>
              </div>

              <Button className="w-full bg-blue-600 hover:bg-blue-700" onClick={() => setStep(2)}>
                Continue
              </Button>
            </div>
          )}

          {step === 2 && (
            <div className="space-y-4">
              <div>
                <Label htmlFor="affiliation">Affiliation *</Label>
                <Select value={formData.affiliation} onValueChange={(value) => setFormData({ ...formData, affiliation: value })}>
                  <SelectTrigger>
                    <SelectValue placeholder="Select your affiliation" />
                  </SelectTrigger>
                  <SelectContent>
                    <SelectItem value="csr">CSR Employee</SelectItem>
                    <SelectItem value="volunteer">Volunteer</SelectItem>
                    <SelectItem value="public">Public Applicant</SelectItem>
                  </SelectContent>
                </Select>
              </div>

              <div>
                <Label htmlFor="skillLevel">Skill Level *</Label>
                <Select value={formData.skillLevel} onValueChange={(value) => setFormData({ ...formData, skillLevel: value })}>
                  <SelectTrigger>
                    <SelectValue placeholder="Select your skill level" />
                  </SelectTrigger>
                  <SelectContent>
                    <SelectItem value="basic">Basic</SelectItem>
                    <SelectItem value="intermediate">Intermediate</SelectItem>
                    <SelectItem value="advanced">Advanced</SelectItem>
                  </SelectContent>
                </Select>
              </div>

              <div>
                <Label>Reactor Type * (Select all that apply)</Label>
                <div className="flex flex-wrap gap-2 mt-2">
                  {responderTypeOptions.map((type) => (
                    <Badge
                      key={type}
                      variant={formData.responderTypes.includes(type) ? 'default' : 'outline'}
                      className={`cursor-pointer px-4 py-2 ${
                        formData.responderTypes.includes(type)
                          ? 'bg-blue-600 hover:bg-blue-700'
                          : 'hover:bg-gray-100'
                      }`}
                      onClick={() => toggleResponderType(type)}
                    >
                      {type}
                    </Badge>
                  ))}
                </div>
              </div>

              <div className="flex gap-2">
                <Button variant="outline" className="flex-1" onClick={() => setStep(1)}>
                  Back
                </Button>
                <Button className="flex-1 bg-blue-600 hover:bg-blue-700" onClick={() => setStep(3)}>
                  Continue
                </Button>
              </div>
            </div>
          )}

          {step === 3 && (
            <div className="space-y-4">
              <div>
                <Label htmlFor="operationalArea">Operational Area *</Label>
                <div className="mt-2 bg-gray-100 rounded-lg p-4 aspect-video flex items-center justify-center relative overflow-hidden">
                  <div className="absolute inset-0 bg-gradient-to-br from-blue-100 to-green-100 opacity-50"></div>
                  <div className="relative z-10 text-center">
                    <MapPin className="w-12 h-12 text-blue-600 mx-auto mb-2" />
                    <p className="text-gray-700">Select your operational area</p>
                    <Button variant="link" className="mt-2">
                      Open Map Selector
                    </Button>
                  </div>
                </div>
                <p className="text-xs text-gray-500 mt-2">
                  Select the geographic area where you can respond to emergencies
                </p>
              </div>

              {!submitting ? (
                <div className="flex gap-2">
                  <Button variant="outline" className="flex-1" onClick={() => setStep(2)}>
                    Back
                  </Button>
                  <Button className="flex-1 bg-blue-600 hover:bg-blue-700" onClick={handleSubmit}>
                    Submit for Approval
                  </Button>
                </div>
              ) : (
                <div className="text-center py-8">
                  <div className="animate-spin w-12 h-12 border-4 border-blue-600 border-t-transparent rounded-full mx-auto mb-4"></div>
                  <p className="text-gray-600">Submitting verification...</p>
                  <p className="text-xs text-gray-500 mt-2">This may take a few moments</p>
                </div>
              )}
            </div>
          )}
        </Card>
      </div>
    </div>
  );
}

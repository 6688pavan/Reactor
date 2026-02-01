import React, { useState } from 'react';
import { Card } from './ui/card';
import { Button } from './ui/button';
import { Badge } from './ui/badge';
import { Progress } from './ui/progress';
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from './ui/dialog';
import { ImageWithFallback } from './figma/ImageWithFallback';
import {
  ArrowLeft,
  GraduationCap,
  CheckCircle2,
  Lock,
  Play,
  Award,
  Clock,
  TrendingUp,
  BookOpen,
  ShoppingCart,
  ExternalLink,
  Star,
  PartyPopper,
} from 'lucide-react';

interface TrainingPageProps {
  onBack: () => void;
}

export function TrainingPage({ onBack }: TrainingPageProps) {
  const [selectedModule, setSelectedModule] = useState<any>(null);
  const [showCompletionDialog, setShowCompletionDialog] = useState(false);
  const [completedModule, setCompletedModule] = useState<any>(null);

  const modules = [
    {
      id: 1,
      title: 'Advanced Rescue Communication',
      description: 'Learn effective communication strategies during emergency response',
      duration: '25 min',
      progress: 100,
      status: 'completed',
      points: 50,
      lessons: 5,
      affiliateProduct: {
        name: 'Professional Emergency Communication Radio Set',
        price: '$89.99',
        image: 'https://images.unsplash.com/photo-1669240228226-c4672a15606c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx3YXRlcnByb29mJTIwcmFkaW8lMjBlbWVyZ2VuY3l8ZW58MXx8fHwxNzYxNzUzNzAzfDA&ixlib=rb-4.1.0&q=80&w=1080',
        rating: 4.8,
        reviews: 324,
        description: 'Waterproof emergency radio with long-range communication for disaster response teams.',
        affiliateLink: 'https://example.com/affiliate/radio-set',
      },
    },
    {
      id: 2,
      title: 'Emergency Triage',
      description: 'Master the art of prioritizing victims based on severity',
      duration: '30 min',
      progress: 60,
      status: 'in-progress',
      points: 75,
      lessons: 6,
      affiliateProduct: {
        name: 'Professional First Aid & Triage Kit',
        price: '$124.99',
        image: 'https://images.unsplash.com/photo-1564144573017-8dc932e0039e?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxlbWVyZ2VuY3klMjBmaXJzdCUyMGFpZCUyMGtpdHxlbnwxfHx8fDE3NjE3NTM3MDJ8MA&ixlib=rb-4.1.0&q=80&w=1080',
        rating: 4.9,
        reviews: 567,
        description: 'Comprehensive medical kit with triage tags and essential emergency supplies.',
        affiliateLink: 'https://example.com/affiliate/triage-kit',
      },
    },
    {
      id: 3,
      title: 'Flood Logistics & Safety',
      description: 'Navigate flood zones safely and efficiently',
      duration: '20 min',
      progress: 0,
      status: 'locked',
      points: 60,
      lessons: 4,
      affiliateProduct: {
        name: 'Heavy-Duty Waterproof Safety Gear Set',
        price: '$159.99',
        image: 'https://images.unsplash.com/photo-1718953584895-8d7ae48e8888?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzYWZldHklMjBlcXVpcG1lbnQlMjBnZWFyfGVufDF8fHx8MTc2MTc1MzcwNHww&ixlib=rb-4.1.0&q=80&w=1080',
        rating: 4.7,
        reviews: 289,
        description: 'Complete waterproof gear including boots, gloves, and protective equipment.',
        affiliateLink: 'https://example.com/affiliate/safety-gear',
      },
    },
    {
      id: 4,
      title: 'AI-Assisted Coordination',
      description: 'Leverage AI tools for better disaster response',
      duration: '15 min',
      progress: 0,
      status: 'available',
      points: 40,
      lessons: 3,
      affiliateProduct: {
        name: 'Smart Emergency Response Tablet',
        price: '$299.99',
        image: 'https://images.unsplash.com/photo-1669240228226-c4672a15606c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx3YXRlcnByb29mJTIwcmFkaW8lMjBlbWVyZ2VuY3l8ZW58MXx8fHwxNzYxNzUzNzAzfDA&ixlib=rb-4.1.0&q=80&w=1080',
        rating: 4.6,
        reviews: 156,
        description: 'Rugged tablet with AI coordination software and GPS mapping capabilities.',
        affiliateLink: 'https://example.com/affiliate/smart-tablet',
      },
    },
    {
      id: 5,
      title: 'Medical First Response',
      description: 'Essential medical skills for flood emergencies',
      duration: '35 min',
      progress: 0,
      status: 'locked',
      points: 100,
      lessons: 7,
      affiliateProduct: {
        name: 'Advanced Medical Response Kit Pro',
        price: '$249.99',
        image: 'https://images.unsplash.com/photo-1564144573017-8dc932e0039e?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxlbWVyZ2VuY3klMjBmaXJzdCUyMGFpZCUyMGtpdHxlbnwxfHx8fDE3NjE3NTM3MDJ8MA&ixlib=rb-4.1.0&q=80&w=1080',
        rating: 5.0,
        reviews: 423,
        description: 'Professional-grade medical kit with advanced trauma supplies and medications.',
        affiliateLink: 'https://example.com/affiliate/medical-kit-pro',
      },
    },
  ];

  const certifications = [
    {
      id: 1,
      name: 'CSR Level 1 Reactor',
      issuer: 'Reactor Academy',
      status: 'earned',
      date: 'Oct 15, 2025',
    },
    {
      id: 2,
      name: 'Emergency Coordinator',
      issuer: 'Reactor Academy',
      status: 'in-progress',
      progress: 65,
    },
    {
      id: 3,
      name: 'Master Reactor',
      issuer: 'Reactor Academy',
      status: 'locked',
    },
  ];

  const getStatusIcon = (status: string) => {
    switch (status) {
      case 'completed':
        return <CheckCircle2 className="w-5 h-5 text-green-600" />;
      case 'in-progress':
        return <Play className="w-5 h-5 text-blue-600" />;
      case 'locked':
        return <Lock className="w-5 h-5 text-gray-400" />;
      default:
        return <BookOpen className="w-5 h-5 text-blue-600" />;
    }
  };

  const getStatusColor = (status: string) => {
    switch (status) {
      case 'completed':
        return 'bg-green-100 text-green-700';
      case 'in-progress':
        return 'bg-blue-100 text-blue-700';
      case 'locked':
        return 'bg-gray-100 text-gray-700';
      default:
        return 'bg-blue-100 text-blue-700';
    }
  };

  const handleModuleClick = (module: any) => {
    if (module.status === 'in-progress') {
      // Simulate completing the course
      setCompletedModule(module);
      setShowCompletionDialog(true);
    } else if (module.status !== 'locked') {
      setSelectedModule(module);
    }
  };

  const handlePurchaseClick = (affiliateLink: string) => {
    window.open(affiliateLink, '_blank');
  };

  return (
    <div className="min-h-screen bg-gray-50">
      {/* Header */}
      <div className="bg-gradient-to-r from-blue-600 to-blue-700 text-white p-4">
        <div className="mb-4">
          <h2 className="text-white">Training Center</h2>
          <p className="text-blue-100 text-sm">Enhance your skills</p>
        </div>

        {/* Level Progress */}
        <Card className="bg-white/10 backdrop-blur border-white/20 p-4">
          <div className="flex items-center justify-between mb-2">
            <div className="flex items-center gap-2">
              <div className="w-10 h-10 bg-yellow-500 rounded-full flex items-center justify-center">
                <GraduationCap className="w-6 h-6 text-white" />
              </div>
              <div>
                <p className="text-white">Level 5 Reactor</p>
                <p className="text-xs text-blue-100">325 / 500 XP</p>
              </div>
            </div>
            <div className="text-right">
              <p className="text-xs text-blue-100">Next Level</p>
              <p className="text-white">175 XP</p>
            </div>
          </div>
          <Progress value={65} className="h-2 bg-white/20" />
        </Card>
      </div>

      <div className="p-4 space-y-6">
        {/* Stats */}
        <div className="grid grid-cols-3 gap-3">
          <Card className="p-3 text-center">
            <Award className="w-6 h-6 text-yellow-600 mx-auto mb-1" />
            <p className="text-sm text-gray-600 mb-1">Badges</p>
            <p className="text-gray-900">8</p>
          </Card>
          <Card className="p-3 text-center">
            <CheckCircle2 className="w-6 h-6 text-green-600 mx-auto mb-1" />
            <p className="text-sm text-gray-600 mb-1">Completed</p>
            <p className="text-gray-900">12</p>
          </Card>
          <Card className="p-3 text-center">
            <TrendingUp className="w-6 h-6 text-blue-600 mx-auto mb-1" />
            <p className="text-sm text-gray-600 mb-1">Score</p>
            <p className="text-gray-900">87%</p>
          </Card>
        </div>

        {/* Training Modules */}
        <div>
          <h3 className="text-gray-900 mb-3">Training Modules</h3>
          <div className="space-y-3">
            {modules.map((module) => (
              <Card
                key={module.id}
                className={`p-4 ${module.status !== 'locked' ? 'cursor-pointer hover:shadow-md transition-shadow' : 'opacity-75'}`}
                onClick={() => handleModuleClick(module)}
              >
                <div className="flex items-start gap-3">
                  <div className={`rounded-full p-3 ${module.status === 'locked' ? 'bg-gray-100' : module.status === 'completed' ? 'bg-green-100' : 'bg-blue-100'}`}>
                    {getStatusIcon(module.status)}
                  </div>
                  <div className="flex-1">
                    <div className="flex items-start justify-between mb-2">
                      <div className="flex-1">
                        <h4 className="text-gray-900 mb-1">{module.title}</h4>
                        <p className="text-sm text-gray-600 mb-2">{module.description}</p>
                        <div className="flex items-center gap-3 text-xs text-gray-500">
                          <div className="flex items-center gap-1">
                            <Clock className="w-3 h-3" />
                            {module.duration}
                          </div>
                          <div className="flex items-center gap-1">
                            <BookOpen className="w-3 h-3" />
                            {module.lessons} lessons
                          </div>
                          <div className="flex items-center gap-1">
                            <Award className="w-3 h-3" />
                            {module.points} XP
                          </div>
                        </div>
                      </div>
                      <Badge className={`${getStatusColor(module.status)} ml-2 capitalize`}>
                        {module.status.replace('-', ' ')}
                      </Badge>
                    </div>
                    {module.status === 'in-progress' && (
                      <div>
                        <div className="flex items-center justify-between text-xs text-gray-600 mb-1">
                          <span>Progress</span>
                          <span>{module.progress}%</span>
                        </div>
                        <Progress value={module.progress} className="h-1.5" />
                      </div>
                    )}
                    {module.status === 'completed' && (
                      <div className="flex items-center gap-2 text-xs text-green-600">
                        <CheckCircle2 className="w-3 h-3" />
                        <span>Completed • +{module.points} XP earned</span>
                      </div>
                    )}
                  </div>
                </div>
              </Card>
            ))}
          </div>
        </div>

        {/* Certifications */}
        <div>
          <h3 className="text-gray-900 mb-3">Certifications</h3>
          <div className="space-y-3">
            {certifications.map((cert) => (
              <Card key={cert.id} className="p-4">
                <div className="flex items-start gap-3">
                  <div className={`w-12 h-12 rounded-lg flex items-center justify-center ${
                    cert.status === 'earned' ? 'bg-yellow-100' :
                    cert.status === 'in-progress' ? 'bg-blue-100' :
                    'bg-gray-100'
                  }`}>
                    {cert.status === 'earned' ? (
                      <Award className="w-6 h-6 text-yellow-600" />
                    ) : cert.status === 'locked' ? (
                      <Lock className="w-6 h-6 text-gray-400" />
                    ) : (
                      <TrendingUp className="w-6 h-6 text-blue-600" />
                    )}
                  </div>
                  <div className="flex-1">
                    <h4 className="text-gray-900 mb-1">{cert.name}</h4>
                    <p className="text-xs text-gray-600 mb-2">{cert.issuer}</p>
                    {cert.status === 'earned' && (
                      <p className="text-xs text-green-600">Earned on {cert.date}</p>
                    )}
                    {cert.status === 'in-progress' && (
                      <div>
                        <div className="flex items-center justify-between text-xs text-gray-600 mb-1">
                          <span>Progress</span>
                          <span>{cert.progress}%</span>
                        </div>
                        <Progress value={cert.progress} className="h-1.5" />
                      </div>
                    )}
                    {cert.status === 'locked' && (
                      <p className="text-xs text-gray-500">Complete required modules to unlock</p>
                    )}
                  </div>
                </div>
              </Card>
            ))}
          </div>
        </div>

        {/* Badges */}
        <div className="pb-6">
          <h3 className="text-gray-900 mb-3">Recent Badges</h3>
          <div className="grid grid-cols-4 gap-3">
            {[
              { name: 'Quick Start', color: 'bg-blue-100', icon: '🚀' },
              { name: 'Team Player', color: 'bg-green-100', icon: '🤝' },
              { name: 'Dedicated', color: 'bg-purple-100', icon: '⭐' },
              { name: 'Hero', color: 'bg-yellow-100', icon: '🏆' },
            ].map((badge, index) => (
              <Card key={index} className="p-3 text-center">
                <div className={`w-12 h-12 ${badge.color} rounded-full flex items-center justify-center mx-auto mb-2`}>
                  <span className="text-xl">{badge.icon}</span>
                </div>
                <p className="text-xs text-gray-700">{badge.name}</p>
              </Card>
            ))}
          </div>
        </div>
      </div>

      {/* Completion Dialog with Affiliate Product */}
      <Dialog open={showCompletionDialog} onOpenChange={setShowCompletionDialog}>
        <DialogContent className="max-w-md">
          <DialogHeader>
            <div className="flex items-center justify-center mb-4">
              <div className="bg-green-100 rounded-full p-4">
                <PartyPopper className="w-12 h-12 text-green-600" />
              </div>
            </div>
            <DialogTitle className="text-center text-2xl">
              🎉 Congratulations!
            </DialogTitle>
            <DialogDescription className="text-center">
              You've successfully completed <span className="text-gray-900">{completedModule?.title}</span>!
              <br />
              <span className="text-green-600">+{completedModule?.points} XP earned</span>
            </DialogDescription>
          </DialogHeader>

          {completedModule?.affiliateProduct && (
            <div className="space-y-4">
              <div className="border-t pt-4">
                <h4 className="text-center text-gray-900 mb-4">
                  Recommended for You
                </h4>
                
                {/* Product Image */}
                <div className="relative rounded-lg overflow-hidden mb-4">
                  <ImageWithFallback
                    src={completedModule.affiliateProduct.image}
                    alt={completedModule.affiliateProduct.name}
                    className="w-full h-48 object-cover"
                  />
                  <Badge className="absolute top-3 right-3 bg-orange-600">
                    Recommended
                  </Badge>
                </div>

                {/* Product Details */}
                <div className="space-y-3">
                  <div>
                    <h5 className="text-gray-900 mb-1">
                      {completedModule.affiliateProduct.name}
                    </h5>
                    <p className="text-sm text-gray-600 mb-2">
                      {completedModule.affiliateProduct.description}
                    </p>
                  </div>

                  {/* Rating and Price */}
                  <div className="flex items-center justify-between">
                    <div className="flex items-center gap-2">
                      <div className="flex items-center gap-1">
                        <Star className="w-4 h-4 fill-yellow-400 text-yellow-400" />
                        <span className="text-sm text-gray-900">
                          {completedModule.affiliateProduct.rating}
                        </span>
                      </div>
                      <span className="text-xs text-gray-500">
                        ({completedModule.affiliateProduct.reviews} reviews)
                      </span>
                    </div>
                    <p className="text-blue-600">
                      {completedModule.affiliateProduct.price}
                    </p>
                  </div>

                  {/* Affiliate Notice */}
                  <p className="text-xs text-gray-500 text-center">
                    As an affiliate, we may earn from qualifying purchases
                  </p>
                </div>
              </div>
            </div>
          )}

          <DialogFooter className="flex flex-col gap-2 sm:flex-col">
            <Button
              className="w-full bg-green-600 hover:bg-green-700 gap-2"
              onClick={() => {
                if (completedModule?.affiliateProduct) {
                  handlePurchaseClick(completedModule.affiliateProduct.affiliateLink);
                }
              }}
            >
              <ShoppingCart className="w-4 h-4" />
              Buy Now
              <ExternalLink className="w-3 h-3" />
            </Button>
            <Button
              variant="outline"
              className="w-full"
              onClick={() => setShowCompletionDialog(false)}
            >
              Maybe Later
            </Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>
    </div>
  );
}

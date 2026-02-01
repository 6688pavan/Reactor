import React, { useState, useEffect } from 'react';
import { ArrowLeft, GraduationCap, Award, Target, Play, Lock, CheckCircle, Home, Map, AlertTriangle, Users, Trophy, ExternalLink, ShoppingCart, Flame, Zap, Star, Heart, TrendingUp, Sparkles, Gift, Crown } from 'lucide-react';
import { motion, AnimatePresence } from 'motion/react';
import { Button } from './ui/button';
import { Progress } from './ui/progress';
import { Tabs, TabsContent, TabsList, TabsTrigger } from './ui/tabs';
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from './ui/dialog';
import { Badge } from './ui/badge';
import { Screen } from '../App';
import { ImageWithFallback } from './figma/ImageWithFallback';
import CertificateDialog from './CertificateDialog';
import CourseContent from './CourseContent';

interface TrainingScreenProps {
  onNavigate: (screen: Screen) => void;
}

interface Module {
  id: string;
  title: string;
  description: string;
  duration: string;
  xp: number;
  completed: boolean;
  locked: boolean;
}

interface ProductRecommendation {
  name: string;
  description: string;
  price: string;
  imageUrl: string;
  affiliateLink: string;
}

interface Achievement {
  id: string;
  name: string;
  description: string;
  icon: string;
  unlocked: boolean;
  color: string;
}

const REX_MESSAGES = [
  "ROAR! Let's conquer this flood knowledge! 🦖",
  "You're doing dino-mite! Keep going! 🦕",
  "Rex believes in you! You got this! 💪",
  "Short arms, big brain! Let's learn! 🧠",
  "Even T-Rex prepared for disasters! 🌊",
  "Flooding won't extinct us! Stay prepared! ⚡",
  "65 million years later, still learning! 📚",
  "Be the T-Rex of flood safety! 🦖⚡",
  "Knowledge is your superpower! 💪✨",
  "Level up like evolution, but faster! 🚀"
];

const beginnerModules: Module[] = [
  {
    id: 'b1',
    title: '🌊 Flood Detective 101',
    description: 'Become a flood-spotting superhero! Learn to predict floods like Rex predicts snack time',
    duration: '10 min',
    xp: 50,
    completed: true,
    locked: false
  },
  {
    id: 'b2',
    title: '🛡️ Safety Ninja Basics',
    description: 'Master the ancient art of staying safe! More useful than Rex\'s tiny arms',
    duration: '15 min',
    xp: 75,
    completed: true,
    locked: false
  },
  {
    id: 'b3',
    title: '🎒 Ultimate Survival Pack',
    description: 'Pack like a pro! Build a kit that even Rex would be jealous of',
    duration: '12 min',
    xp: 60,
    completed: false,
    locked: false
  }
];

const intermediateModules: Module[] = [
  {
    id: 'i1',
    title: '🏥 Medic Master Quest',
    description: 'Heal like a boss! Rex may have small arms but you\'ll have healing hands',
    duration: '20 min',
    xp: 100,
    completed: false,
    locked: false
  },
  {
    id: 'i2',
    title: '🚁 Escape Artist Academy',
    description: 'Learn evacuation tricks that would make even speedy dinos jealous!',
    duration: '18 min',
    xp: 90,
    completed: false,
    locked: false
  },
  {
    id: 'i3',
    title: '🌊 Aqua Hero Training',
    description: 'Master water rescues! Rex couldn\'t swim, but you can save lives!',
    duration: '25 min',
    xp: 120,
    completed: false,
    locked: true
  }
];

const advancedModules: Module[] = [
  {
    id: 'a1',
    title: '👑 Alpha Leader Summit',
    description: 'Lead like the king of dinosaurs! Command your community response team',
    duration: '30 min',
    xp: 150,
    completed: false,
    locked: true
  },
  {
    id: 'a2',
    title: '⚡ Elite Trauma Wizard',
    description: 'Ultimate healing powers unlocked! Handle emergencies like a prehistoric pro',
    duration: '35 min',
    xp: 180,
    completed: false,
    locked: true
  }
];

// Product recommendations for each module
const productRecommendations: Record<string, ProductRecommendation> = {
  b1: {
    name: 'Waterproof Emergency Weather Radio',
    description: 'Stay informed with NOAA weather alerts and flood warnings. Battery-powered with hand crank backup.',
    price: '$39.99',
    imageUrl: 'https://images.unsplash.com/photo-1635766054428-2098ee1ea8ca?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx3YXRlcnByb29mJTIwZmxhc2hsaWdodHxlbnwxfHx8fDE3NjE3NTM3MTh8MA&ixlib=rb-4.1.0&q=80&w=1080',
    affiliateLink: '#'
  },
  b2: {
    name: 'Premium Safety Equipment Kit',
    description: 'Complete flood safety kit with life vest, whistle, waterproof flashlight, and emergency blanket.',
    price: '$79.99',
    imageUrl: 'https://images.unsplash.com/photo-1662309376159-b95fb193d96b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzYWZldHklMjBlcXVpcG1lbnR8ZW58MXx8fHwxNzYxNzUzNzE5fDA&ixlib=rb-4.1.0&q=80&w=1080',
    affiliateLink: '#'
  },
  b3: {
    name: 'Complete Emergency Survival Kit',
    description: '72-hour emergency kit with food, water, first aid, and essential supplies for your family.',
    price: '$149.99',
    imageUrl: 'https://images.unsplash.com/photo-1624638760852-8ede1666ab07?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxlbWVyZ2VuY3klMjBraXQlMjBzdXBwbGllc3xlbnwxfHx8fDE3NjE3NTM3MTZ8MA&ixlib=rb-4.1.0&q=80&w=1080',
    affiliateLink: '#'
  },
  i1: {
    name: 'Professional First Aid Kit',
    description: 'Comprehensive 200-piece first aid kit designed for emergency flood situations and disasters.',
    price: '$59.99',
    imageUrl: 'https://images.unsplash.com/photo-1624638760852-8ede1666ab07?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxmaXJzdCUyMGFpZCUyMGtpdHxlbnwxfHx8fDE3NjE2NDI2MzB8MA&ixlib=rb-4.1.0&q=80&w=1080',
    affiliateLink: '#'
  },
  i2: {
    name: 'Waterproof Document Holder',
    description: 'Keep important documents safe and dry during evacuation. Floatable and fire-resistant.',
    price: '$29.99',
    imageUrl: 'https://images.unsplash.com/photo-1662309376159-b95fb193d96b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzYWZldHklMjBlcXVpcG1lbnR8ZW58MXx8fHwxNzYxNzUzNzE5fDA&ixlib=rb-4.1.0&q=80&w=1080',
    affiliateLink: '#'
  },
  i3: {
    name: 'Water Rescue Throw Rope',
    description: 'Professional-grade 50ft rescue rope with float bag. Essential for water rescue operations.',
    price: '$45.99',
    imageUrl: 'https://images.unsplash.com/photo-1662309376159-b95fb193d96b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzYWZldHklMjBlcXVpcG1lbnR8ZW58MXx8fHwxNzYxNzUzNzE5fDA&ixlib=rb-4.1.0&q=80&w=1080',
    affiliateLink: '#'
  },
  a1: {
    name: 'Emergency Communication System',
    description: 'Two-way radio system for coordinating community response teams. 5-mile range.',
    price: '$129.99',
    imageUrl: 'https://images.unsplash.com/photo-1635766054428-2098ee1ea8ca?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx3YXRlcnByb29mJTIwZmxhc2hsaWdodHxlbnwxfHx8fDE3NjE3NTM3MTh8MA&ixlib=rb-4.1.0&q=80&w=1080',
    affiliateLink: '#'
  },
  a2: {
    name: 'Advanced Trauma Medical Kit',
    description: 'Professional-grade medical supplies for complex emergencies and extended disaster situations.',
    price: '$199.99',
    imageUrl: 'https://images.unsplash.com/photo-1624638760852-8ede1666ab07?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxmaXJzdCUyMGFpZCUyMGtpdHxlbnwxfHx8fDE3NjE2NDI2MzB8MA&ixlib=rb-4.1.0&q=80&w=1080',
    affiliateLink: '#'
  }
};

export default function TrainingScreen({ onNavigate }: TrainingScreenProps) {
  const [activeTab, setActiveTab] = useState('beginner');
  const [showCompletionDialog, setShowCompletionDialog] = useState(false);
  const [showCertificateDialog, setShowCertificateDialog] = useState(false);
  const [completedModule, setCompletedModule] = useState<Module | null>(null);
  const [activeModule, setActiveModule] = useState<Module | null>(null);
  const [modules, setModules] = useState({
    beginner: beginnerModules,
    intermediate: intermediateModules,
    advanced: advancedModules
  });
  const [streak, setStreak] = useState(7);
  const [hearts, setHearts] = useState(5);
  const [currentLevel, setCurrentLevel] = useState(3);
  const [rexMessage, setRexMessage] = useState(REX_MESSAGES[0]);
  const [showConfetti, setShowConfetti] = useState(false);
  
  const totalXP = 725;
  const earnedXP = 185;
  const progress = (earnedXP / totalXP) * 100;
  const nextLevelXP = 250;

  const achievements: Achievement[] = [
    { id: '1', name: 'First Steps', description: 'Complete first module', icon: '🎯', unlocked: true, color: 'bg-blue-500' },
    { id: '2', name: 'Week Warrior', description: '7 day streak', icon: '🔥', unlocked: true, color: 'bg-orange-500' },
    { id: '3', name: 'Knowledge Hunter', description: 'Earn 200 XP', icon: '⭐', unlocked: false, color: 'bg-yellow-500' },
    { id: '4', name: 'Dino Master', description: 'Complete all beginner', icon: '🦖', unlocked: false, color: 'bg-green-500' },
  ];

  useEffect(() => {
    const messageInterval = setInterval(() => {
      setRexMessage(REX_MESSAGES[Math.floor(Math.random() * REX_MESSAGES.length)]);
    }, 8000);
    return () => clearInterval(messageInterval);
  }, []);

  const handleModuleStart = (module: Module) => {
    if (!module.locked) {
      setActiveModule(module);
    }
  };

  const handleCourseComplete = () => {
    if (activeModule) {
      setCompletedModule(activeModule);
      setActiveModule(null);
      setShowCompletionDialog(true);
      setShowConfetti(true);
      setTimeout(() => setShowConfetti(false), 3000);
    }
  };

  const handleCloseCompletionDialog = () => {
    setShowCompletionDialog(false);
    // Show certificate after completion dialog
    setShowCertificateDialog(true);
  };

  const handleCloseCertificateDialog = () => {
    setShowCertificateDialog(false);
    setCompletedModule(null);
  };

  const recommendedProduct = completedModule ? productRecommendations[completedModule.id] : null;

  // If a module is active, show the course content
  if (activeModule) {
    return (
      <CourseContent
        moduleId={activeModule.id}
        moduleName={activeModule.title}
        onComplete={handleCourseComplete}
        onBack={() => setActiveModule(null)}
      />
    );
  }

  return (
    <div className="h-screen bg-gradient-to-br from-purple-50 via-pink-50 to-blue-50 flex flex-col relative overflow-hidden">
      {/* Confetti Effect */}
      <AnimatePresence>
        {showConfetti && (
          <div className="absolute inset-0 pointer-events-none z-50">
            {[...Array(20)].map((_, i) => (
              <motion.div
                key={i}
                initial={{ y: -20, x: Math.random() * window.innerWidth, opacity: 1 }}
                animate={{ y: window.innerHeight + 20, rotate: 360 }}
                exit={{ opacity: 0 }}
                transition={{ duration: 3, delay: i * 0.1 }}
                className="absolute text-2xl"
              >
                {['🎉', '⭐', '🦖', '💪', '🏆'][i % 5]}
              </motion.div>
            ))}
          </div>
        )}
      </AnimatePresence>

      {/* Header */}
      <div className="bg-gradient-to-r from-purple-600 via-pink-600 to-orange-500 px-4 py-3 shadow-2xl">
        <div className="flex items-center gap-3 mb-3">
          <button onClick={() => onNavigate('dashboard')} className="text-white">
            <ArrowLeft className="w-6 h-6" />
          </button>
          <div className="flex-1">
            <h2 className="text-white flex items-center gap-2">
              <span>Rex's Training Academy</span>
              <Sparkles className="w-5 h-5" />
            </h2>
            <p className="text-white/90 text-sm">Level up with your dino buddy! 🦖</p>
          </div>
          {/* Hearts */}
          <div className="flex items-center gap-1">
            {[...Array(hearts)].map((_, i) => (
              <Heart key={i} className="w-5 h-5 text-red-500 fill-red-500" />
            ))}
          </div>
        </div>

        {/* Stats Row */}
        <div className="grid grid-cols-3 gap-2 mb-3">
          {/* Streak */}
          <motion.div 
            whileHover={{ scale: 1.05 }}
            className="bg-white/20 backdrop-blur-sm rounded-xl p-2 flex items-center justify-center gap-2"
          >
            <Flame className="w-5 h-5 text-orange-300" />
            <div>
              <div className="text-white text-xs">Streak</div>
              <div className="text-white">{streak} days</div>
            </div>
          </motion.div>

          {/* Level */}
          <motion.div 
            whileHover={{ scale: 1.05 }}
            className="bg-white/20 backdrop-blur-sm rounded-xl p-2 flex items-center justify-center gap-2"
          >
            <Crown className="w-5 h-5 text-yellow-300" />
            <div>
              <div className="text-white text-xs">Level</div>
              <div className="text-white">{currentLevel}</div>
            </div>
          </motion.div>

          {/* XP */}
          <motion.div 
            whileHover={{ scale: 1.05 }}
            className="bg-white/20 backdrop-blur-sm rounded-xl p-2 flex items-center justify-center gap-2"
          >
            <Zap className="w-5 h-5 text-blue-300" />
            <div>
              <div className="text-white text-xs">XP</div>
              <div className="text-white">{earnedXP}</div>
            </div>
          </motion.div>
        </div>

        {/* Rex Message */}
        <AnimatePresence mode="wait">
          <motion.div
            key={rexMessage}
            initial={{ opacity: 0, y: -10 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: 10 }}
            className="bg-white/25 backdrop-blur-sm rounded-xl p-3 flex items-center gap-3"
          >
            <div className="w-12 h-12 rounded-full bg-white/30 flex items-center justify-center text-2xl flex-shrink-0">
              🦖
            </div>
            <p className="text-white text-sm flex-1">{rexMessage}</p>
          </motion.div>
        </AnimatePresence>

        {/* Progress Bar */}
        <div className="bg-white/20 backdrop-blur-sm rounded-xl p-3 mt-3">
          <div className="flex items-center justify-between mb-2">
            <span className="text-white text-sm">Next Level</span>
            <span className="text-white text-sm">{earnedXP} / {nextLevelXP} XP</span>
          </div>
          <div className="relative">
            <Progress value={(earnedXP / nextLevelXP) * 100} className="h-3 bg-white/20" />
            <motion.div
              className="absolute -top-1 left-0 w-full h-5 bg-gradient-to-r from-yellow-400 to-orange-400 rounded-full"
              style={{ width: `${(earnedXP / nextLevelXP) * 100}%` }}
              initial={{ width: 0 }}
              animate={{ width: `${(earnedXP / nextLevelXP) * 100}%` }}
              transition={{ duration: 1, ease: "easeOut" }}
            />
          </div>
        </div>

        {/* Achievements Preview */}
        <div className="mt-3">
          <div className="flex items-center gap-2 mb-2">
            <Trophy className="w-4 h-4 text-yellow-300" />
            <span className="text-white text-sm">Recent Achievements</span>
          </div>
          <div className="flex gap-2 overflow-x-auto pb-2">
            {achievements.map((achievement) => (
              <motion.div
                key={achievement.id}
                whileHover={{ scale: 1.1, rotate: 5 }}
                className={`${achievement.unlocked ? achievement.color : 'bg-gray-400'} ${
                  achievement.unlocked ? 'opacity-100' : 'opacity-50'
                } rounded-lg p-2 flex-shrink-0 w-16 h-16 flex flex-col items-center justify-center shadow-lg`}
              >
                <span className="text-2xl">{achievement.icon}</span>
                <span className="text-white text-xs mt-1 text-center leading-tight">
                  {achievement.unlocked ? '✓' : '🔒'}
                </span>
              </motion.div>
            ))}
          </div>
        </div>
      </div>

      {/* Tabs */}
      <div className="flex-1 overflow-hidden">
        <Tabs value={activeTab} onValueChange={setActiveTab} className="h-full flex flex-col">
          <TabsList className="w-full bg-white/80 backdrop-blur-sm border-b-2 border-purple-200 rounded-none justify-start px-4 gap-2">
            <TabsTrigger value="beginner" className="flex-1 data-[state=active]:bg-gradient-to-r data-[state=active]:from-green-500 data-[state=active]:to-emerald-500 data-[state=active]:text-white">
              🌱 Baby Rex
            </TabsTrigger>
            <TabsTrigger value="intermediate" className="flex-1 data-[state=active]:bg-gradient-to-r data-[state=active]:from-blue-500 data-[state=active]:to-cyan-500 data-[state=active]:text-white">
              🦕 Teen Rex
            </TabsTrigger>
            <TabsTrigger value="advanced" className="flex-1 data-[state=active]:bg-gradient-to-r data-[state=active]:from-purple-500 data-[state=active]:to-pink-500 data-[state=active]:text-white">
              🦖 King Rex
            </TabsTrigger>
          </TabsList>

          {/* Beginner Content */}
          <TabsContent value="beginner" className="flex-1 overflow-y-auto p-4 pb-20 space-y-3 mt-0">
            {modules.beginner.map((module) => (
              <ModuleCard key={module.id} module={module} onStart={handleModuleStart} />
            ))}
          </TabsContent>

          {/* Intermediate Content */}
          <TabsContent value="intermediate" className="flex-1 overflow-y-auto p-4 pb-20 space-y-3 mt-0">
            {modules.intermediate.map((module) => (
              <ModuleCard key={module.id} module={module} onStart={handleModuleStart} />
            ))}
          </TabsContent>

          {/* Advanced Content */}
          <TabsContent value="advanced" className="flex-1 overflow-y-auto p-4 pb-20 space-y-3 mt-0">
            {modules.advanced.map((module) => (
              <ModuleCard key={module.id} module={module} onStart={handleModuleStart} />
            ))}
          </TabsContent>
        </Tabs>
      </div>

      {/* Bottom Navigation */}
      <div className="fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200 shadow-lg">
        <div className="max-w-md mx-auto flex items-center justify-around py-3 px-2">
          <button
            onClick={() => onNavigate('dashboard')}
            className="flex flex-col items-center gap-1 text-gray-500"
          >
            <Home className="w-6 h-6" />
            <span className="text-xs">Home</span>
          </button>
          <button
            onClick={() => onNavigate('map')}
            className="flex flex-col items-center gap-1 text-gray-500"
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
            className="flex flex-col items-center gap-1 text-green-600"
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

      {/* Completion Dialog with Product Recommendation */}
      <Dialog open={showCompletionDialog} onOpenChange={setShowCompletionDialog}>
        <DialogContent className="max-w-md mx-auto bg-gradient-to-br from-purple-50 to-pink-50 border-4 border-yellow-400">
          <DialogHeader>
            <motion.div 
              initial={{ scale: 0 }}
              animate={{ scale: 1 }}
              transition={{ type: "spring", duration: 0.5 }}
              className="flex justify-center mb-4"
            >
              <div className="relative">
                <motion.div
                  animate={{ rotate: [0, 10, -10, 10, 0] }}
                  transition={{ duration: 0.5, repeat: 2 }}
                  className="bg-gradient-to-br from-yellow-400 to-orange-500 rounded-full p-4 shadow-2xl"
                >
                  <Trophy className="w-16 h-16 text-white" />
                </motion.div>
                <motion.div
                  initial={{ scale: 0 }}
                  animate={{ scale: 1 }}
                  transition={{ delay: 0.3 }}
                  className="absolute -top-2 -right-2 text-4xl"
                >
                  🦖
                </motion.div>
              </div>
            </motion.div>
            <DialogTitle className="text-center text-3xl bg-gradient-to-r from-purple-600 to-pink-600 bg-clip-text text-transparent">
              ROAR-some! 🎉
            </DialogTitle>
            <DialogDescription className="text-center space-y-2">
              <motion.p
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                className="text-gray-900 text-lg"
              >
                You crushed <span className="font-bold text-purple-600">{completedModule?.title}</span>!
              </motion.p>
              <motion.div
                initial={{ scale: 0 }}
                animate={{ scale: 1 }}
                transition={{ delay: 0.2 }}
                className="flex items-center justify-center gap-2 bg-gradient-to-r from-yellow-400 to-orange-400 text-white py-2 px-4 rounded-full inline-flex mx-auto"
              >
                <Zap className="w-5 h-5" />
                <span className="text-xl">+{completedModule?.xp} XP</span>
                <Sparkles className="w-5 h-5" />
              </motion.div>
              <motion.p
                initial={{ opacity: 0 }}
                animate={{ opacity: 1 }}
                transition={{ delay: 0.4 }}
                className="text-gray-600 text-sm italic"
              >
                "Short arms, but HUGE accomplishments!" - Rex
              </motion.p>
            </DialogDescription>
          </DialogHeader>

          {recommendedProduct && (
            <motion.div 
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.5 }}
              className="mt-4"
            >
              <div className="border-t-2 border-dashed border-purple-300 pt-4">
                <div className="flex items-center justify-center gap-2 mb-3">
                  <Gift className="w-5 h-5 text-purple-600" />
                  <h4 className="text-center text-gray-900">
                    Rex recommends this gear! 🦖
                  </h4>
                  <Gift className="w-5 h-5 text-purple-600" />
                </div>
                
                <motion.div 
                  whileHover={{ scale: 1.02 }}
                  className="bg-white rounded-2xl p-4 space-y-4 shadow-xl border-2 border-purple-200"
                >
                  {/* Product Image */}
                  <div className="relative w-full h-48 rounded-xl overflow-hidden shadow-lg">
                    <ImageWithFallback
                      src={recommendedProduct.imageUrl}
                      alt={recommendedProduct.name}
                      className="w-full h-full object-cover"
                    />
                    <div className="absolute top-2 right-2 bg-red-500 text-white px-3 py-1 rounded-full text-xs shadow-lg">
                      🔥 Hot Deal!
                    </div>
                  </div>

                  {/* Product Details */}
                  <div>
                    <h5 className="text-gray-900 mb-2 flex items-center gap-2">
                      {recommendedProduct.name}
                      <Star className="w-4 h-4 text-yellow-500 fill-yellow-500" />
                    </h5>
                    <p className="text-gray-600 text-sm mb-3">
                      {recommendedProduct.description}
                    </p>
                    <div className="flex items-center justify-between">
                      <div>
                        <div className="text-gray-400 text-sm line-through">$XX.XX</div>
                        <span className="text-purple-600 text-2xl">{recommendedProduct.price}</span>
                      </div>
                      <Button 
                        className="bg-gradient-to-r from-orange-500 to-pink-500 hover:from-orange-600 hover:to-pink-600 text-white gap-2 shadow-lg"
                        onClick={() => window.open(recommendedProduct.affiliateLink, '_blank')}
                      >
                        <ShoppingCart className="w-4 h-4" />
                        Grab It!
                        <Sparkles className="w-4 h-4" />
                      </Button>
                    </div>
                  </div>
                </motion.div>
              </div>
            </motion.div>
          )}

          <DialogFooter className="mt-4">
            <Button 
              className="w-full bg-gradient-to-r from-purple-600 to-pink-600 hover:from-purple-700 hover:to-pink-700 text-white gap-2"
              onClick={handleCloseCompletionDialog}
            >
              <Trophy className="w-5 h-5" />
              View My Certificate! 🎓
            </Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>

      {/* Certificate Dialog */}
      {completedModule && (
        <CertificateDialog
          open={showCertificateDialog}
          onOpenChange={handleCloseCertificateDialog}
          moduleName={completedModule.title}
          xpEarned={completedModule.xp}
          badgeColor={
            completedModule.id.startsWith('b') 
              ? 'bg-gradient-to-br from-green-400 to-emerald-500'
              : completedModule.id.startsWith('i')
              ? 'bg-gradient-to-br from-blue-400 to-cyan-500'
              : 'bg-gradient-to-br from-purple-500 to-pink-500'
          }
          badgeIcon={
            completedModule.id.startsWith('b')
              ? '🌱'
              : completedModule.id.startsWith('i')
              ? '🦕'
              : '🦖'
          }
        />
      )}
    </div>
  );
}

function ModuleCard({ module, onStart }: { module: Module; onStart: (module: Module) => void }) {
  const [isHovered, setIsHovered] = useState(false);

  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      whileHover={{ scale: 1.02, y: -4 }}
      onHoverStart={() => setIsHovered(true)}
      onHoverEnd={() => setIsHovered(false)}
      className={`bg-white rounded-2xl shadow-lg p-5 border-2 ${
        module.completed
          ? 'border-green-400 bg-gradient-to-br from-green-50 to-emerald-50'
          : module.locked
          ? 'border-gray-300 opacity-60'
          : 'border-purple-200 hover:border-purple-400'
      } transition-all duration-300 relative overflow-hidden`}
    >
      {/* Animated Background */}
      {!module.locked && !module.completed && isHovered && (
        <motion.div
          className="absolute inset-0 bg-gradient-to-r from-purple-100/50 to-pink-100/50"
          initial={{ x: '-100%' }}
          animate={{ x: '100%' }}
          transition={{ duration: 1.5, repeat: Infinity }}
        />
      )}

      <div className="flex items-start gap-4 relative z-10">
        <motion.div
          whileHover={{ rotate: 360 }}
          transition={{ duration: 0.5 }}
          className={`rounded-full p-3 flex-shrink-0 shadow-lg ${
            module.completed
              ? 'bg-gradient-to-br from-green-400 to-emerald-500'
              : module.locked
              ? 'bg-gray-300'
              : 'bg-gradient-to-br from-purple-400 to-pink-500'
          }`}
        >
          {module.completed ? (
            <CheckCircle className="w-6 h-6 text-white" />
          ) : module.locked ? (
            <Lock className="w-6 h-6 text-gray-600" />
          ) : (
            <Play className="w-6 h-6 text-white" />
          )}
        </motion.div>
        <div className="flex-1">
          <h3 className="text-gray-900 mb-1">{module.title}</h3>
          <p className="text-gray-600 text-sm mb-3">{module.description}</p>
          <div className="flex items-center justify-between flex-wrap gap-2">
            <div className="flex items-center gap-3 text-sm">
              <Badge variant="outline" className="bg-blue-50 border-blue-200 text-blue-700">
                ⏱️ {module.duration}
              </Badge>
              <motion.div
                whileHover={{ scale: 1.1 }}
                className="flex items-center gap-1 bg-yellow-50 border border-yellow-200 px-2 py-1 rounded-full"
              >
                <Zap className="w-4 h-4 text-yellow-600" />
                <span className="text-yellow-700">+{module.xp} XP</span>
              </motion.div>
            </div>
            {module.completed ? (
              <Badge className="bg-gradient-to-r from-green-500 to-emerald-500 text-white">
                ✓ Mastered!
              </Badge>
            ) : module.locked ? (
              <Badge variant="secondary" className="bg-gray-200 text-gray-600">
                🔒 Complete previous
              </Badge>
            ) : (
              <motion.div whileHover={{ scale: 1.05 }} whileTap={{ scale: 0.95 }}>
                <Button
                  size="sm"
                  className="bg-gradient-to-r from-purple-600 to-pink-600 hover:from-purple-700 hover:to-pink-700 text-white shadow-lg"
                  onClick={() => onStart(module)}
                >
                  <Play className="w-4 h-4 mr-1" />
                  Start Quest!
                </Button>
              </motion.div>
            )}
          </div>
        </div>
      </div>

      {/* Completion Ribbon */}
      {module.completed && (
        <motion.div
          initial={{ rotate: -45, x: -100 }}
          animate={{ rotate: -45, x: 0 }}
          className="absolute top-3 -left-12 bg-gradient-to-r from-green-500 to-emerald-500 text-white px-12 py-1 text-xs shadow-lg"
        >
          COMPLETED
        </motion.div>
      )}
    </motion.div>
  );
}

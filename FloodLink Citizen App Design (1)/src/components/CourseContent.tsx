import React, { useState, useEffect, useRef } from 'react';
import { motion, AnimatePresence } from 'motion/react';
import { ArrowLeft, ArrowRight, CheckCircle, X, Lightbulb, AlertCircle, Trophy, Zap, Heart, Target, Timer, Star, Sparkles, Package, MousePointer2, Hand, Play } from 'lucide-react';
import { Button } from './ui/button';
import { Progress } from './ui/progress';
import { Badge } from './ui/badge';
import { Card } from './ui/card';

interface CourseStep {
  id: string;
  type: 'intro' | 'mini-game' | 'summary';
  title: string;
  content: string;
  rexTip?: string;
  miniGame?: {
    type: 'drag-items' | 'rapid-tap' | 'trace-path' | 'sequence-tap' | 'spot-items' | 'timing-hold';
    instruction: string;
    items?: { id: string; name: string; emoji: string; isCorrect?: boolean }[];
    targetCount?: number;
    timeLimit?: number;
    sequence?: string[];
    targetArea?: string;
  };
}

interface CourseContentProps {
  moduleId: string;
  moduleName: string;
  onComplete: () => void;
  onBack: () => void;
}

// Course data with interactive mini-games
const courseData: Record<string, CourseStep[]> = {
  'b1': [
    {
      id: 's1',
      type: 'intro',
      title: '🌊 Flood Detective Training',
      content: 'Welcome, rookie detective! You\'ll learn to spot flood warnings before they strike. Ready to become a flood-spotting hero?',
      rexTip: 'Hey there! I\'m Rex, and I\'ll guide you through this training. Let\'s save lives together! 🦖'
    },
    {
      id: 's2',
      type: 'mini-game',
      title: '☁️ Spot the Flood Signs!',
      content: 'A flood might be coming! Help spot all the warning signs in the scene!',
      miniGame: {
        type: 'spot-items',
        instruction: 'Tap on all the flood warning signs! Be quick!',
        timeLimit: 20,
        items: [
          { id: '1', name: 'Dark clouds', emoji: '☁️', isCorrect: true },
          { id: '2', name: 'Heavy rain', emoji: '🌧️', isCorrect: true },
          { id: '3', name: 'Rising water', emoji: '🌊', isCorrect: true },
          { id: '4', name: 'Sunny sky', emoji: '☀️', isCorrect: false },
          { id: '5', name: 'Rainbow', emoji: '🌈', isCorrect: false },
          { id: '6', name: 'Strong winds', emoji: '💨', isCorrect: true },
          { id: '7', name: 'Animals fleeing', emoji: '🦌', isCorrect: true },
          { id: '8', name: 'Birds singing', emoji: '🐦', isCorrect: false }
        ]
      }
    },
    {
      id: 's3',
      type: 'mini-game',
      title: '📻 Radio Alert!',
      content: 'The emergency radio is warning us! Listen carefully and respond!',
      miniGame: {
        type: 'timing-hold',
        instruction: 'Hold the button when you hear the alert tone! Release when it stops!',
        timeLimit: 15
      }
    },
    {
      id: 's4',
      type: 'summary',
      title: '🏆 Flood Detective Badge Earned!',
      content: 'Excellent work! You can now identify flood warning signs like a pro. This knowledge can save lives!',
      rexTip: 'ROAR! You\'re a natural detective! Keep this up and you\'ll be unstoppable! 🦖⚡'
    }
  ],
  'b2': [
    {
      id: 's1',
      type: 'intro',
      title: '🛡️ Safety Ninja Training',
      content: 'Time to become a safety expert! You\'ll master the essential safety rules that keep everyone safe during floods.',
      rexTip: 'Safety first, always! Even T-Rex knows that! Let\'s learn the critical rules! 🦖'
    },
    {
      id: 's2',
      type: 'mini-game',
      title: '🚦 Safety Rules Sequence',
      content: 'Learn the correct order of safety actions during a flood warning!',
      miniGame: {
        type: 'sequence-tap',
        instruction: 'Tap the actions in the CORRECT ORDER!',
        sequence: [
          '1️⃣ Listen to alerts',
          '2️⃣ Gather family',
          '3️⃣ Move to high ground',
          '4️⃣ Stay away from water',
          '5️⃣ Call for help if needed'
        ]
      }
    },
    {
      id: 's3',
      type: 'mini-game',
      title: '🏃 Evacuation Path!',
      content: 'A flood is coming! Trace the safest evacuation route!',
      miniGame: {
        type: 'trace-path',
        instruction: 'Swipe to trace the safe path to higher ground! Avoid flood zones!',
        timeLimit: 15
      }
    },
    {
      id: 's4',
      type: 'summary',
      title: '🌟 Safety Ninja Unlocked!',
      content: 'Amazing! You now know the critical safety rules and evacuation procedures. You\'re ready to protect yourself and others!',
      rexTip: 'You\'re not just learning - you\'re becoming a hero! Keep it up! 🦖💪'
    }
  ],
  'b3': [
    {
      id: 's1',
      type: 'intro',
      title: '🎒 Survival Pack Challenge',
      content: 'Every hero needs the right gear! Learn what items are essential for a 72-hour emergency kit.',
      rexTip: 'Packing smart saves lives! Let me show you what a T-Rex would pack! 🦖'
    },
    {
      id: 's2',
      type: 'mini-game',
      title: '📦 Pack Your Emergency Kit!',
      content: 'A flood warning is issued! Quickly pack your emergency backpack!',
      miniGame: {
        type: 'drag-items',
        instruction: 'Drag the ESSENTIAL items into the backpack! Hurry!',
        timeLimit: 30,
        items: [
          { id: '1', name: 'Water bottles', emoji: '💧', isCorrect: true },
          { id: '2', name: 'Canned food', emoji: '🥫', isCorrect: true },
          { id: '3', name: 'First aid kit', emoji: '🏥', isCorrect: true },
          { id: '4', name: 'Flashlight', emoji: '🔦', isCorrect: true },
          { id: '5', name: 'Radio', emoji: '📻', isCorrect: true },
          { id: '6', name: 'Video games', emoji: '🎮', isCorrect: false },
          { id: '7', name: 'Batteries', emoji: '🔋', isCorrect: true },
          { id: '8', name: 'Blanket', emoji: '🧣', isCorrect: true },
          { id: '9', name: 'Medications', emoji: '💊', isCorrect: true },
          { id: '10', name: 'Pool toys', emoji: '🏖️', isCorrect: false },
          { id: '11', name: 'Phone charger', emoji: '🔌', isCorrect: true },
          { id: '12', name: 'Party hats', emoji: '🎉', isCorrect: false }
        ]
      }
    },
    {
      id: 's3',
      type: 'summary',
      title: '🏆 Survival Pack Master!',
      content: 'Perfect! You know exactly what to pack for emergencies. A well-prepared kit can mean the difference between safety and danger!',
      rexTip: 'You packed like a pro! Rex is proud! Now you\'re ready for anything! 🦖🎒'
    }
  ],
  'i1': [
    {
      id: 's1',
      type: 'intro',
      title: '🏥 Medic Master Training',
      content: 'Learn life-saving first aid techniques! You\'ll master basic medical skills for flood emergencies.',
      rexTip: 'These skills save lives! Pay close attention - you\'re learning hero moves! 🦖'
    },
    {
      id: 's2',
      type: 'mini-game',
      title: '🩹 Bandage the Wound!',
      content: 'Someone has a cut! Apply first aid correctly!',
      miniGame: {
        type: 'sequence-tap',
        instruction: 'Follow the steps in order!',
        sequence: [
          '1️⃣ Clean the wound',
          '2️⃣ Apply pressure',
          '3️⃣ Add antibacterial',
          '4️⃣ Apply bandage',
          '5️⃣ Secure with tape'
        ]
      }
    },
    {
      id: 's3',
      type: 'mini-game',
      title: '💓 CPR Practice!',
      content: 'Quick! Someone needs CPR!',
      miniGame: {
        type: 'rapid-tap',
        instruction: 'Tap rapidly to perform chest compressions! Keep the rhythm steady!',
        targetCount: 30,
        timeLimit: 20
      }
    },
    {
      id: 's4',
      type: 'summary',
      title: '🏆 Medic Master Badge!',
      content: 'Incredible work! You\'ve mastered essential first aid skills. You could save a life with this knowledge!',
      rexTip: 'You\'re officially a healing hero! Rex salutes you! 🦖🏥'
    }
  ],
  'i2': [
    {
      id: 's1',
      type: 'intro',
      title: '🚁 Escape Artist Training',
      content: 'Master the art of quick evacuation! Learn how to escape flood zones safely and efficiently.',
      rexTip: 'Speed and smart decisions save lives! Let\'s practice! 🦖'
    },
    {
      id: 's2',
      type: 'mini-game',
      title: '🏃 Quick Evacuation!',
      content: 'Water is rising fast! Grab what you need and go!',
      miniGame: {
        type: 'drag-items',
        instruction: 'Grab ONLY the essentials! Leave everything else!',
        timeLimit: 15,
        items: [
          { id: '1', name: 'Important docs', emoji: '📄', isCorrect: true },
          { id: '2', name: 'Phone', emoji: '📱', isCorrect: true },
          { id: '3', name: 'Medications', emoji: '💊', isCorrect: true },
          { id: '4', name: 'TV', emoji: '📺', isCorrect: false },
          { id: '5', name: 'Cash/cards', emoji: '💳', isCorrect: true },
          { id: '6', name: 'Furniture', emoji: '🛋️', isCorrect: false },
          { id: '7', name: 'Keys', emoji: '🔑', isCorrect: true },
          { id: '8', name: 'Jewelry box', emoji: '💎', isCorrect: false }
        ]
      }
    },
    {
      id: 's3',
      type: 'summary',
      title: '🌟 Escape Artist Certified!',
      content: 'Perfect! You know how to evacuate quickly and safely. Speed and smart decisions are key!',
      rexTip: 'Lightning fast and super smart! That\'s how we survive! 🦖⚡'
    }
  ]
};

export default function CourseContent({ moduleId, moduleName, onComplete, onBack }: CourseContentProps) {
  const [currentStep, setCurrentStep] = useState(0);
  const [hearts, setHearts] = useState(5);
  const [score, setScore] = useState(0);
  const [gameState, setGameState] = useState<'instructions' | 'playing' | 'results'>('instructions');
  const [performance, setPerformance] = useState<'perfect' | 'great' | 'good' | 'try-again' | null>(null);
  const [timeLeft, setTimeLeft] = useState(0);
  const [showRex, setShowRex] = useState(true);
  
  // Mini-game specific states
  const [draggedItems, setDraggedItems] = useState<Set<string>>(new Set());
  const [tappedItems, setTappedItems] = useState<Set<string>>(new Set());
  const [tapCount, setTapCount] = useState(0);
  const [sequenceIndex, setSequenceIndex] = useState(0);
  const [isHolding, setIsHolding] = useState(false);
  const [holdStartTime, setHoldStartTime] = useState<number | null>(null);
  const [tracedPath, setTracedPath] = useState<boolean>(false);
  
  const timerRef = useRef<NodeJS.Timeout | null>(null);
  const holdTimerRef = useRef<NodeJS.Timeout | null>(null);

  const defaultCourse: CourseStep[] = [
    {
      id: 's1',
      type: 'intro',
      title: '🎓 Welcome!',
      content: `Get ready to master ${moduleName}! You'll learn essential flood safety skills through fun interactive challenges!`,
      rexTip: 'Let\'s do this together! Rex is here to help! 🦖'
    },
    {
      id: 's2',
      type: 'summary',
      title: '🏆 Module Complete!',
      content: `Great job! You've completed ${moduleName}!`
    }
  ];

  const steps = courseData[moduleId] || defaultCourse;
  const currentStepData = steps[currentStep];
  const progress = ((currentStep + 1) / steps.length) * 100;

  useEffect(() => {
    // Reset state when step changes
    setGameState('instructions');
    setPerformance(null);
    setDraggedItems(new Set());
    setTappedItems(new Set());
    setTapCount(0);
    setSequenceIndex(0);
    setIsHolding(false);
    setTracedPath(false);
    setShowRex(true);
    
    if (timerRef.current) clearInterval(timerRef.current);
  }, [currentStep]);

  useEffect(() => {
    // Timer for mini-games
    if (gameState === 'playing' && currentStepData.miniGame?.timeLimit && timeLeft > 0) {
      timerRef.current = setInterval(() => {
        setTimeLeft(prev => {
          if (prev <= 1) {
            if (timerRef.current) clearInterval(timerRef.current);
            handleGameEnd();
            return 0;
          }
          return prev - 1;
        });
      }, 1000);
      
      return () => {
        if (timerRef.current) clearInterval(timerRef.current);
      };
    }
  }, [gameState, timeLeft]);

  const startGame = () => {
    setGameState('playing');
    if (currentStepData.miniGame?.timeLimit) {
      setTimeLeft(currentStepData.miniGame.timeLimit);
    }
  };

  const calculatePerformance = (correctCount: number, totalCorrect: number, timeBonus: boolean = false) => {
    const accuracy = totalCorrect > 0 ? (correctCount / totalCorrect) * 100 : 0;
    
    if (accuracy >= 100 && timeBonus) return 'perfect';
    if (accuracy >= 90) return 'great';
    if (accuracy >= 70) return 'good';
    return 'try-again';
  };

  const handleGameEnd = () => {
    let perf: 'perfect' | 'great' | 'good' | 'try-again' = 'try-again';
    let points = 0;

    if (currentStepData.miniGame) {
      const game = currentStepData.miniGame;
      
      switch (game.type) {
        case 'drag-items':
        case 'spot-items': {
          const correctItems = game.items?.filter(item => item.isCorrect) || [];
          const correctCount = Array.from(tappedItems).filter(id => 
            correctItems.some(item => item.id === id)
          ).length;
          const incorrectCount = tappedItems.size - correctCount;
          perf = calculatePerformance(correctCount - incorrectCount, correctItems.length);
          points = Math.max(0, (correctCount * 15) - (incorrectCount * 5));
          break;
        }
        
        case 'rapid-tap': {
          const target = game.targetCount || 30;
          const accuracy = (tapCount / target) * 100;
          perf = accuracy >= 100 ? 'perfect' : accuracy >= 80 ? 'great' : accuracy >= 60 ? 'good' : 'try-again';
          points = Math.min(tapCount, target) * 3;
          break;
        }
        
        case 'sequence-tap': {
          const total = game.sequence?.length || 1;
          perf = sequenceIndex >= total ? 'perfect' : sequenceIndex >= total - 1 ? 'great' : sequenceIndex >= total - 2 ? 'good' : 'try-again';
          points = sequenceIndex * 20;
          break;
        }
        
        case 'trace-path':
        case 'timing-hold': {
          perf = tracedPath ? 'perfect' : 'try-again';
          points = tracedPath ? 50 : 10;
          break;
        }
      }
    }

    setPerformance(perf);
    setScore(score + points);
    
    if (perf === 'try-again' && hearts > 0) {
      setHearts(hearts - 1);
    }
    
    setGameState('results');
  };

  const handleDragItem = (itemId: string) => {
    if (gameState !== 'playing') return;
    const newDragged = new Set(draggedItems);
    if (newDragged.has(itemId)) {
      newDragged.delete(itemId);
    } else {
      newDragged.add(itemId);
    }
    setDraggedItems(newDragged);
    setTappedItems(newDragged);
  };

  const handleTapItem = (itemId: string) => {
    if (gameState !== 'playing') return;
    const newTapped = new Set(tappedItems);
    if (newTapped.has(itemId)) {
      newTapped.delete(itemId);
    } else {
      newTapped.add(itemId);
    }
    setTappedItems(newTapped);
  };

  const handleRapidTap = () => {
    if (gameState !== 'playing') return;
    setTapCount(prev => prev + 1);
  };

  const handleSequenceTap = (index: number) => {
    if (gameState !== 'playing') return;
    if (index === sequenceIndex) {
      setSequenceIndex(prev => prev + 1);
      if (index === (currentStepData.miniGame?.sequence?.length || 1) - 1) {
        setTimeout(() => handleGameEnd(), 500);
      }
    }
  };

  const handleHoldStart = () => {
    if (gameState !== 'playing') return;
    setIsHolding(true);
    setHoldStartTime(Date.now());
    
    holdTimerRef.current = setTimeout(() => {
      setTracedPath(true);
      setIsHolding(false);
      setTimeout(() => handleGameEnd(), 500);
    }, 3000);
  };

  const handleHoldEnd = () => {
    if (holdTimerRef.current) {
      clearTimeout(holdTimerRef.current);
    }
    setIsHolding(false);
  };

  const handleTracePath = () => {
    if (gameState !== 'playing') return;
    setTracedPath(true);
    setTimeout(() => handleGameEnd(), 500);
  };

  const handleNext = () => {
    if (currentStep < steps.length - 1) {
      setCurrentStep(currentStep + 1);
    } else {
      onComplete();
    }
  };

  const handleRetry = () => {
    setGameState('instructions');
    setPerformance(null);
    setDraggedItems(new Set());
    setTappedItems(new Set());
    setTapCount(0);
    setSequenceIndex(0);
    setTracedPath(false);
  };

  const canProceed = () => {
    if (currentStepData.type === 'intro') return true;
    if (currentStepData.type === 'summary') return true;
    return gameState === 'results' && performance !== 'try-again';
  };

  if (!currentStepData) {
    return <div>Course content not found</div>;
  }

  const getPerformanceMessage = () => {
    switch (performance) {
      case 'perfect': return { emoji: '🏆', text: 'PERFECT!', subtext: 'Rex is amazed!', color: 'from-yellow-400 to-orange-400' };
      case 'great': return { emoji: '⭐', text: 'GREAT JOB!', subtext: 'Almost perfect!', color: 'from-green-400 to-emerald-400' };
      case 'good': return { emoji: '👍', text: 'GOOD WORK!', subtext: 'Keep practicing!', color: 'from-blue-400 to-cyan-400' };
      case 'try-again': return { emoji: '💪', text: 'TRY AGAIN!', subtext: 'You can do better!', color: 'from-orange-400 to-red-400' };
      default: return { emoji: '🦖', text: '', subtext: '', color: '' };
    }
  };

  return (
    <div className="h-screen bg-gradient-to-br from-purple-50 via-pink-50 to-blue-50 flex flex-col">
      {/* Header */}
      <div className="bg-gradient-to-r from-purple-600 via-pink-600 to-orange-500 px-4 py-3 shadow-lg">
        <div className="flex items-center gap-3 mb-3">
          <button onClick={onBack} className="text-white">
            <ArrowLeft className="w-6 h-6" />
          </button>
          <div className="flex-1">
            <h2 className="text-white text-sm">{moduleName}</h2>
            <p className="text-white/90 text-xs">Step {currentStep + 1} of {steps.length}</p>
          </div>
          {/* Hearts & Score */}
          <div className="flex flex-col items-end gap-1">
            <div className="flex items-center gap-1">
              {[...Array(5)].map((_, i) => (
                <Heart
                  key={i}
                  className={`w-4 h-4 ${i < hearts ? 'text-red-500 fill-red-500' : 'text-white/30'}`}
                />
              ))}
            </div>
            <Badge className="bg-yellow-400 text-yellow-900">
              <Zap className="w-3 h-3 mr-1" />
              {score} pts
            </Badge>
          </div>
        </div>

        {/* Progress Bar */}
        <div className="relative">
          <Progress value={progress} className="h-2 bg-white/20" />
          <motion.div
            className="absolute -top-1 left-0 w-full h-4 bg-gradient-to-r from-yellow-400 to-orange-400 rounded-full"
            style={{ width: `${progress}%` }}
            initial={{ width: 0 }}
            animate={{ width: `${progress}%` }}
            transition={{ duration: 0.5 }}
          />
        </div>

        {/* Timer (when playing) */}
        {gameState === 'playing' && currentStepData.miniGame?.timeLimit && (
          <motion.div
            initial={{ opacity: 0, y: -10 }}
            animate={{ opacity: 1, y: 0 }}
            className="mt-2 bg-white/20 backdrop-blur-sm rounded-lg px-3 py-2 flex items-center justify-center gap-2"
          >
            <Timer className="w-4 h-4 text-white" />
            <span className="text-white">{timeLeft}s</span>
          </motion.div>
        )}
      </div>

      {/* Content */}
      <div className="flex-1 overflow-y-auto p-4 pb-24">
        <AnimatePresence mode="wait">
          <motion.div
            key={currentStep}
            initial={{ opacity: 0, x: 50 }}
            animate={{ opacity: 1, x: 0 }}
            exit={{ opacity: 0, x: -50 }}
            transition={{ duration: 0.3 }}
            className="max-w-2xl mx-auto"
          >
            {/* Rex Mascot */}
            <AnimatePresence>
              {showRex && (
                <motion.div
                  initial={{ scale: 0, rotate: -180 }}
                  animate={{ scale: 1, rotate: 0 }}
                  exit={{ scale: 0, rotate: 180 }}
                  className="mb-4 flex justify-center"
                >
                  <div className="relative">
                    <motion.div
                      animate={{ rotate: [-5, 5, -5] }}
                      transition={{ duration: 2, repeat: Infinity }}
                      className="text-6xl"
                    >
                      🦖
                    </motion.div>
                    {gameState === 'playing' && (
                      <motion.div
                        initial={{ scale: 0 }}
                        animate={{ scale: [1, 1.2, 1] }}
                        transition={{ duration: 1, repeat: Infinity }}
                        className="absolute -top-2 -right-2 bg-yellow-400 rounded-full w-8 h-8 flex items-center justify-center text-xl shadow-lg"
                      >
                        💪
                      </motion.div>
                    )}
                  </div>
                </motion.div>
              )}
            </AnimatePresence>

            <Card className="bg-white/80 backdrop-blur-sm border-2 border-purple-200 p-6 mb-4 shadow-xl">
              {/* Intro Content */}
              {currentStepData.type === 'intro' && (
                <div className="space-y-4">
                  <h3 className="text-2xl text-center mb-4 bg-gradient-to-r from-purple-600 to-pink-600 bg-clip-text text-transparent">
                    {currentStepData.title}
                  </h3>
                  
                  <div className="bg-gradient-to-r from-blue-50 to-purple-50 rounded-xl p-4 border-2 border-blue-200">
                    <p className="text-gray-700 text-lg leading-relaxed text-center">{currentStepData.content}</p>
                  </div>
                  
                  {currentStepData.rexTip && (
                    <motion.div
                      initial={{ scale: 0.9, opacity: 0 }}
                      animate={{ scale: 1, opacity: 1 }}
                      transition={{ delay: 0.3 }}
                      className="bg-gradient-to-r from-yellow-50 to-orange-50 rounded-xl p-4 border-2 border-yellow-300"
                    >
                      <div className="flex items-start gap-3">
                        <div className="text-3xl">🦖</div>
                        <div>
                          <p className="text-xs text-yellow-700 mb-1">💡 Rex Says</p>
                          <p className="text-gray-700">{currentStepData.rexTip}</p>
                        </div>
                      </div>
                    </motion.div>
                  )}
                </div>
              )}

              {/* Mini-Game Content */}
              {currentStepData.type === 'mini-game' && currentStepData.miniGame && (
                <div className="space-y-4">
                  <h3 className="text-2xl text-center mb-4 bg-gradient-to-r from-purple-600 to-pink-600 bg-clip-text text-transparent">
                    {currentStepData.title}
                  </h3>

                  {/* Instructions Phase */}
                  {gameState === 'instructions' && (
                    <motion.div
                      initial={{ opacity: 0, scale: 0.9 }}
                      animate={{ opacity: 1, scale: 1 }}
                      className="space-y-4"
                    >
                      <div className="bg-gradient-to-r from-orange-50 to-pink-50 rounded-xl p-4 border-2 border-orange-200">
                        <p className="text-gray-700 text-center mb-4">{currentStepData.content}</p>
                        <div className="bg-white rounded-lg p-3 border-2 border-dashed border-orange-300">
                          <div className="flex items-center gap-2 justify-center mb-2">
                            <MousePointer2 className="w-5 h-5 text-orange-600" />
                            <span className="text-orange-700">How to Play:</span>
                          </div>
                          <p className="text-gray-700 text-center">{currentStepData.miniGame.instruction}</p>
                        </div>
                      </div>
                      
                      <Button
                        onClick={startGame}
                        className="w-full bg-gradient-to-r from-green-500 to-emerald-500 hover:from-green-600 hover:to-emerald-600 text-white py-6 text-lg"
                      >
                        <Play className="w-6 h-6 mr-2" />
                        Start Challenge!
                      </Button>
                    </motion.div>
                  )}

                  {/* Playing Phase */}
                  {gameState === 'playing' && (
                    <div className="space-y-4">
                      {/* Drag Items Game */}
                      {currentStepData.miniGame.type === 'drag-items' && (
                        <div className="space-y-4">
                          <div className="text-center bg-purple-50 rounded-lg p-3 border-2 border-purple-200">
                            <Package className="w-8 h-8 mx-auto mb-2 text-purple-600" />
                            <p className="text-sm text-purple-700">Drag items into your pack!</p>
                            <p className="text-xs text-gray-600 mt-1">{draggedItems.size} items packed</p>
                          </div>
                          
                          <div className="grid grid-cols-3 gap-3">
                            {currentStepData.miniGame.items?.map((item) => {
                              const isDragged = draggedItems.has(item.id);
                              return (
                                <motion.button
                                  key={item.id}
                                  whileHover={{ scale: 1.05 }}
                                  whileTap={{ scale: 0.95 }}
                                  onClick={() => handleDragItem(item.id)}
                                  className={`p-4 rounded-xl border-2 transition-all ${
                                    isDragged
                                      ? 'bg-purple-100 border-purple-400 opacity-50'
                                      : 'bg-white border-gray-200 hover:border-purple-300'
                                  }`}
                                >
                                  <div className="text-4xl mb-2">{item.emoji}</div>
                                  <div className="text-xs text-gray-700">{item.name}</div>
                                  {isDragged && (
                                    <CheckCircle className="w-5 h-5 text-purple-600 mx-auto mt-2" />
                                  )}
                                </motion.button>
                              );
                            })}
                          </div>
                          
                          <Button
                            onClick={handleGameEnd}
                            className="w-full bg-gradient-to-r from-purple-600 to-pink-600 hover:from-purple-700 hover:to-pink-700 text-white"
                          >
                            Done Packing!
                          </Button>
                        </div>
                      )}

                      {/* Spot Items Game */}
                      {currentStepData.miniGame.type === 'spot-items' && (
                        <div className="space-y-4">
                          <div className="text-center bg-orange-50 rounded-lg p-3 border-2 border-orange-200">
                            <Target className="w-8 h-8 mx-auto mb-2 text-orange-600" />
                            <p className="text-sm text-orange-700">Tap the warning signs!</p>
                            <p className="text-xs text-gray-600 mt-1">{tappedItems.size} spotted</p>
                          </div>
                          
                          <div className="grid grid-cols-4 gap-3">
                            {currentStepData.miniGame.items?.map((item) => {
                              const isTapped = tappedItems.has(item.id);
                              return (
                                <motion.button
                                  key={item.id}
                                  whileHover={{ scale: 1.1 }}
                                  whileTap={{ scale: 0.9 }}
                                  onClick={() => handleTapItem(item.id)}
                                  className={`p-3 rounded-xl border-2 transition-all ${
                                    isTapped
                                      ? 'bg-green-100 border-green-400'
                                      : 'bg-white border-gray-200'
                                  }`}
                                >
                                  <div className="text-3xl">{item.emoji}</div>
                                  <div className="text-xs text-gray-700 mt-1">{item.name}</div>
                                </motion.button>
                              );
                            })}
                          </div>
                        </div>
                      )}

                      {/* Rapid Tap Game */}
                      {currentStepData.miniGame.type === 'rapid-tap' && (
                        <div className="space-y-4">
                          <div className="text-center bg-red-50 rounded-lg p-4 border-2 border-red-200">
                            <Heart className="w-12 h-12 mx-auto mb-2 text-red-600" />
                            <p className="text-2xl text-red-700">{tapCount} / {currentStepData.miniGame.targetCount}</p>
                            <p className="text-sm text-gray-600">compressions</p>
                          </div>
                          
                          <motion.button
                            whileTap={{ scale: 0.9 }}
                            onClick={handleRapidTap}
                            className="w-full h-64 bg-gradient-to-br from-red-400 to-pink-500 hover:from-red-500 hover:to-pink-600 rounded-2xl shadow-2xl flex flex-col items-center justify-center text-white border-4 border-red-600"
                          >
                            <Hand className="w-20 h-20 mb-4" />
                            <p className="text-2xl">TAP TAP TAP!</p>
                          </motion.button>
                        </div>
                      )}

                      {/* Sequence Tap Game */}
                      {currentStepData.miniGame.type === 'sequence-tap' && (
                        <div className="space-y-3">
                          <div className="text-center bg-blue-50 rounded-lg p-3 border-2 border-blue-200">
                            <p className="text-sm text-blue-700">Tap in order!</p>
                            <p className="text-xs text-gray-600 mt-1">Step {sequenceIndex + 1} / {currentStepData.miniGame.sequence?.length}</p>
                          </div>
                          
                          {currentStepData.miniGame.sequence?.map((step, index) => {
                            const isNext = index === sequenceIndex;
                            const isCompleted = index < sequenceIndex;
                            
                            return (
                              <motion.button
                                key={index}
                                whileHover={{ scale: isNext ? 1.02 : 1 }}
                                whileTap={{ scale: isNext ? 0.98 : 1 }}
                                onClick={() => handleSequenceTap(index)}
                                disabled={!isNext}
                                className={`w-full p-4 rounded-xl border-2 text-left transition-all ${
                                  isCompleted
                                    ? 'bg-green-100 border-green-400'
                                    : isNext
                                    ? 'bg-yellow-100 border-yellow-400 animate-pulse'
                                    : 'bg-gray-50 border-gray-200 opacity-50'
                                }`}
                              >
                                <div className="flex items-center justify-between">
                                  <span className="text-gray-800">{step}</span>
                                  {isCompleted && <CheckCircle className="w-5 h-5 text-green-600" />}
                                  {isNext && <Sparkles className="w-5 h-5 text-yellow-600" />}
                                </div>
                              </motion.button>
                            );
                          })}
                        </div>
                      )}

                      {/* Timing Hold Game */}
                      {currentStepData.miniGame.type === 'timing-hold' && (
                        <div className="space-y-4">
                          <div className="text-center bg-blue-50 rounded-lg p-4 border-2 border-blue-200">
                            <p className="text-sm text-blue-700">Hold the button for 3 seconds!</p>
                          </div>
                          
                          <motion.button
                            onMouseDown={handleHoldStart}
                            onMouseUp={handleHoldEnd}
                            onTouchStart={handleHoldStart}
                            onTouchEnd={handleHoldEnd}
                            whileHover={{ scale: 1.02 }}
                            className={`w-full h-64 rounded-2xl shadow-2xl flex flex-col items-center justify-center text-white border-4 transition-all ${
                              isHolding
                                ? 'bg-gradient-to-br from-green-400 to-emerald-500 border-green-600'
                                : 'bg-gradient-to-br from-blue-400 to-cyan-500 border-blue-600'
                            }`}
                          >
                            <Hand className="w-20 h-20 mb-4" />
                            <p className="text-2xl">{isHolding ? 'HOLD IT!' : 'PRESS & HOLD!'}</p>
                          </motion.button>
                        </div>
                      )}

                      {/* Trace Path Game */}
                      {currentStepData.miniGame.type === 'trace-path' && (
                        <div className="space-y-4">
                          <div className="text-center bg-green-50 rounded-lg p-4 border-2 border-green-200">
                            <p className="text-sm text-green-700">Swipe to trace the safe path!</p>
                          </div>
                          
                          <motion.button
                            onClick={handleTracePath}
                            whileHover={{ scale: 1.02 }}
                            className="w-full h-64 bg-gradient-to-br from-green-100 to-blue-100 rounded-2xl shadow-lg flex flex-col items-center justify-center border-4 border-dashed border-green-400"
                          >
                            <div className="text-6xl mb-4">🏃</div>
                            <div className="flex items-center gap-4">
                              <div className="text-4xl">🏠</div>
                              <div className="text-4xl">➡️</div>
                              <div className="text-4xl">⛰️</div>
                            </div>
                            <p className="text-gray-700 mt-4">Swipe to evacuate!</p>
                          </motion.button>
                        </div>
                      )}
                    </div>
                  )}

                  {/* Results Phase */}
                  {gameState === 'results' && performance && (
                    <motion.div
                      initial={{ scale: 0.8, opacity: 0 }}
                      animate={{ scale: 1, opacity: 1 }}
                      className="space-y-4 text-center"
                    >
                      <motion.div
                        animate={{ rotate: [0, 5, -5, 0], scale: [1, 1.1, 1] }}
                        transition={{ duration: 0.5, repeat: 3 }}
                        className="text-8xl"
                      >
                        {getPerformanceMessage().emoji}
                      </motion.div>
                      
                      <div className={`bg-gradient-to-r ${getPerformanceMessage().color} rounded-2xl p-6 text-white`}>
                        <h4 className="text-3xl mb-2">{getPerformanceMessage().text}</h4>
                        <p className="text-lg opacity-90">{getPerformanceMessage().subtext}</p>
                      </div>

                      <div className="flex justify-center gap-4">
                        {performance === 'try-again' && (
                          <Button
                            onClick={handleRetry}
                            className="bg-orange-500 hover:bg-orange-600 text-white"
                          >
                            Try Again
                          </Button>
                        )}
                      </div>
                    </motion.div>
                  )}
                </div>
              )}

              {/* Summary Content */}
              {currentStepData.type === 'summary' && (
                <div className="space-y-4 relative">
                  {[...Array(8)].map((_, i) => (
                    <motion.div
                      key={i}
                      initial={{ y: 100, opacity: 0, x: Math.random() * 300 - 150 }}
                      animate={{ y: -100, opacity: [0, 1, 1, 0], rotate: 360 }}
                      transition={{ duration: 3 + i * 0.3, repeat: Infinity, delay: i * 0.5 }}
                      className="absolute text-3xl pointer-events-none"
                      style={{ left: `${10 + i * 12}%` }}
                    >
                      {['⭐', '🎉', '💫', '✨', '🏆', '🌟', '🎊', '🦖'][i]}
                    </motion.div>
                  ))}
                  
                  <h3 className="text-2xl text-center mb-4 bg-gradient-to-r from-purple-600 to-pink-600 bg-clip-text text-transparent">
                    {currentStepData.title}
                  </h3>
                  
                  <div className="bg-gradient-to-r from-green-50 to-emerald-50 rounded-xl p-6 border-2 border-green-300 text-center relative z-10">
                    <motion.div
                      animate={{ scale: [1, 1.2, 1], rotate: [0, 5, -5, 0] }}
                      transition={{ duration: 1, repeat: Infinity, repeatDelay: 2 }}
                      className="text-6xl mb-4"
                    >
                      🏆
                    </motion.div>
                    <p className="text-gray-700 text-lg leading-relaxed mb-4">{currentStepData.content}</p>
                    
                    {currentStepData.rexTip && (
                      <div className="bg-yellow-50 border-2 border-yellow-300 rounded-xl p-4 mt-4">
                        <div className="text-3xl mb-2">🦖</div>
                        <p className="text-purple-600 italic">{currentStepData.rexTip}</p>
                      </div>
                    )}
                  </div>

                  <div className="grid grid-cols-3 gap-3">
                    <div className="bg-yellow-50 border-2 border-yellow-300 rounded-xl p-3 text-center">
                      <div className="text-2xl mb-1">🎯</div>
                      <p className="text-xs text-gray-600">Score</p>
                      <p className="text-lg text-yellow-700">{score} pts</p>
                    </div>
                    <div className="bg-purple-50 border-2 border-purple-300 rounded-xl p-3 text-center">
                      <div className="text-2xl mb-1">⭐</div>
                      <p className="text-xs text-gray-600">Steps</p>
                      <p className="text-lg text-purple-700">{steps.length}</p>
                    </div>
                    <div className="bg-pink-50 border-2 border-pink-300 rounded-xl p-3 text-center">
                      <div className="text-2xl mb-1">❤️</div>
                      <p className="text-xs text-gray-600">Hearts</p>
                      <p className="text-lg text-pink-700">{hearts}/5</p>
                    </div>
                  </div>
                </div>
              )}
            </Card>
          </motion.div>
        </AnimatePresence>
      </div>

      {/* Navigation Footer */}
      <div className="fixed bottom-0 left-0 right-0 bg-white border-t-2 border-purple-200 p-4 shadow-lg">
        <div className="max-w-2xl mx-auto flex items-center gap-3">
          <div className="flex-1 text-center">
            <p className="text-sm text-gray-600">
              {currentStep + 1} / {steps.length}
            </p>
          </div>

          <Button
            onClick={handleNext}
            disabled={!canProceed()}
            className="flex-shrink-0 bg-gradient-to-r from-purple-600 to-pink-600 hover:from-purple-700 hover:to-pink-700 text-white disabled:opacity-50"
          >
            {currentStep === steps.length - 1 ? (
              <>
                <Trophy className="w-4 h-4 mr-1" />
                Finish
              </>
            ) : (
              <>
                Next
                <ArrowRight className="w-4 h-4 ml-1" />
              </>
            )}
          </Button>
        </div>
      </div>
    </div>
  );
}

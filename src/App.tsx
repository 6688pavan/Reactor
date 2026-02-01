import React, { useState } from 'react';
import { ResponderVerification } from './components/ResponderVerification';
import { ResponderDashboard } from './components/ResponderDashboard';
import { VictimDetails } from './components/VictimDetails';
import { ResponderMap } from './components/ResponderMap';
import { CommunityHub } from './components/CommunityHub';
import { TrainingPage } from './components/TrainingPage';
import { ResponderProfile } from './components/ResponderProfile';
import { VictimModeActivated } from './components/VictimModeActivated';
import { AIMatch } from './components/AIMatch';
import { BottomNav } from './components/BottomNav';

type Screen = 
  | 'verification'
  | 'home'
  | 'victimDetails'
  | 'map'
  | 'aiMatch'
  | 'community'
  | 'training'
  | 'profile'
  | 'victimModeActivated';

export default function App() {
  const [currentScreen, setCurrentScreen] = useState<Screen>('verification');
  const [selectedVictim, setSelectedVictim] = useState<any>(null);
  const [activeBottomTab, setActiveBottomTab] = useState('home');

  const handleVerificationComplete = () => {
    setCurrentScreen('home');
  };

  const handleNavigate = (screen: string, data?: any) => {
    if (screen === 'victimDetails') {
      setSelectedVictim(data);
      setCurrentScreen('victimDetails');
    } else if (screen === 'victimMode') {
      setCurrentScreen('victimModeActivated');
    } else {
      setCurrentScreen(screen as Screen);
    }
  };

  const handleBackToHome = () => {
    setCurrentScreen('home');
    setActiveBottomTab('home');
  };

  const handleVictimClick = (victim: any) => {
    setSelectedVictim(victim);
    setCurrentScreen('victimDetails');
  };

  const handleActivateVictimMode = () => {
    // In a real app, this would switch to the Citizen/Victim UI
    // For this demo, we show the transition screen
    setCurrentScreen('victimModeActivated');
  };

  const handleVictimModeContinue = () => {
    // This would navigate to the Citizen/Victim interface
    // For now, we'll show a message
    alert('This would navigate to the Citizen/Victim interface');
    setCurrentScreen('home');
  };

  const handleBottomNavChange = (tab: string) => {
    setActiveBottomTab(tab);
    setCurrentScreen(tab as Screen);
  };

  const showBottomNav = currentScreen !== 'verification' && 
                        currentScreen !== 'victimDetails' && 
                        currentScreen !== 'profile' &&
                        currentScreen !== 'victimModeActivated';

  return (
    <div className="min-h-screen bg-gray-50">
      {currentScreen === 'verification' && (
        <ResponderVerification onVerificationComplete={handleVerificationComplete} />
      )}

      {currentScreen === 'home' && (
        <ResponderDashboard onNavigate={handleNavigate} />
      )}

      {currentScreen === 'victimDetails' && selectedVictim && (
        <VictimDetails victim={selectedVictim} onBack={handleBackToHome} />
      )}

      {currentScreen === 'map' && (
        <ResponderMap onBack={handleBackToHome} onVictimClick={handleVictimClick} />
      )}

      {currentScreen === 'aiMatch' && (
        <AIMatch />
      )}

      {currentScreen === 'community' && (
        <CommunityHub onBack={handleBackToHome} />
      )}

      {currentScreen === 'training' && (
        <TrainingPage onBack={handleBackToHome} />
      )}

      {currentScreen === 'profile' && (
        <ResponderProfile 
          onBack={handleBackToHome} 
          onActivateVictimMode={handleActivateVictimMode}
        />
      )}

      {currentScreen === 'victimModeActivated' && (
        <VictimModeActivated 
          onContinue={handleVictimModeContinue}
          onBackToResponder={handleBackToHome}
        />
      )}

      {showBottomNav && (
        <BottomNav activeTab={activeBottomTab} onTabChange={handleBottomNavChange} />
      )}
    </div>
  );
}

import React, { useState } from 'react';
import SplashScreen from './components/SplashScreen';
import LoginScreen from './components/LoginScreen';
import RegisterScreen from './components/RegisterScreen';
import ChooseRoleScreen from './components/ChooseRoleScreen';
import CompleteProfileScreen from './components/CompleteProfileScreen';
import CitizenDashboard from './components/CitizenDashboard';
import MapScreen from './components/MapScreen';
import AlertsScreen from './components/AlertsScreen';
import TrainingScreen from './components/TrainingScreen';
import CommunityHubScreen from './components/CommunityHubScreen';
import SOSChatScreen from './components/SOSChatScreen';
import VictimStatusScreen from './components/VictimStatusScreen';

export type Screen = 
  | 'splash'
  | 'login'
  | 'register'
  | 'chooseRole'
  | 'completeProfile'
  | 'dashboard'
  | 'map'
  | 'alerts'
  | 'training'
  | 'community'
  | 'sosChat'
  | 'victimStatus';

function App() {
  const [currentScreen, setCurrentScreen] = useState<Screen>('splash');
  const [userProfile, setUserProfile] = useState<any>(null);

  return (
    <div className="min-h-screen bg-gray-50">
      {/* Mobile Container */}
      <div className="max-w-md mx-auto bg-white min-h-screen shadow-xl relative">
        {currentScreen === 'splash' && (
          <SplashScreen onNext={() => setCurrentScreen('login')} />
        )}
        {currentScreen === 'login' && (
          <LoginScreen 
            onLogin={() => setCurrentScreen('dashboard')}
            onRegister={() => setCurrentScreen('register')}
          />
        )}
        {currentScreen === 'register' && (
          <RegisterScreen 
            onRegister={() => setCurrentScreen('chooseRole')}
            onBack={() => setCurrentScreen('login')}
          />
        )}
        {currentScreen === 'chooseRole' && (
          <ChooseRoleScreen 
            onRoleSelect={(role) => {
              if (role === 'citizen') {
                setCurrentScreen('completeProfile');
              }
            }}
          />
        )}
        {currentScreen === 'completeProfile' && (
          <CompleteProfileScreen 
            onComplete={(profile) => {
              setUserProfile(profile);
              setCurrentScreen('dashboard');
            }}
          />
        )}
        {currentScreen === 'dashboard' && (
          <CitizenDashboard 
            onNavigate={(screen) => setCurrentScreen(screen)}
            userProfile={userProfile}
          />
        )}
        {currentScreen === 'map' && (
          <MapScreen onNavigate={(screen) => setCurrentScreen(screen)} />
        )}
        {currentScreen === 'alerts' && (
          <AlertsScreen onNavigate={(screen) => setCurrentScreen(screen)} />
        )}
        {currentScreen === 'training' && (
          <TrainingScreen onNavigate={(screen) => setCurrentScreen(screen)} />
        )}
        {currentScreen === 'community' && (
          <CommunityHubScreen onNavigate={(screen) => setCurrentScreen(screen)} />
        )}
        {currentScreen === 'sosChat' && (
          <SOSChatScreen 
            onNavigate={(screen) => setCurrentScreen(screen)}
            onRequestSubmitted={() => setCurrentScreen('victimStatus')}
          />
        )}
        {currentScreen === 'victimStatus' && (
          <VictimStatusScreen onNavigate={(screen) => setCurrentScreen(screen)} />
        )}
      </div>
    </div>
  );
}

export default App;

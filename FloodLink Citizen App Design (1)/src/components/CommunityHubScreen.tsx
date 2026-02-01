import React, { useState } from 'react';
import { ArrowLeft, Send, Hash, Pin, Home, Map, AlertTriangle, GraduationCap, Users, MessageCircle } from 'lucide-react';
import { Button } from './ui/button';
import { Input } from './ui/input';
import { Tabs, TabsContent, TabsList, TabsTrigger } from './ui/tabs';
import { Screen } from '../App';

interface CommunityHubScreenProps {
  onNavigate: (screen: Screen) => void;
}

interface Message {
  id: string;
  user: string;
  message: string;
  timestamp: string;
  tag?: string;
  pinned?: boolean;
  aiGenerated?: boolean;
}

const mainChatMessages: Message[] = [
  {
    id: '1',
    user: 'Reactor AI',
    message: '🚨 ALERT: Heavy rainfall expected in Riverside District. Stay vigilant.',
    timestamp: '10:45 AM',
    pinned: true,
    aiGenerated: true
  },
  {
    id: '2',
    user: 'Reactor AI',
    message: '📍 Emergency Shelter opened at Downtown Community Center. Capacity: 200 people.',
    timestamp: '10:30 AM',
    pinned: true,
    aiGenerated: true
  },
  {
    id: '3',
    user: 'Sarah M.',
    message: 'Water level rising on Main Street. Avoid this area! #FloodHelp',
    timestamp: '10:15 AM',
    tag: '#FloodHelp'
  },
  {
    id: '4',
    user: 'John D.',
    message: 'Our family is safe at the community shelter. Thank you to all reactors!',
    timestamp: '10:00 AM'
  },
  {
    id: '5',
    user: 'Maria L.',
    message: 'Anyone near Oak Street? We need help evacuating elderly neighbors. #ReactorNearMe',
    timestamp: '9:45 AM',
    tag: '#ReactorNearMe'
  }
];

const foodMessages: Message[] = [
  {
    id: 'f1',
    user: 'Reactor AI',
    message: '🆘 NEW REQUEST: Food needed at 456 River Road. Priority: High',
    timestamp: '10:50 AM',
    aiGenerated: true
  },
  {
    id: 'f2',
    user: 'Community Kitchen',
    message: 'We have 50 meal packs ready for distribution. Location: 123 Center St.',
    timestamp: '10:20 AM'
  },
  {
    id: 'f3',
    user: 'Mike R.',
    message: 'Can someone help deliver food to families on Elm Street?',
    timestamp: '9:30 AM'
  }
];

const shelterMessages: Message[] = [
  {
    id: 's1',
    user: 'Reactor AI',
    message: '🆘 NEW REQUEST: Shelter needed near Park Avenue. 4 people (2 adults, 2 children)',
    timestamp: '10:55 AM',
    aiGenerated: true
  },
  {
    id: 's2',
    user: 'City Council',
    message: 'High School Gym now open as emergency shelter. 150 beds available.',
    timestamp: '10:10 AM'
  },
  {
    id: 's3',
    user: 'Anna K.',
    message: 'Our church basement can accommodate 30 people. Call 555-0123.',
    timestamp: '9:15 AM'
  }
];

const waterMessages: Message[] = [
  {
    id: 'w1',
    user: 'Red Cross',
    message: 'Distributing bottled water at 5 locations across the city. Check map for nearest point.',
    timestamp: '10:40 AM'
  },
  {
    id: 'w2',
    user: 'Tom H.',
    message: 'Water purification tablets available at my store - 234 Oak St. Free of charge.',
    timestamp: '9:50 AM'
  }
];

const medicalMessages: Message[] = [
  {
    id: 'm1',
    user: 'Reactor AI',
    message: '🆘 NEW REQUEST: Medical assistance needed at 789 Maple Drive. Elderly patient, diabetes.',
    timestamp: '11:00 AM',
    aiGenerated: true
  },
  {
    id: 'm2',
    user: 'Dr. Patel',
    message: 'Mobile medical unit active. Call 911 for emergencies, or 555-CARE for non-urgent issues.',
    timestamp: '10:25 AM'
  }
];

export default function CommunityHubScreen({ onNavigate }: CommunityHubScreenProps) {
  const [activeTab, setActiveTab] = useState('main');
  const [inputText, setInputText] = useState('');

  const getMessages = () => {
    switch (activeTab) {
      case 'food': return foodMessages;
      case 'shelter': return shelterMessages;
      case 'water': return waterMessages;
      case 'medical': return medicalMessages;
      default: return mainChatMessages;
    }
  };

  const handleSendMessage = () => {
    if (!inputText.trim()) return;
    // In a real app, this would send the message
    setInputText('');
  };

  return (
    <div className="h-screen bg-gray-50 flex flex-col">
      {/* Header */}
      <div className="bg-gradient-to-r from-purple-600 to-purple-700 px-4 py-3 shadow-lg">
        <div className="flex items-center gap-3">
          <button onClick={() => onNavigate('dashboard')} className="text-white">
            <ArrowLeft className="w-6 h-6" />
          </button>
          <div className="flex-1">
            <h2 className="text-white">Community Hub</h2>
            <div className="flex items-center gap-1 text-purple-100 text-sm">
              <div className="w-2 h-2 bg-green-400 rounded-full animate-pulse" />
              <span>284 online</span>
            </div>
          </div>
          <MessageCircle className="w-6 h-6 text-white" />
        </div>
      </div>

      {/* Tabs */}
      <div className="flex-1 overflow-hidden flex flex-col">
        <Tabs value={activeTab} onValueChange={setActiveTab} className="h-full flex flex-col">
          <div className="bg-white border-b border-gray-200 overflow-x-auto">
            <TabsList className="w-full bg-white rounded-none justify-start px-2 min-w-max">
              <TabsTrigger value="main" className="gap-1">
                <Hash className="w-4 h-4" />
                Main
              </TabsTrigger>
              <TabsTrigger value="food" className="gap-1">
                <Hash className="w-4 h-4" />
                Food
              </TabsTrigger>
              <TabsTrigger value="shelter" className="gap-1">
                <Hash className="w-4 h-4" />
                Shelter
              </TabsTrigger>
              <TabsTrigger value="water" className="gap-1">
                <Hash className="w-4 h-4" />
                Water
              </TabsTrigger>
              <TabsTrigger value="medical" className="gap-1">
                <Hash className="w-4 h-4" />
                Medical
              </TabsTrigger>
            </TabsList>
          </div>

          {/* Messages Area */}
          <div className="flex-1 overflow-y-auto p-4 pb-20 space-y-3">
            {getMessages().map((msg) => (
              <div key={msg.id} className={`${msg.pinned ? 'bg-blue-50 border-l-4 border-blue-500' : 'bg-white'} rounded-lg p-4 shadow-sm`}>
                {msg.pinned && (
                  <div className="flex items-center gap-1 text-blue-600 text-xs mb-2">
                    <Pin className="w-3 h-3" />
                    <span>Pinned Message</span>
                  </div>
                )}
                <div className="flex items-start gap-3">
                  <div className={`w-10 h-10 rounded-full flex items-center justify-center flex-shrink-0 ${
                    msg.aiGenerated ? 'bg-blue-600' : 'bg-purple-100'
                  }`}>
                    {msg.aiGenerated ? (
                      <span className="text-white">AI</span>
                    ) : (
                      <span className="text-purple-600">{msg.user.charAt(0)}</span>
                    )}
                  </div>
                  <div className="flex-1">
                    <div className="flex items-center gap-2 mb-1">
                      <span className={`${msg.aiGenerated ? 'text-blue-600' : 'text-gray-900'}`}>
                        {msg.user}
                      </span>
                      <span className="text-gray-500 text-xs">{msg.timestamp}</span>
                    </div>
                    <p className="text-gray-700">{msg.message}</p>
                    {msg.tag && (
                      <span className="inline-block bg-purple-100 text-purple-700 px-2 py-1 rounded text-xs mt-2">
                        {msg.tag}
                      </span>
                    )}
                  </div>
                </div>
              </div>
            ))}
          </div>
        </Tabs>
      </div>

      {/* Input Area */}
      <div className="bg-white border-t border-gray-200 p-4">
        <div className="flex items-center gap-2">
          <Input
            type="text"
            placeholder="Type a message..."
            value={inputText}
            onChange={(e) => setInputText(e.target.value)}
            onKeyPress={(e) => e.key === 'Enter' && handleSendMessage()}
            className="flex-1 h-10 border-gray-300 rounded-full"
          />
          <button
            onClick={handleSendMessage}
            className="bg-purple-600 hover:bg-purple-700 text-white rounded-full p-2"
          >
            <Send className="w-5 h-5" />
          </button>
        </div>
        <div className="flex gap-2 mt-2 overflow-x-auto">
          <button className="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-xs whitespace-nowrap">
            #FloodHelp
          </button>
          <button className="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-xs whitespace-nowrap">
            #SafeZone
          </button>
          <button className="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-xs whitespace-nowrap">
            #ResponderNearMe
          </button>
        </div>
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
            className="flex flex-col items-center gap-1 text-gray-500"
          >
            <GraduationCap className="w-6 h-6" />
            <span className="text-xs">Training</span>
          </button>
          <button
            onClick={() => onNavigate('community')}
            className="flex flex-col items-center gap-1 text-purple-600"
          >
            <Users className="w-6 h-6" />
            <span className="text-xs">Community</span>
          </button>
        </div>
      </div>
    </div>
  );
}

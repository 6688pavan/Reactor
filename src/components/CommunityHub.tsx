import React, { useState } from 'react';
import { Card } from './ui/card';
import { Button } from './ui/button';
import { Badge } from './ui/badge';
import { Input } from './ui/input';
import { Tabs, TabsContent, TabsList, TabsTrigger } from './ui/tabs';
import {
  ArrowLeft,
  Send,
  Bot,
  User,
  TrendingUp,
  Award,
  MessageSquare,
  AlertCircle,
  Pin,
} from 'lucide-react';
import { Avatar, AvatarFallback } from './ui/avatar';

interface CommunityHubProps {
  onBack: () => void;
}

export function CommunityHub({ onBack }: CommunityHubProps) {
  const [message, setMessage] = useState('');
  const [selectedChannel, setSelectedChannel] = useState('main');

  const channels = [
    { id: 'main', label: 'Main', icon: MessageSquare, unread: 5 },
    { id: 'food', label: 'Food', icon: MessageSquare, unread: 2 },
    { id: 'shelter', label: 'Shelter', icon: MessageSquare, unread: 0 },
    { id: 'water', label: 'Water', icon: MessageSquare, unread: 1 },
    { id: 'medical', label: 'Medical', icon: MessageSquare, unread: 3 },
    { id: 'clothes', label: 'Clothes', icon: MessageSquare, unread: 0 },
  ];

  const leaderboard = [
    { rank: 1, name: 'Alex Martinez', points: 1250, missions: 42, avatar: 'AM' },
    { rank: 2, name: 'Jordan Lee', points: 1180, missions: 38, avatar: 'JL' },
    { rank: 3, name: 'You', points: 950, missions: 32, avatar: 'YO', isCurrentUser: true },
    { rank: 4, name: 'Sam Cooper', points: 890, missions: 28, avatar: 'SC' },
    { rank: 5, name: 'Taylor Kim', points: 820, missions: 25, avatar: 'TK' },
  ];

  const messages = [
    {
      id: 1,
      type: 'ai',
      sender: 'Reactor AI',
      content: 'New SOS alert: Medical assistance needed at District 5, Sector B. Victim: Sarah Johnson. High priority.',
      time: '2 min ago',
      isPinned: true,
    },
    {
      id: 2,
      type: 'responder',
      sender: 'Alex Martinez',
      content: 'I can take the Sarah Johnson case. I\'m nearby.',
      time: '1 min ago',
      avatar: 'AM',
    },
    {
      id: 3,
      type: 'ai',
      sender: 'Reactor AI',
      content: 'Assignment confirmed. Alex Martinez assigned to Sarah Johnson\'s case.',
      time: '1 min ago',
    },
    {
      id: 4,
      type: 'responder',
      sender: 'Jordan Lee',
      content: 'Just finished delivering food supplies to the Williams family. They\'re safe now.',
      time: '5 min ago',
      avatar: 'JL',
    },
    {
      id: 5,
      type: 'responder',
      sender: 'Sam Cooper',
      content: 'Anyone near District 3? I could use backup with shelter setup.',
      time: '8 min ago',
      avatar: 'SC',
    },
    {
      id: 6,
      type: 'ai',
      sender: 'Reactor AI',
      content: 'Weather update: Heavy rainfall expected in the next 2 hours. Prepare for increased flood levels.',
      time: '10 min ago',
      isPinned: true,
    },
  ];

  const handleSendMessage = () => {
    if (message.trim()) {
      // Handle message send
      setMessage('');
    }
  };

  return (
    <div className="min-h-screen bg-gray-50 flex flex-col">
      {/* Header */}
      <div className="bg-gradient-to-r from-blue-600 to-blue-700 text-white p-4">
        <div className="flex items-center justify-between">
          <div>
            <h2 className="text-white">Community Hub</h2>
            <p className="text-blue-100 text-sm">248 reactors online</p>
          </div>
        </div>
      </div>

      {/* Tabs */}
      <Tabs defaultValue="chat" className="flex-1 flex flex-col">
        <div className="bg-white border-b">
          <TabsList className="w-full justify-start rounded-none h-auto p-0">
            <TabsTrigger value="chat" className="flex-1 rounded-none data-[state=active]:border-b-2 data-[state=active]:border-blue-600">
              Chat
            </TabsTrigger>
            <TabsTrigger value="leaderboard" className="flex-1 rounded-none data-[state=active]:border-b-2 data-[state=active]:border-blue-600">
              Leaderboard
            </TabsTrigger>
          </TabsList>
        </div>

        <TabsContent value="chat" className="flex-1 flex flex-col m-0">
          {/* Channel Selector */}
          <div className="bg-white border-b p-3 overflow-x-auto">
            <div className="flex gap-2 min-w-max">
              {channels.map((channel) => (
                <Button
                  key={channel.id}
                  variant={selectedChannel === channel.id ? 'default' : 'outline'}
                  size="sm"
                  className={`relative ${selectedChannel === channel.id ? 'bg-blue-600' : ''}`}
                  onClick={() => setSelectedChannel(channel.id)}
                >
                  {channel.label}
                  {channel.unread > 0 && (
                    <Badge className="absolute -top-1 -right-1 h-5 w-5 p-0 flex items-center justify-center bg-red-500 text-xs">
                      {channel.unread}
                    </Badge>
                  )}
                </Button>
              ))}
            </div>
          </div>

          {/* Messages */}
          <div className="flex-1 overflow-y-auto p-4 space-y-3">
            {messages.map((msg) => (
              <div key={msg.id} className={`${msg.isPinned ? 'bg-yellow-50 -mx-4 px-4 py-2' : ''}`}>
                {msg.isPinned && (
                  <div className="flex items-center gap-2 text-xs text-yellow-700 mb-1">
                    <Pin className="w-3 h-3" />
                    Pinned Message
                  </div>
                )}
                <div className={`flex gap-3 ${msg.type === 'ai' ? 'items-start' : 'items-start'}`}>
                  <div className={`rounded-full p-2 ${msg.type === 'ai' ? 'bg-purple-100' : 'bg-blue-100'}`}>
                    {msg.type === 'ai' ? (
                      <Bot className="w-5 h-5 text-purple-600" />
                    ) : (
                      <Avatar className="w-9 h-9">
                        <AvatarFallback className="bg-blue-600 text-white text-xs">
                          {msg.avatar}
                        </AvatarFallback>
                      </Avatar>
                    )}
                  </div>
                  <div className="flex-1">
                    <div className="flex items-center gap-2 mb-1">
                      <p className={`text-sm ${msg.type === 'ai' ? 'text-purple-900' : 'text-gray-900'}`}>
                        {msg.sender}
                      </p>
                      {msg.type === 'ai' && (
                        <Badge variant="secondary" className="text-xs bg-purple-100 text-purple-700">
                          AI
                        </Badge>
                      )}
                      <span className="text-xs text-gray-500">{msg.time}</span>
                    </div>
                    <p className="text-sm text-gray-700">{msg.content}</p>
                  </div>
                </div>
              </div>
            ))}
          </div>

          {/* Message Input */}
          <div className="bg-white border-t p-4">
            <div className="flex gap-2">
              <Input
                placeholder="Type a message..."
                value={message}
                onChange={(e) => setMessage(e.target.value)}
                onKeyPress={(e) => e.key === 'Enter' && handleSendMessage()}
              />
              <Button
                className="bg-blue-600 hover:bg-blue-700"
                size="icon"
                onClick={handleSendMessage}
              >
                <Send className="w-4 h-4" />
              </Button>
            </div>
          </div>
        </TabsContent>

        <TabsContent value="leaderboard" className="flex-1 m-0 p-4 overflow-y-auto">
          {/* Stats Overview */}
          <div className="grid grid-cols-2 gap-3 mb-4">
            <Card className="p-4 text-center">
              <TrendingUp className="w-6 h-6 text-blue-600 mx-auto mb-2" />
              <p className="text-gray-600 text-sm mb-1">Your Rank</p>
              <p className="text-blue-600">#3</p>
            </Card>
            <Card className="p-4 text-center">
              <Award className="w-6 h-6 text-yellow-600 mx-auto mb-2" />
              <p className="text-gray-600 text-sm mb-1">Total Points</p>
              <p className="text-yellow-600">950</p>
            </Card>
          </div>

          {/* Leaderboard List */}
          <Card className="overflow-hidden">
            <div className="bg-gradient-to-r from-blue-600 to-blue-700 text-white p-4">
              <h3 className="text-white">Top Reactors</h3>
              <p className="text-blue-100 text-sm">This month's champions</p>
            </div>
            <div className="divide-y">
              {leaderboard.map((entry) => (
                <div
                  key={entry.rank}
                  className={`p-4 flex items-center gap-3 ${entry.isCurrentUser ? 'bg-blue-50' : 'bg-white'}`}
                >
                  <div className="flex items-center justify-center w-8">
                    {entry.rank <= 3 ? (
                      <div className={`w-8 h-8 rounded-full flex items-center justify-center ${
                        entry.rank === 1 ? 'bg-yellow-500' :
                        entry.rank === 2 ? 'bg-gray-400' :
                        'bg-orange-600'
                      }`}>
                        <span className="text-white text-sm">#{entry.rank}</span>
                      </div>
                    ) : (
                      <span className="text-gray-500">#{entry.rank}</span>
                    )}
                  </div>
                  <Avatar className="w-10 h-10">
                    <AvatarFallback className={entry.isCurrentUser ? 'bg-blue-600 text-white' : 'bg-gray-200'}>
                      {entry.avatar}
                    </AvatarFallback>
                  </Avatar>
                  <div className="flex-1">
                    <p className={`${entry.isCurrentUser ? 'text-blue-900' : 'text-gray-900'}`}>
                      {entry.name}
                      {entry.isCurrentUser && (
                        <Badge variant="secondary" className="ml-2 text-xs">You</Badge>
                      )}
                    </p>
                    <p className="text-xs text-gray-600">{entry.missions} missions completed</p>
                  </div>
                  <div className="text-right">
                    <div className="flex items-center gap-1">
                      <Award className="w-4 h-4 text-yellow-600" />
                      <p className="text-yellow-600">{entry.points}</p>
                    </div>
                  </div>
                </div>
              ))}
            </div>
          </Card>

          {/* Achievements */}
          <div className="mt-4">
            <h3 className="text-gray-900 mb-3">Your Achievements</h3>
            <div className="grid grid-cols-3 gap-3">
              <Card className="p-4 text-center">
                <div className="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center mx-auto mb-2">
                  <Award className="w-6 h-6 text-blue-600" />
                </div>
                <p className="text-xs text-gray-600">First Responder</p>
              </Card>
              <Card className="p-4 text-center">
                <div className="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-2">
                  <TrendingUp className="w-6 h-6 text-green-600" />
                </div>
                <p className="text-xs text-gray-600">Rising Star</p>
              </Card>
              <Card className="p-4 text-center opacity-50">
                <div className="w-12 h-12 bg-gray-100 rounded-full flex items-center justify-center mx-auto mb-2">
                  <Award className="w-6 h-6 text-gray-400" />
                </div>
                <p className="text-xs text-gray-600">Hero Badge</p>
                <p className="text-xs text-gray-500 mt-1">10 more</p>
              </Card>
            </div>
          </div>
        </TabsContent>
      </Tabs>
    </div>
  );
}

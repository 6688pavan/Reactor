import React, { useState, useRef, useEffect } from 'react';
import { ArrowLeft, Send, Mic, Camera, Image, CheckCircle2, AlertCircle } from 'lucide-react';
import { Button } from './ui/button';
import { Input } from './ui/input';
import { Screen } from '../App';

interface SOSChatScreenProps {
  onNavigate: (screen: Screen) => void;
  onRequestSubmitted: () => void;
}

interface Message {
  id: string;
  type: 'ai' | 'user';
  text: string;
  timestamp: Date;
  options?: string[];
}

export default function SOSChatScreen({ onNavigate, onRequestSubmitted }: SOSChatScreenProps) {
  const [messages, setMessages] = useState<Message[]>([
    {
      id: '1',
      type: 'ai',
      text: "I'm here to help you. Please stay calm. What do you need assistance with?",
      timestamp: new Date(),
      options: ['Food', 'Shelter', 'Water', 'Medical Aid', 'Clothes']
    }
  ]);
  const [inputText, setInputText] = useState('');
  const [selectedNeed, setSelectedNeed] = useState<string | null>(null);
  const [photoUploaded, setPhotoUploaded] = useState(false);
  const [step, setStep] = useState<'need' | 'location' | 'photo' | 'submitting' | 'done'>('need');
  const messagesEndRef = useRef<HTMLDivElement>(null);

  const scrollToBottom = () => {
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  };

  useEffect(() => {
    scrollToBottom();
  }, [messages]);

  const addMessage = (type: 'ai' | 'user', text: string, options?: string[]) => {
    setMessages(prev => [...prev, {
      id: Date.now().toString(),
      type,
      text,
      timestamp: new Date(),
      options
    }]);
  };

  const handleNeedSelect = (need: string) => {
    setSelectedNeed(need);
    addMessage('user', need);
    
    setTimeout(() => {
      addMessage('ai', `Understood. You need ${need.toLowerCase()}. Can you confirm your current location?`);
      setStep('location');
      
      setTimeout(() => {
        addMessage('ai', 'Location verified: 123 Main St, Riverside District. For faster assistance, please upload a photo or video of your current situation.', ['Upload Photo', 'Skip']);
        setStep('photo');
      }, 1500);
    }, 800);
  };

  const handlePhotoUpload = () => {
    setPhotoUploaded(true);
    addMessage('user', '📷 Photo uploaded');
    
    setTimeout(() => {
      addMessage('ai', 'Thank you. Analyzing your situation...');
      setStep('submitting');
      
      setTimeout(() => {
        addMessage('ai', '✓ Request verified and submitted. Matching you with nearby reactors...');
        
        setTimeout(() => {
          onRequestSubmitted();
        }, 2000);
      }, 2000);
    }, 800);
  };

  const handleSkipPhoto = () => {
    addMessage('user', 'Skip photo');
    
    setTimeout(() => {
      addMessage('ai', 'Understood. Submitting your request...');
      setStep('submitting');
      
      setTimeout(() => {
        addMessage('ai', '✓ Request submitted. Matching you with nearby reactors...');
        
        setTimeout(() => {
          onRequestSubmitted();
        }, 2000);
      }, 1500);
    }, 800);
  };

  const handleSendMessage = () => {
    if (!inputText.trim()) return;
    
    addMessage('user', inputText);
    setInputText('');
    
    setTimeout(() => {
      addMessage('ai', 'Thank you for the information. A reactor will contact you shortly.');
    }, 800);
  };

  return (
    <div className="h-screen bg-gradient-to-b from-red-50 to-white flex flex-col">
      {/* Header */}
      <div className="bg-gradient-to-r from-red-500 to-red-600 px-4 py-3 shadow-lg flex items-center gap-3">
        <button onClick={() => onNavigate('dashboard')} className="text-white">
          <ArrowLeft className="w-6 h-6" />
        </button>
        <div className="flex-1">
          <h2 className="text-white">AI Emergency Support</h2>
          <div className="flex items-center gap-1 text-red-100 text-sm">
            <div className="w-2 h-2 bg-green-400 rounded-full animate-pulse" />
            <span>Online</span>
          </div>
        </div>
        <AlertCircle className="w-6 h-6 text-white" />
      </div>

      {/* Emergency Banner */}
      <div className="bg-red-100 border-l-4 border-red-500 px-4 py-3 flex items-start gap-3">
        <AlertCircle className="w-5 h-5 text-red-600 flex-shrink-0 mt-0.5" />
        <div>
          <p className="text-red-900 text-sm">Emergency Mode Active</p>
          <p className="text-red-700 text-xs">Your location is being shared with reactors</p>
        </div>
      </div>

      {/* Messages */}
      <div className="flex-1 overflow-y-auto p-4 space-y-4">
        {messages.map((message) => (
          <div key={message.id}>
            {message.type === 'ai' ? (
              <div className="flex gap-2 items-start">
                <div className="bg-blue-600 rounded-full p-2 flex-shrink-0">
                  <AlertCircle className="w-4 h-4 text-white" />
                </div>
                <div className="flex-1">
                  <div className="bg-white rounded-2xl rounded-tl-sm shadow-md p-4 max-w-[85%]">
                    <p className="text-gray-900">{message.text}</p>
                  </div>
                  {message.options && (
                    <div className="mt-2 flex flex-wrap gap-2">
                      {message.options.map((option) => (
                        <button
                          key={option}
                          onClick={() => {
                            if (step === 'need') {
                              handleNeedSelect(option);
                            } else if (step === 'photo') {
                              if (option === 'Upload Photo') {
                                handlePhotoUpload();
                              } else {
                                handleSkipPhoto();
                              }
                            }
                          }}
                          className="bg-blue-100 hover:bg-blue-200 text-blue-700 px-4 py-2 rounded-full text-sm transition-colors"
                        >
                          {option}
                        </button>
                      ))}
                    </div>
                  )}
                  <p className="text-gray-500 text-xs mt-1">
                    {message.timestamp.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })}
                  </p>
                </div>
              </div>
            ) : (
              <div className="flex justify-end">
                <div>
                  <div className="bg-blue-600 text-white rounded-2xl rounded-tr-sm shadow-md p-4 max-w-[85%]">
                    <p>{message.text}</p>
                  </div>
                  <p className="text-gray-500 text-xs mt-1 text-right">
                    {message.timestamp.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })}
                  </p>
                </div>
              </div>
            )}
          </div>
        ))}
        <div ref={messagesEndRef} />
      </div>

      {/* Input Area */}
      <div className="bg-white border-t border-gray-200 p-4">
        <div className="flex items-center gap-2">
          <button className="text-gray-500 hover:text-gray-700 p-2">
            <Camera className="w-6 h-6" />
          </button>
          <button className="text-gray-500 hover:text-gray-700 p-2">
            <Image className="w-6 h-6" />
          </button>
          <Input
            type="text"
            placeholder="Type a message..."
            value={inputText}
            onChange={(e) => setInputText(e.target.value)}
            onKeyPress={(e) => e.key === 'Enter' && handleSendMessage()}
            className="flex-1 h-10 border-gray-300 rounded-full"
          />
          <button className="text-gray-500 hover:text-gray-700 p-2">
            <Mic className="w-6 h-6" />
          </button>
          <button
            onClick={handleSendMessage}
            className="bg-blue-600 hover:bg-blue-700 text-white rounded-full p-2"
          >
            <Send className="w-5 h-5" />
          </button>
        </div>
      </div>
    </div>
  );
}

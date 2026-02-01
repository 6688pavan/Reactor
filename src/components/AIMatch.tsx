import React, { useState } from 'react';
import { Card } from './ui/card';
import { Button } from './ui/button';
import { Badge } from './ui/badge';
import { Progress } from './ui/progress';
import {
  Target,
  TrendingUp,
  MapPin,
  Clock,
  CheckCircle2,
  AlertCircle,
  Navigation,
  Zap,
  Award,
  Users,
} from 'lucide-react';

export function AIMatch() {
  const [selectedMatch, setSelectedMatch] = useState<any>(null);

  const aiRecommendations = [
    {
      id: 1,
      victimName: 'Sarah Johnson',
      needType: 'Medical',
      urgency: 'high',
      distance: '0.5 km',
      matchScore: 95,
      reasons: [
        'Closest reactor with medical expertise',
        'Currently available',
        'High success rate in similar cases',
      ],
      time: '2 min ago',
    },
    {
      id: 2,
      victimName: 'Michael Chen',
      needType: 'Food',
      urgency: 'medium',
      distance: '1.2 km',
      matchScore: 88,
      reasons: [
        'On your usual route',
        'Food supplies available nearby',
        'Moderate priority, good fit',
      ],
      time: '5 min ago',
    },
    {
      id: 3,
      victimName: 'Emma Williams',
      needType: 'Shelter',
      urgency: 'high',
      distance: '0.8 km',
      matchScore: 92,
      reasons: [
        'Shelter expertise match',
        'Close to your current location',
        'High urgency case',
      ],
      time: '8 min ago',
    },
  ];

  const yourStats = {
    totalMatches: 32,
    successRate: 94,
    avgResponseTime: '12 min',
    aiAccuracy: 96,
  };

  const getMatchColor = (score: number) => {
    if (score >= 90) return 'text-green-600';
    if (score >= 75) return 'text-yellow-600';
    return 'text-orange-600';
  };

  const getMatchBgColor = (score: number) => {
    if (score >= 90) return 'bg-green-100';
    if (score >= 75) return 'bg-yellow-100';
    return 'bg-orange-100';
  };

  return (
    <div className="min-h-screen bg-gray-50 pb-20">
      {/* Header */}
      <div className="bg-gradient-to-r from-blue-600 to-purple-600 text-white p-4 pb-6">
        <div className="flex items-center gap-3 mb-4">
          <div className="bg-white/20 rounded-full p-2">
            <Target className="w-6 h-6" />
          </div>
          <div>
            <h2 className="text-white">AI Match</h2>
            <p className="text-blue-100 text-sm">Smart victim-reactor pairing</p>
          </div>
        </div>

        {/* Stats Cards */}
        <div className="grid grid-cols-2 gap-3">
          <Card className="bg-white/10 backdrop-blur border-white/20 p-3">
            <div className="flex items-center gap-2 mb-1">
              <Zap className="w-4 h-4 text-yellow-300" />
              <span className="text-xs text-blue-100">AI Accuracy</span>
            </div>
            <p className="text-white text-xl">{yourStats.aiAccuracy}%</p>
          </Card>
          <Card className="bg-white/10 backdrop-blur border-white/20 p-3">
            <div className="flex items-center gap-2 mb-1">
              <TrendingUp className="w-4 h-4 text-green-300" />
              <span className="text-xs text-blue-100">Success Rate</span>
            </div>
            <p className="text-white text-xl">{yourStats.successRate}%</p>
          </Card>
        </div>
      </div>

      <div className="p-4 space-y-4 -mt-2">
        {/* How It Works */}
        <Card className="p-4 border-purple-200 bg-purple-50">
          <div className="flex items-start gap-3">
            <div className="bg-purple-600 rounded-full p-2">
              <Target className="w-5 h-5 text-white" />
            </div>
            <div className="flex-1">
              <h3 className="text-gray-900 mb-2">How AI Matching Works</h3>
              <ul className="text-sm text-gray-700 space-y-1">
                <li className="flex items-start gap-2">
                  <span className="text-purple-600 mt-0.5">•</span>
                  <span>Analyzes your skills, location, and availability</span>
                </li>
                <li className="flex items-start gap-2">
                  <span className="text-purple-600 mt-0.5">•</span>
                  <span>Matches you with victims based on urgency and needs</span>
                </li>
                <li className="flex items-start gap-2">
                  <span className="text-purple-600 mt-0.5">•</span>
                  <span>Optimizes response time and resource allocation</span>
                </li>
              </ul>
            </div>
          </div>
        </Card>

        {/* AI Recommendations */}
        <div>
          <div className="flex items-center justify-between mb-3">
            <h3 className="text-gray-900">Top Matches for You</h3>
            <Badge variant="secondary" className="gap-1">
              <Zap className="w-3 h-3" />
              AI Powered
            </Badge>
          </div>

          <div className="space-y-3">
            {aiRecommendations.map((match) => (
              <Card
                key={match.id}
                className="p-4 cursor-pointer hover:shadow-lg transition-all"
                onClick={() => setSelectedMatch(selectedMatch?.id === match.id ? null : match)}
              >
                {/* Header */}
                <div className="flex items-start justify-between mb-3">
                  <div className="flex-1">
                    <div className="flex items-center gap-2 mb-1">
                      <h4 className="text-gray-900">{match.victimName}</h4>
                      <Badge
                        variant="outline"
                        className={match.urgency === 'high' ? 'border-red-300 text-red-700' : 'border-orange-300 text-orange-700'}
                      >
                        {match.needType}
                      </Badge>
                    </div>
                    <div className="flex items-center gap-3 text-xs text-gray-500">
                      <span className="flex items-center gap-1">
                        <MapPin className="w-3 h-3" />
                        {match.distance}
                      </span>
                      <span className="flex items-center gap-1">
                        <Clock className="w-3 h-3" />
                        {match.time}
                      </span>
                    </div>
                  </div>
                  <div className="text-right">
                    <div className={`${getMatchBgColor(match.matchScore)} rounded-full px-3 py-1 mb-1`}>
                      <p className={`${getMatchColor(match.matchScore)} text-sm`}>
                        {match.matchScore}%
                      </p>
                    </div>
                    <p className="text-xs text-gray-600">Match</p>
                  </div>
                </div>

                {/* Match Score Progress */}
                <div className="mb-3">
                  <div className="flex items-center justify-between text-xs text-gray-600 mb-1">
                    <span>Match Confidence</span>
                    <span>{match.matchScore}%</span>
                  </div>
                  <Progress value={match.matchScore} className="h-2" />
                </div>

                {/* Expand for reasons */}
                {selectedMatch?.id === match.id && (
                  <div className="pt-3 border-t">
                    <p className="text-sm text-gray-900 mb-2">Why this match?</p>
                    <div className="space-y-2">
                      {match.reasons.map((reason, index) => (
                        <div key={index} className="flex items-start gap-2 text-sm text-gray-700">
                          <CheckCircle2 className="w-4 h-4 text-green-600 mt-0.5 flex-shrink-0" />
                          <span>{reason}</span>
                        </div>
                      ))}
                    </div>
                    <div className="grid grid-cols-2 gap-2 mt-4">
                      <Button className="bg-blue-600 hover:bg-blue-700">
                        Accept Match
                      </Button>
                      <Button variant="outline">
                        View Details
                      </Button>
                    </div>
                  </div>
                )}

                {!selectedMatch && (
                  <Button
                    variant="outline"
                    size="sm"
                    className="w-full mt-2"
                    onClick={(e) => {
                      e.stopPropagation();
                      setSelectedMatch(match);
                    }}
                  >
                    View Match Details
                  </Button>
                )}
              </Card>
            ))}
          </div>
        </div>

        {/* Performance Insights */}
        <Card className="p-4">
          <h3 className="text-gray-900 mb-4">Your AI Performance</h3>
          <div className="space-y-4">
            <div>
              <div className="flex items-center justify-between mb-2">
                <div className="flex items-center gap-2">
                  <Award className="w-4 h-4 text-blue-600" />
                  <span className="text-sm text-gray-700">Successful Matches</span>
                </div>
                <span className="text-sm text-gray-900">{yourStats.totalMatches}/32</span>
              </div>
              <Progress value={100} className="h-2" />
            </div>
            <div>
              <div className="flex items-center justify-between mb-2">
                <div className="flex items-center gap-2">
                  <Clock className="w-4 h-4 text-green-600" />
                  <span className="text-sm text-gray-700">Avg Response Time</span>
                </div>
                <span className="text-sm text-gray-900">{yourStats.avgResponseTime}</span>
              </div>
              <Progress value={75} className="h-2" />
            </div>
            <div>
              <div className="flex items-center justify-between mb-2">
                <div className="flex items-center gap-2">
                  <TrendingUp className="w-4 h-4 text-purple-600" />
                  <span className="text-sm text-gray-700">Match Accuracy</span>
                </div>
                <span className="text-sm text-gray-900">{yourStats.aiAccuracy}%</span>
              </div>
              <Progress value={yourStats.aiAccuracy} className="h-2" />
            </div>
          </div>
        </Card>

        {/* Tips */}
        <Card className="p-4 bg-blue-50 border-blue-200">
          <div className="flex items-start gap-3">
            <AlertCircle className="w-5 h-5 text-blue-600 mt-0.5" />
            <div>
              <p className="text-sm text-gray-900 mb-1">Pro Tip</p>
              <p className="text-sm text-gray-700">
                Accepting AI matches quickly improves your accuracy score and helps more victims faster!
              </p>
            </div>
          </div>
        </Card>
      </div>
    </div>
  );
}

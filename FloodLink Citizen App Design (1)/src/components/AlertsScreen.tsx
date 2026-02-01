import React, { useState } from "react";
import {
  ArrowLeft,
  AlertTriangle,
  AlertCircle,
  Info,
  Filter,
  Plus,
  Home,
  Map,
  GraduationCap,
  Users,
  Clock,
  MapPin,
} from "lucide-react";
import { Button } from "./ui/button";
import { Screen } from "../App";

interface AlertsScreenProps {
  onNavigate: (screen: Screen) => void;
}

interface Alert {
  id: string;
  title: string;
  description: string;
  severity: "critical" | "high" | "medium" | "low";
  type: string;
  location: string;
  time: string;
  verified: boolean;
}

const mockAlerts: Alert[] = [
  {
    id: "1",
    title: "Flash Flood Warning",
    description:
      "Severe flooding expected in Riverside District. Immediate evacuation recommended.",
    severity: "critical",
    type: "Flood Warning",
    location: "Riverside District",
    time: "5 min ago",
    verified: true,
  },
  {
    id: "2",
    title: "Emergency Shelter Opened",
    description:
      "Community Center now accepting evacuees. Food and medical aid available.",
    severity: "high",
    type: "Shelter",
    location: "Downtown Community Center",
    time: "15 min ago",
    verified: true,
  },
  {
    id: "3",
    title: "Road Closure",
    description:
      "Main Street bridge closed due to rising water levels. Use alternate routes.",
    severity: "medium",
    type: "Road Closure",
    location: "Main Street Bridge",
    time: "32 min ago",
    verified: true,
  },
  {
    id: "4",
    title: "Heavy Rainfall Alert",
    description:
      "Moderate to heavy rainfall expected in next 6-12 hours. Stay alert.",
    severity: "medium",
    type: "Weather",
    location: "Citywide",
    time: "1 hour ago",
    verified: true,
  },
  {
    id: "5",
    title: "Water Level Rising",
    description:
      "River water level at 12 feet and rising. Monitor updates closely.",
    severity: "high",
    type: "River Alert",
    location: "East River",
    time: "2 hours ago",
    verified: true,
  },
];

export default function AlertsScreen({
  onNavigate,
}: AlertsScreenProps) {
  const [filterSeverity, setFilterSeverity] = useState<
    string | null
  >(null);
  const [showFilter, setShowFilter] = useState(false);

  const getSeverityColor = (severity: string) => {
    switch (severity) {
      case "critical":
        return "bg-red-100 text-red-700 border-red-500";
      case "high":
        return "bg-orange-100 text-orange-700 border-orange-500";
      case "medium":
        return "bg-yellow-100 text-yellow-700 border-yellow-500";
      case "low":
        return "bg-blue-100 text-blue-700 border-blue-500";
      default:
        return "bg-gray-100 text-gray-700 border-gray-500";
    }
  };

  const getSeverityIcon = (severity: string) => {
    switch (severity) {
      case "critical":
      case "high":
        return <AlertTriangle className="w-5 h-5" />;
      case "medium":
        return <AlertCircle className="w-5 h-5" />;
      default:
        return <Info className="w-5 h-5" />;
    }
  };

  const filteredAlerts = filterSeverity
    ? mockAlerts.filter(
        (alert) => alert.severity === filterSeverity,
      )
    : mockAlerts;

  return (
    <div className="h-screen bg-gray-50 flex flex-col relative">
      {/* Header */}
      <div className="bg-gradient-to-r from-orange-600 to-orange-700 px-4 py-3 shadow-lg flex items-center gap-3 relative z-20">
        <button
          onClick={() => onNavigate("dashboard")}
          className="text-white"
        >
          <ArrowLeft className="w-6 h-6" />
        </button>
        <div className="flex-1">
          <h2 className="text-white">Alerts & Warnings</h2>
          <p className="text-orange-100 text-sm">
            {filteredAlerts.length} active alerts
          </p>
        </div>
        <button
          onClick={() => setShowFilter(!showFilter)}
          className="bg-white/20 text-white rounded-full p-2"
        >
          <Filter className="w-5 h-5" />
        </button>
      </div>

      {/* Filter Panel */}
      {showFilter && (
        <div className="absolute top-16 right-4 bg-white rounded-2xl shadow-2xl p-4 z-30 w-64">
          <h3 className="text-gray-900 mb-3">
            Filter by Severity
          </h3>
          <div className="space-y-2">
            <button
              onClick={() => setFilterSeverity(null)}
              className={`w-full text-left px-3 py-2 rounded-lg ${
                filterSeverity === null
                  ? "bg-blue-100 text-blue-700"
                  : "hover:bg-gray-100"
              }`}
            >
              All Alerts
            </button>
            <button
              onClick={() => setFilterSeverity("critical")}
              className={`w-full text-left px-3 py-2 rounded-lg ${
                filterSeverity === "critical"
                  ? "bg-red-100 text-red-700"
                  : "hover:bg-gray-100"
              }`}
            >
              Critical
            </button>
            <button
              onClick={() => setFilterSeverity("high")}
              className={`w-full text-left px-3 py-2 rounded-lg ${
                filterSeverity === "high"
                  ? "bg-orange-100 text-orange-700"
                  : "hover:bg-gray-100"
              }`}
            >
              High
            </button>
            <button
              onClick={() => setFilterSeverity("medium")}
              className={`w-full text-left px-3 py-2 rounded-lg ${
                filterSeverity === "medium"
                  ? "bg-yellow-100 text-yellow-700"
                  : "hover:bg-gray-100"
              }`}
            >
              Medium
            </button>
          </div>
        </div>
      )}

      {/* Alerts List */}
      <div className="flex-1 overflow-y-auto p-4 pb-20 space-y-3">
        {filteredAlerts.map((alert) => (
          <div
            key={alert.id}
            className={`bg-white rounded-2xl shadow-md border-l-4 ${getSeverityColor(alert.severity)} overflow-hidden`}
          >
            <div className="p-4">
              {/* Alert Header */}
              <div className="flex items-start gap-3 mb-3">
                <div
                  className={`rounded-full p-2 ${getSeverityColor(alert.severity)}`}
                >
                  {getSeverityIcon(alert.severity)}
                </div>
                <div className="flex-1">
                  <div className="flex items-start justify-between mb-1">
                    <h3 className="text-gray-900">
                      {alert.title}
                    </h3>
                    {alert.verified && (
                      <span className="bg-green-100 text-green-700 text-xs px-2 py-1 rounded-full">
                        Verified
                      </span>
                    )}
                  </div>
                  <div className="flex items-center gap-2 text-gray-600 text-sm mb-2">
                    <span className="bg-gray-100 px-2 py-0.5 rounded text-xs">
                      {alert.type}
                    </span>
                  </div>
                </div>
              </div>

              {/* Alert Body */}
              <p className="text-gray-700 text-sm mb-3">
                {alert.description}
              </p>

              {/* Alert Footer */}
              <div className="flex items-center justify-between text-sm text-gray-600">
                <div className="flex items-center gap-1">
                  <MapPin className="w-4 h-4" />
                  <span>{alert.location}</span>
                </div>
                <div className="flex items-center gap-1">
                  <Clock className="w-4 h-4" />
                  <span>{alert.time}</span>
                </div>
              </div>
            </div>
          </div>
        ))}
      </div>

      {/* Submit Alert Button */}
      <button className="fixed bottom-20 right-6 bg-orange-600 text-white rounded-full p-4 shadow-2xl hover:bg-orange-700 transition-colors z-10">
        <Plus className="w-6 h-6" />
      </button>

      {/* Bottom Navigation */}
      <div className="fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200 shadow-lg">
        <div className="max-w-md mx-auto flex items-center justify-around py-3 px-2">
          <button
            onClick={() => onNavigate("dashboard")}
            className="flex flex-col items-center gap-1 text-gray-500"
          >
            <Home className="w-6 h-6" />
            <span className="text-xs">Home</span>
          </button>
          <button
            onClick={() => onNavigate("map")}
            className="flex flex-col items-center gap-1 text-gray-500"
          >
            <Map className="w-6 h-6" />
            <span className="text-xs">Map</span>
          </button>
          <button
            onClick={() => onNavigate("alerts")}
            className="flex flex-col items-center gap-1 text-orange-600"
          >
            <AlertTriangle className="w-6 h-6" />
            <span className="text-xs">Alerts</span>
          </button>
          <button
            onClick={() => onNavigate("training")}
            className="flex flex-col items-center gap-1 text-gray-500"
          >
            <GraduationCap className="w-6 h-6" />
            <span className="text-xs">Training</span>
          </button>
          <button
            onClick={() => onNavigate("community")}
            className="flex flex-col items-center gap-1 text-gray-500"
          >
            <Users className="w-6 h-6" />
            <span className="text-xs">Community</span>
          </button>
        </div>
      </div>
    </div>
  );
}
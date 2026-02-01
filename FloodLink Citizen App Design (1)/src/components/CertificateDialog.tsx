import React, { useRef } from 'react';
import { motion } from 'motion/react';
import { Dialog, DialogContent } from './ui/dialog';
import { Button } from './ui/button';
import { Download, Share2, Award, Star, Sparkles } from 'lucide-react';

interface CertificateDialogProps {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  moduleName: string;
  userName?: string;
  xpEarned: number;
  badgeColor: string;
  badgeIcon: string;
}

export default function CertificateDialog({
  open,
  onOpenChange,
  moduleName,
  userName = "Flood Hero",
  xpEarned,
  badgeColor,
  badgeIcon
}: CertificateDialogProps) {
  const certificateRef = useRef<HTMLDivElement>(null);
  const currentDate = new Date().toLocaleDateString('en-US', { 
    year: 'numeric', 
    month: 'long', 
    day: 'numeric' 
  });

  const handleDownload = () => {
    // In a real app, this would generate a PDF or image
    alert('Certificate download would happen here! 📜');
  };

  const handleShare = () => {
    // In a real app, this would open share options
    alert('Share your achievement on social media! 🎉');
  };

  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent className="max-w-2xl p-0 bg-transparent border-none">
        <motion.div
          initial={{ scale: 0.8, opacity: 0 }}
          animate={{ scale: 1, opacity: 1 }}
          transition={{ type: "spring", duration: 0.6 }}
          className="relative"
        >
          {/* Certificate */}
          <div
            ref={certificateRef}
            className="bg-gradient-to-br from-amber-50 via-white to-amber-50 rounded-2xl shadow-2xl border-8 border-double border-amber-400 p-8 relative overflow-hidden"
          >
            {/* Decorative corners */}
            <div className="absolute top-4 left-4 text-amber-400 text-4xl">✦</div>
            <div className="absolute top-4 right-4 text-amber-400 text-4xl">✦</div>
            <div className="absolute bottom-4 left-4 text-amber-400 text-4xl">✦</div>
            <div className="absolute bottom-4 right-4 text-amber-400 text-4xl">✦</div>

            {/* Background pattern */}
            <div className="absolute inset-0 opacity-5">
              <div className="absolute inset-0" style={{
                backgroundImage: 'radial-gradient(circle, #d97706 1px, transparent 1px)',
                backgroundSize: '20px 20px'
              }} />
            </div>

            {/* Content */}
            <div className="relative z-10 text-center space-y-6">
              {/* Header */}
              <div>
                <motion.div
                  animate={{ rotate: [0, 5, -5, 0] }}
                  transition={{ duration: 2, repeat: Infinity, repeatDelay: 3 }}
                  className="inline-block text-6xl mb-4"
                >
                  🦖
                </motion.div>
                <h2 className="text-4xl bg-gradient-to-r from-amber-600 to-orange-600 bg-clip-text text-transparent mb-2">
                  Certificate of Achievement
                </h2>
                <div className="flex items-center justify-center gap-2">
                  <Star className="w-4 h-4 text-amber-500 fill-amber-500" />
                  <p className="text-amber-700 text-sm">Reactor Training Academy</p>
                  <Star className="w-4 h-4 text-amber-500 fill-amber-500" />
                </div>
              </div>

              {/* Divider */}
              <div className="flex items-center justify-center gap-2">
                <div className="h-px bg-amber-300 flex-1 max-w-20" />
                <Sparkles className="w-5 h-5 text-amber-500" />
                <div className="h-px bg-amber-300 flex-1 max-w-20" />
              </div>

              {/* Body */}
              <div className="space-y-4">
                <p className="text-gray-600">This certifies that</p>
                <p className="text-3xl text-gray-900">{userName}</p>
                <p className="text-gray-600">has successfully completed</p>
                <p className="text-2xl text-purple-600 px-4">{moduleName}</p>
                <p className="text-gray-600">and demonstrated exceptional dedication to flood safety education</p>
              </div>

              {/* Badge */}
              <motion.div
                animate={{ scale: [1, 1.1, 1] }}
                transition={{ duration: 2, repeat: Infinity }}
                className="py-4"
              >
                <div className={`inline-block ${badgeColor} rounded-full p-6 shadow-xl border-4 border-white`}>
                  <div className="text-5xl">{badgeIcon}</div>
                </div>
                <p className="text-amber-700 mt-3">+{xpEarned} XP Earned</p>
              </motion.div>

              {/* Footer */}
              <div className="border-t border-amber-200 pt-4 mt-6">
                <div className="flex items-center justify-between text-sm text-gray-600">
                  <div>
                    <p className="text-xs text-gray-400">Date of Completion</p>
                    <p>{currentDate}</p>
                  </div>
                  <div className="text-center">
                    <div className="text-4xl mb-1">🏆</div>
                    <p className="text-xs text-gray-400">Achievement Unlocked</p>
                  </div>
                  <div>
                    <p className="text-xs text-gray-400">Certified by</p>
                    <p>Rex 🦖</p>
                  </div>
                </div>
              </div>
            </div>
          </div>

          {/* Action Buttons */}
          <div className="flex gap-3 mt-4">
            <Button
              onClick={handleDownload}
              className="flex-1 bg-gradient-to-r from-amber-500 to-orange-500 hover:from-amber-600 hover:to-orange-600 text-white gap-2"
            >
              <Download className="w-4 h-4" />
              Download Certificate
            </Button>
            <Button
              onClick={handleShare}
              className="flex-1 bg-gradient-to-r from-blue-500 to-purple-500 hover:from-blue-600 hover:to-purple-600 text-white gap-2"
            >
              <Share2 className="w-4 h-4" />
              Share Achievement
            </Button>
          </div>

          <div className="text-center mt-4">
            <Button
              variant="ghost"
              onClick={() => onOpenChange(false)}
              className="text-white hover:bg-white/20"
            >
              Continue Training 🎓
            </Button>
          </div>
        </motion.div>
      </DialogContent>
    </Dialog>
  );
}

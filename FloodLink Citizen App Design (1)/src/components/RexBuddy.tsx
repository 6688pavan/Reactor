import React from 'react';
import { motion } from 'motion/react';

interface RexBuddyProps {
  size?: 'small' | 'medium' | 'large';
  animate?: boolean;
  message?: string;
}

export default function RexBuddy({ size = 'medium', animate = true, message }: RexBuddyProps) {
  const sizeClasses = {
    small: 'text-4xl',
    medium: 'text-6xl',
    large: 'text-8xl'
  };

  const rexEmoji = '🦖';

  return (
    <div className="relative inline-block">
      {animate ? (
        <motion.div
          animate={{
            rotate: [-5, 5, -5, 5, 0],
            scale: [1, 1.1, 1, 1.1, 1]
          }}
          transition={{
            duration: 2,
            repeat: Infinity,
            repeatDelay: 3
          }}
          className={sizeClasses[size]}
        >
          {rexEmoji}
        </motion.div>
      ) : (
        <div className={sizeClasses[size]}>{rexEmoji}</div>
      )}
      
      {message && (
        <motion.div
          initial={{ opacity: 0, y: 10 }}
          animate={{ opacity: 1, y: 0 }}
          className="absolute -bottom-12 left-1/2 -translate-x-1/2 bg-white px-4 py-2 rounded-xl shadow-lg border-2 border-purple-200 whitespace-nowrap"
        >
          <div className="absolute -top-2 left-1/2 -translate-x-1/2 w-4 h-4 bg-white border-l-2 border-t-2 border-purple-200 transform rotate-45" />
          <p className="text-sm text-gray-700 relative z-10">{message}</p>
        </motion.div>
      )}
    </div>
  );
}

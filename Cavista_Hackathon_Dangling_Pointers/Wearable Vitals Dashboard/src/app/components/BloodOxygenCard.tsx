import { Droplets } from 'lucide-react';

export function BloodOxygenCard() {
  const oxygenLevel = 98;
  const circumference = 2 * Math.PI * 45;
  const offset = circumference - (oxygenLevel / 100) * circumference;

  return (
    <div className="bg-white rounded-lg shadow-sm p-5">
      <div className="flex items-center gap-2 mb-3">
        <Droplets className="w-5 h-5 text-purple-600" />
        <h2 className="text-sm font-medium text-gray-900">Blood Oxygen</h2>
      </div>
      
      <div className="flex flex-col items-center justify-center py-4">
        {/* Circular progress ring */}
        <div className="relative">
          <svg width="120" height="120" className="transform -rotate-90">
            {/* Background circle */}
            <circle
              cx="60"
              cy="60"
              r="45"
              fill="none"
              stroke="#E5E7EB"
              strokeWidth="8"
            />
            {/* Progress circle */}
            <circle
              cx="60"
              cy="60"
              r="45"
              fill="none"
              stroke="#9333EA"
              strokeWidth="8"
              strokeLinecap="round"
              strokeDasharray={circumference}
              strokeDashoffset={offset}
              style={{ transition: 'stroke-dashoffset 0.5s ease' }}
            />
          </svg>
          
          {/* Center text */}
          <div className="absolute inset-0 flex flex-col items-center justify-center">
            <p className="text-3xl font-semibold text-gray-900">{oxygenLevel}%</p>
            <p className="text-xs text-gray-500">SpO2</p>
          </div>
        </div>
      </div>
    </div>
  );
}

import { Heart } from 'lucide-react';
import { AreaChart, Area, ResponsiveContainer, YAxis } from 'recharts';

export function HeartRateCard() {
  // Mock data for 24-hour heart rate trend
  const data = [
    { time: '00:00', bpm: 58 },
    { time: '02:00', bpm: 55 },
    { time: '04:00', bpm: 54 },
    { time: '06:00', bpm: 60 },
    { time: '08:00', bpm: 75 },
    { time: '10:00', bpm: 82 },
    { time: '12:00', bpm: 78 },
    { time: '14:00', bpm: 85 },
    { time: '16:00', bpm: 90 },
    { time: '18:00', bpm: 72 },
    { time: '20:00', bpm: 68 },
    { time: '22:00', bpm: 65 },
  ];

  return (
    <div className="bg-white rounded-lg shadow-sm p-5">
      <div className="flex items-center gap-2 mb-3">
        <Heart className="w-5 h-5 text-red-500" />
        <h2 className="text-sm font-medium text-gray-900">Heart Rate</h2>
      </div>
      
      <p className="text-3xl font-semibold text-gray-900 mb-1">72 BPM</p>
      <p className="text-xs text-gray-500 mb-4">Current</p>
      
      {/* Sparkline chart */}
      <div className="h-20 w-full">
        <ResponsiveContainer width="100%" height={80}>
          <AreaChart data={data} margin={{ top: 0, right: 0, left: 0, bottom: 0 }}>
            <defs>
              <linearGradient id="heartGradient" x1="0" y1="0" x2="0" y2="1">
                <stop offset="0%" stopColor="#EF4444" stopOpacity={0.3} />
                <stop offset="95%" stopColor="#EF4444" stopOpacity={0} />
              </linearGradient>
            </defs>
            <YAxis hide domain={['dataMin - 10', 'dataMax + 10']} />
            <Area
              type="monotone"
              dataKey="bpm"
              stroke="#EF4444"
              strokeWidth={2}
              fill="url(#heartGradient)"
            />
          </AreaChart>
        </ResponsiveContainer>
      </div>
    </div>
  );
}
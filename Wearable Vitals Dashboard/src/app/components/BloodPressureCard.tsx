import { Activity, TrendingUp } from 'lucide-react';

export function BloodPressureCard() {
  const systolic = 118;
  const diastolic = 78;
  const trend = 'up'; // 'up' or 'down'

  return (
    <div className="bg-white rounded-lg shadow-sm p-5">
      <div className="flex items-center gap-2 mb-3">
        <Activity className="w-5 h-5 text-pink-600" />
        <h2 className="text-sm font-medium text-gray-900">Blood Pressure</h2>
      </div>
      
      <div className="flex items-end gap-2 mb-4">
        <p className="text-3xl font-semibold text-gray-900">
          {systolic}/{diastolic}
        </p>
        <p className="text-sm text-gray-500 mb-1">mmHg</p>
      </div>
      
      {/* Trend indicator */}
      <div className="flex items-center gap-2">
        {trend === 'up' ? (
          <>
            <TrendingUp className="w-4 h-4 text-red-500" />
            <span className="text-xs text-gray-600">Slightly elevated</span>
          </>
        ) : (
          <>
            <TrendingUp className="w-4 h-4 text-green-500 rotate-180" />
            <span className="text-xs text-gray-600">Normal range</span>
          </>
        )}
      </div>
    </div>
  );
}

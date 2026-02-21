import { Footprints } from 'lucide-react';

export function StepsCard() {
  const currentSteps = 8432;
  const goalSteps = 10000;
  const progress = (currentSteps / goalSteps) * 100;

  return (
    <div className="bg-white rounded-lg shadow-sm p-5">
      <div className="flex items-center gap-2 mb-3">
        <Footprints className="w-5 h-5 text-orange-500" />
        <h2 className="text-sm font-medium text-gray-900">Activity</h2>
      </div>
      
      <p className="text-3xl font-semibold text-gray-900 mb-1">{currentSteps.toLocaleString()}</p>
      <p className="text-xs text-gray-500 mb-4">steps</p>
      
      {/* Progress bar */}
      <div className="space-y-2">
        <div className="w-full bg-gray-200 rounded-full h-2.5">
          <div
            className="bg-orange-500 h-2.5 rounded-full transition-all duration-500"
            style={{ width: `${Math.min(progress, 100)}%` }}
          />
        </div>
        <p className="text-xs text-gray-600">
          {goalSteps.toLocaleString()} daily goal • {Math.round(progress)}%
        </p>
      </div>
    </div>
  );
}

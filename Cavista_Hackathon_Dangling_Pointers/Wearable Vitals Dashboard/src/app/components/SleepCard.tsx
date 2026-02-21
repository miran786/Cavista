import { Moon } from 'lucide-react';

interface SleepStage {
  stage: 'awake' | 'light' | 'deep' | 'rem';
  percentage: number;
}

const stageColors = {
  awake: '#FCA5A5',
  light: '#93C5FD',
  deep: '#3B82F6',
  rem: '#8B5CF6',
};

const stageLabels = {
  awake: 'Awake',
  light: 'Light',
  deep: 'Deep',
  rem: 'REM',
};

export function SleepCard() {
  const totalSleep = '7h 20m';
  const stages: SleepStage[] = [
    { stage: 'awake', percentage: 8 },
    { stage: 'light', percentage: 45 },
    { stage: 'deep', percentage: 30 },
    { stage: 'rem', percentage: 17 },
  ];

  return (
    <div className="bg-white rounded-lg shadow-sm p-5 mb-4">
      <div className="flex items-center gap-2 mb-3">
        <Moon className="w-5 h-5 text-blue-600" />
        <h2 className="text-sm font-medium text-gray-900">Sleep Patterns</h2>
      </div>
      
      <p className="text-3xl font-semibold text-gray-900 mb-4">{totalSleep}</p>
      
      <div className="space-y-3">
        {/* Timeline bar chart */}
        <div className="flex h-8 rounded-full overflow-hidden">
          {stages.map((stage, index) => (
            <div
              key={index}
              style={{
                width: `${stage.percentage}%`,
                backgroundColor: stageColors[stage.stage],
              }}
            />
          ))}
        </div>
        
        {/* Legend */}
        <div className="flex flex-wrap gap-4">
          {stages.map((stage) => (
            <div key={stage.stage} className="flex items-center gap-2">
              <div
                className="w-3 h-3 rounded-full"
                style={{ backgroundColor: stageColors[stage.stage] }}
              />
              <span className="text-xs text-gray-600">
                {stageLabels[stage.stage]} ({stage.percentage}%)
              </span>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}

import { ConnectionBanner } from './components/ConnectionBanner';
import { SleepCard } from './components/SleepCard';
import { HeartRateCard } from './components/HeartRateCard';
import { BloodOxygenCard } from './components/BloodOxygenCard';
import { StepsCard } from './components/StepsCard';
import { BloodPressureCard } from './components/BloodPressureCard';
import { ChevronRight } from 'lucide-react';

export default function App() {
  return (
    <div className="min-h-screen bg-gray-50 pb-6">
      {/* Header */}
      <div className="bg-white shadow-sm sticky top-0 z-10">
        <div className="px-4 py-4">
          <h1 className="text-xl font-semibold text-gray-900">Wearable Vitals Dashboard</h1>
        </div>
      </div>

      {/* Main content */}
      <div className="px-4 py-4 max-w-md mx-auto">
        {/* Connection status */}
        <ConnectionBanner />

        {/* Sleep patterns - full width horizontal card */}
        <SleepCard />

        {/* Grid of square cards - 2 columns */}
        <div className="grid grid-cols-2 gap-4 mb-4">
          <HeartRateCard />
          <BloodOxygenCard />
        </div>

        <div className="grid grid-cols-2 gap-4 mb-6">
          <StepsCard />
          <BloodPressureCard />
        </div>

        {/* View historical data button */}
        <button className="w-full bg-white rounded-lg shadow-sm p-4 flex items-center justify-between hover:bg-gray-50 transition-colors">
          <span className="text-sm font-medium text-blue-600">View Historical Data</span>
          <ChevronRight className="w-5 h-5 text-blue-600" />
        </button>
      </div>
    </div>
  );
}

import { CheckCircle2, RefreshCw } from 'lucide-react';

export function ConnectionBanner() {
  return (
    <div className="bg-white rounded-lg shadow-sm p-4 mb-4 flex items-center justify-between">
      <div className="flex items-center gap-3">
        <CheckCircle2 className="w-5 h-5 text-green-500" />
        <div>
          <p className="text-sm text-gray-900">
            <span className="font-medium">Data Source:</span> OHealth / OnePlus Watch
          </p>
          <p className="text-xs text-gray-500">Synced Just Now</p>
        </div>
      </div>
      <RefreshCw className="w-4 h-4 text-gray-400" />
    </div>
  );
}

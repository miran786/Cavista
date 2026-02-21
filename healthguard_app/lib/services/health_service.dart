import 'package:health/health.dart';
import 'package:mobile/models/blood_pressure_reading.dart';
import 'package:mobile/models/user_vitals.dart';
import 'package:mobile/models/vital_reading.dart';

class HealthService {
  final Health _health = Health();

  // Define the required types
  final List<HealthDataType> _types = [
    HealthDataType.HEART_RATE,
    HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
    HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
    HealthDataType.BLOOD_GLUCOSE,
    HealthDataType.SLEEP_SESSION,
  ];

  Future<UserVitals?> fetchAllVitals({
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    // 1. Configure the plugin (required in newer versions)
    await _health.configure();

    // 2. Request Authorization
    bool hasPermissions = await _health.requestAuthorization(_types);
    if (!hasPermissions) {
      print("Health permissions not granted.");
      return null;
    }

    try {
      // 3. Fetch Data from Health Connect / HealthKit
      List<HealthDataPoint> rawData = await _health.getHealthDataFromTypes(
        types: _types,
        startTime: startTime,
        endTime: endTime,
      );

      // Temporary lists and maps to organize the data
      List<VitalReading<int>> heartRates = [];
      List<VitalReading<double>> bloodGlucose = [];
      List<VitalReading<int>> sleepSessions = [];

      // Maps to temporarily hold BP readings by their exact timestamp so we can pair them
      Map<DateTime, int> systolicMap = {};
      Map<DateTime, int> diastolicMap = {};

      // 4. Parse the raw data
      for (var point in rawData) {
        final timestamp = point.dateFrom;

        switch (point.type) {
          case HealthDataType.HEART_RATE:
            final value = (point.value as NumericHealthValue).numericValue
                .toInt();
            heartRates.add(VitalReading(timestamp, value));
            break;

          case HealthDataType.BLOOD_GLUCOSE:
            final value = (point.value as NumericHealthValue).numericValue
                .toDouble();
            bloodGlucose.add(VitalReading(timestamp, value));
            break;

          case HealthDataType.SLEEP_SESSION:
            final minutes = point.dateTo.difference(point.dateFrom).inMinutes;
            sleepSessions.add(VitalReading(timestamp, minutes));
            break;

          case HealthDataType.BLOOD_PRESSURE_SYSTOLIC:
            systolicMap[timestamp] = (point.value as NumericHealthValue)
                .numericValue
                .toInt();
            break;

          case HealthDataType.BLOOD_PRESSURE_DIASTOLIC:
            diastolicMap[timestamp] = (point.value as NumericHealthValue)
                .numericValue
                .toInt();
            break;

          default:
            break;
        }
      }

      // 5. Re-assemble Blood Pressure pairs
      List<BloodPressureReading> bloodPressures = [];
      systolicMap.forEach((time, sysValue) {
        if (diastolicMap.containsKey(time)) {
          bloodPressures.add(
            BloodPressureReading(
              timestamp: time,
              systolic: sysValue,
              diastolic: diastolicMap[time]!,
            ),
          );
        }
      });

      // Optional: Sort all lists chronologically (newest first)
      heartRates.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      bloodGlucose.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      sleepSessions.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      bloodPressures.sort((a, b) => b.timestamp.compareTo(a.timestamp));

      // 6. Return the clean, grouped data
      return UserVitals(
        heartRates: heartRates,
        bloodPressures: bloodPressures,
        bloodGlucose: bloodGlucose,
        sleepSessionsMinutes: sleepSessions,
      );
    } catch (e) {
      print("Error fetching vitals: $e");
      return null;
    }
  }
}

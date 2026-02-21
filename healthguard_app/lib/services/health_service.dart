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
    HealthDataType.STEPS,
    HealthDataType.ACTIVE_ENERGY_BURNED,
    HealthDataType.WORKOUT,
  ];

  Future<UserVitals?> fetchAllVitals({
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    try {
      // 1. Configure the plugin (required in newer versions)
      await _health.configure();

      // 2. Request Authorization
      // Check if Health Connect is available or needs to be installed (Android 14+ / standalone app)
      try {
        bool? hasPermissions = await _health.hasPermissions(_types);
        if (hasPermissions == null || !hasPermissions) {
          bool authorized = await _health.requestAuthorization(_types);
          if (!authorized) {
            print("Health permissions not granted or user denied.");
            return null;
          }
        }
      } catch (authError) {
        print(
          "Authorization error. Health Connect might not be installed: $authError",
        );
        return null;
      }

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
      List<VitalReading<int>> steps = [];
      List<VitalReading<double>> caloriesBurned = [];
      List<VitalReading<int>> activeMinutes = [];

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

          case HealthDataType.STEPS:
            final value = (point.value as NumericHealthValue).numericValue
                .toInt();
            steps.add(VitalReading(timestamp, value));
            break;

          case HealthDataType.ACTIVE_ENERGY_BURNED:
            final value = (point.value as NumericHealthValue).numericValue
                .toDouble();
            caloriesBurned.add(VitalReading(timestamp, value));
            break;

          case HealthDataType.WORKOUT:
            final minutes = point.dateTo.difference(point.dateFrom).inMinutes;
            activeMinutes.add(VitalReading(timestamp, minutes));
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
      steps.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      caloriesBurned.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      activeMinutes.sort((a, b) => b.timestamp.compareTo(a.timestamp));

      // 6. Return the clean, grouped data
      return UserVitals(
        heartRates: heartRates,
        bloodPressures: bloodPressures,
        bloodGlucose: bloodGlucose,
        sleepSessionsMinutes: sleepSessions,
        steps: steps,
        caloriesBurned: caloriesBurned,
        activeMinutes: activeMinutes,
      );
    } catch (e) {
      print("Error fetching vitals: $e");
      return null;
    }
  }

  Future<bool> writeMockData() async {
    final now = DateTime.now();
    try {
      bool sysSuccess = await _health.writeHealthData(
        value: 120,
        type: HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
        startTime: now.subtract(const Duration(hours: 1)),
        endTime: now,
      );
      bool diaSuccess = await _health.writeHealthData(
        value: 80,
        type: HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
        startTime: now.subtract(const Duration(hours: 1)),
        endTime: now,
      );
      bool bgSuccess = await _health.writeHealthData(
        value: 95.5,
        type: HealthDataType.BLOOD_GLUCOSE,
        startTime: now.subtract(const Duration(hours: 2)),
        endTime: now,
      );
      bool sleepSuccess = await _health.writeHealthData(
        value: 480, // 8 hours in minutes
        type: HealthDataType.SLEEP_SESSION,
        startTime: now.subtract(const Duration(hours: 10)),
        endTime: now.subtract(const Duration(hours: 2)),
      );
      bool stepsSuccess = await _health.writeHealthData(
        value: 5000,
        type: HealthDataType.STEPS,
        startTime: now.subtract(const Duration(hours: 1)),
        endTime: now,
      );
      bool caloriesSuccess = await _health.writeHealthData(
        value: 350.5,
        type: HealthDataType.ACTIVE_ENERGY_BURNED,
        startTime: now.subtract(const Duration(hours: 1)),
        endTime: now,
      );

      return sysSuccess &&
          diaSuccess &&
          bgSuccess &&
          sleepSuccess &&
          stepsSuccess &&
          caloriesSuccess;
    } catch (e) {
      print("Error writing mock data: $e");
      return false;
    }
  }
}

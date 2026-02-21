import 'package:mobile/models/blood_pressure_reading.dart';
import 'package:mobile/models/vital_reading.dart';

class UserVitals {
  final List<VitalReading<int>> heartRates;
  final List<BloodPressureReading> bloodPressures;
  final List<VitalReading<double>> bloodGlucose;
  final List<VitalReading<int>> sleepSessionsMinutes;
  final List<VitalReading<int>> steps;
  final List<VitalReading<double>> caloriesBurned;
  final List<VitalReading<int>> activeMinutes;

  UserVitals({
    required this.heartRates,
    required this.bloodPressures,
    required this.bloodGlucose,
    required this.sleepSessionsMinutes,
    required this.steps,
    required this.caloriesBurned,
    required this.activeMinutes,
  });
}

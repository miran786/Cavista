import 'package:mobile/models/blood_pressure_reading.dart';
import 'package:mobile/models/vital_reading.dart';

class UserVitals {
  final List<VitalReading<int>> heartRates;
  final List<BloodPressureReading> bloodPressures;
  final List<VitalReading<double>> bloodGlucose;
  final List<VitalReading<int>> sleepSessionsMinutes;

  UserVitals({
    required this.heartRates,
    required this.bloodPressures,
    required this.bloodGlucose,
    required this.sleepSessionsMinutes,
  });
}

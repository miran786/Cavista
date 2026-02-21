import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mobile/models/user_vitals.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8000';

  Future<bool> syncVitals(UserVitals vitals) async {
    try {
      final payload = {
        "user_id": "test_user_123",
        "heart_rate": vitals.heartRates.isNotEmpty
            ? vitals.heartRates.first.value
            : 0,
        "blood_pressure": vitals.bloodPressures.isNotEmpty
            ? "${vitals.bloodPressures.first.systolic}/${vitals.bloodPressures.first.diastolic}"
            : "0/0",
        "blood_glucose": vitals.bloodGlucose.isNotEmpty
            ? vitals.bloodGlucose.first.value
            : 0.0,
        "sleep_minutes": vitals.sleepSessionsMinutes.isNotEmpty
            ? vitals.sleepSessionsMinutes.first.value
            : 0,
        "steps": vitals.steps.isNotEmpty ? vitals.steps.first.value : 0,
        "calories_burned": vitals.caloriesBurned.isNotEmpty
            ? vitals.caloriesBurned.first.value
            : 0.0,
        "active_minutes": vitals.activeMinutes.isNotEmpty
            ? vitals.activeMinutes.first.value
            : 0,
      };

      final response = await http.post(
        Uri.parse('$baseUrl/vitals/'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(payload),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        print('Error syncing vitals: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Exception syncing vitals: $e');
      return false;
    }
  }
}

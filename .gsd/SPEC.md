# SPEC.md — Project Specification

> **Status**: `DRAFT` (Pending user approval)

## Vision
To create an intelligent health companion that empowers users to take proactive control of their well-being. By leveraging mobile health data (Heart Rate, Blood Pressure, Blood Glucose) and AI-driven analysis, the app provides real-time monitoring and preventive insights to reduce the risk of chronic health conditions.

## Goals
1. **Seamless Data Integration**: Automate the collection of health vitals from Health Connect (Android) and HealthKit (iOS) via the Flutter app.
2. **AI-Driven Risk Analysis**: Implement an AI layer to analyze trends in vitals (e.g., identifying early signs of hypertension or glycemic variability).
3. **Actionable Insights**: Provide users with personalized, preventive recommendations based on their health data trends.
4. **Secure Cloud Persistence**: Ensure all health data is securely stored and managed via Supabase with proper user authentication.

## Non-Goals (Out of Scope)
- **Medical Diagnosis**: The app is for companion/preventive purposes only and will not provide formal medical diagnoses.
- **Emergency Response**: Not intended as a life-saving device for acute emergencies.
- **Third-Party Wearable Hardware**: The initial version will rely on standard OS-level health aggregators (Health Connect/HealthKit) rather than direct Bluetooth pairing with specific devices.

## Users
- **Health-Conscious Individuals**: People who want to track their fitness and health trends over time.
- **At-Risk Patients**: Individuals with pre-existing conditions (like early-stage hypertension or pre-diabetes) who need a simple way to monitor daily vitals.

## Constraints
- **Technical**: Must use Flutter for cross-platform mobile and FastAPI for the backend.
- **Platform**: Initial support focused on Android and iOS.
- **Privacy**: Must handle sensitive health data with high security (Supabase Auth/RLS).

## Success Criteria
- [ ] Successful sync of Heart Rate and Blood Pressure data from mobile to Supabase.
- [ ] AI module generates at least one accurate "health trend alert" based on historical data.
- [ ] User dashboard displays chronological vitals with trend visualization.

---
phase: 1
plan: 2
wave: 1
---

# Plan 1.2: Flutter Health Connect Permissions

## Objective
Configure the Android manifest to request necessary Health Connect permissions, allowing the `health_service.dart` module to successfully read vitals synced from OHealth/OnePlus Watch (REQ-01).

## Context
- .gsd/phases/1/RESEARCH.md
- d:\App_new\healthguard_app\android\app\src\main\AndroidManifest.xml

## Tasks

<task type="auto">
  <name>Configure Android Permissions</name>
  <files>
    d:\App_new\healthguard_app\android\app\src\main\AndroidManifest.xml
  </files>
  <action>
    Add the required Health Connect `uses-permission` tags into the manifest:
    - `android.permission.health.READ_HEART_RATE`
    - `android.permission.health.READ_BLOOD_PRESSURE`
    - `android.permission.health.READ_BLOOD_GLUCOSE`
    - `android.permission.health.READ_SLEEP`
    Also, ensure the privacy policy intent filter (`androidx.health.ACTION_SHOW_PERMISSIONS_RATIONALE`) is within the main `<activity>`. Note: use standard Health Connect permissions matching `health: ^13.0.0` requirements.
  </action>
  <verify>powershell -Command "Select-String -Path d:\App_new\healthguard_app\android\app\src\main\AndroidManifest.xml -Pattern 'health.READ_HEART_RATE'"</verify>
  <done>Android configuration allows requesting the 4 primary vitals from Health Connect.</done>
</task>

<task type="auto">
  <name>Initialize Permissions in Flutter</name>
  <files>
    d:\App_new\healthguard_app\lib\main.dart
    d:\App_new\healthguard_app\lib\services\health_service.dart
  </files>
  <action>
    Update the boilerplate `main.dart` to instantiate `HealthService` and provide a button to initialize the authorization request for Health Connect. Provide visual feedback if permissions are granted.
  </action>
  <verify>flutter analyze lib/main.dart</verify>
  <done>The Flutter app has a functional button that prompts the OS-level Health Connect permission dialog.</done>
</task>

## Success Criteria
- [ ] Health Connect permission dialog appears when triggered in the Android emulator.
- [ ] AndroidManifest.xml correctly defines the 4 necessary READ permissions.

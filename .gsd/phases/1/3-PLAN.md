---
phase: 1
plan: 3
wave: 2
---

# Plan 1.3: Mobile Dashboard & API Integration

## Objective
Connect the Flutter frontend to the FastAPI backend to fulfill the end-to-end multi-vital sync (REQ-02) and build basic dashboard visualizations.

## Context
- .gsd/ROADMAP.md
- d:\App_new\healthguard_app\lib\services\health_service.dart
- d:\App_new\healthguard_app\lib\main.dart

## Tasks

<task type="auto">
  <name>Implement API Sync Logic</name>
  <files>
    d:\App_new\healthguard_app\lib\services\api_service.dart
  </files>
  <action>
    Create a new `ApiService` class acting as the bridge between mobile and FastAPI.
    - Implement a `syncVitals` method that takes `UserVitals` (from `HealthService`) and POSTs it to the `/vitals/` endpoint.
    - Setup basic REST communication using the standard `http` package (add dependency if missing).
  </action>
  <verify>flutter analyze lib/services/api_service.dart</verify>
  <done>Mobile application can encode and POST fetched vitals to the backend.</done>
</task>

<task type="auto">
  <name>Develop Vitals Dashboard</name>
  <files>
    d:\App_new\healthguard_app\lib\main.dart
  </files>
  <action>
    Replace the counter UI with a multi-modal dashboard.
    - Create cards/tiles for displaying the latest fetched value for Heart Rate, Blood Pressure, Blood Glucose, and Sleep.
    - Include a "Sync with Server" button that invokes `HealthService.fetchAllVitals` and passes results to `ApiService.syncVitals`.
  </action>
  <verify>flutter analyze lib/main.dart</verify>
  <done>A basic user interface visualizes the 4 primary vitals locally.</done>
</task>

## Success Criteria
- [ ] User can see their Health Connect data displayed on the dashboard UI.
- [ ] Pushing "Sync with Server" successfully transmits the payload to backend over HTTP.

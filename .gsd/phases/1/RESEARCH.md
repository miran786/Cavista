# RESEARCH.md — Phase 1 (Foundation & Vitals Sync)

## Objective
Determine the technical approach for syncing vital signs (Heart Rate, Blood Pressure, Blood Glucose, Sleep) from a OnePlus Watch (via OHealth) to the Flutter application `healthguard_app`.

## Discovery Level: 2 (Standard Research)

### 1. The OnePlus / OHealth Data Pathway
- **Device**: OnePlus Watch
- **Companion App**: OHealth (Android)
- **Aggregator**: OHealth natively syncs its collected data to Android **Health Connect**.
- **Strategy**: The Flutter application does *not* need to integrate with a proprietary OnePlus SDK. It only needs to integrate robustly with **Health Connect**. By reading from Health Connect, the app will automatically access the OHealth data.

### 2. Flutter Integration (`health` package)
- The project currently uses `health: ^13.0.0` in `pubspec.yaml`.
- Health version 13.0.0 relies on Health Connect for Android. Google Fit is deprecated for this purpose. 

#### Configuration Requirements for Android (Health Connect):
To successfully read from Health Connect, the Android `AndroidManifest.xml` must declare:
1. `health_permissions` array (XML resource file) defining read access for:
   - `androidx.health.permissions.READ_HEART_RATE`
   - `androidx.health.permissions.READ_BLOOD_PRESSURE`
   - `androidx.health.permissions.READ_BLOOD_GLUCOSE`
   - `androidx.health.permissions.READ_SLEEP`
2. An intent filter to handle the privacy policy intent.
3. The specific permission uses in the manifest.

### 3. Backend Sync Strategy
- The `healthguard_app` must pull this data periodically or on app-open.
- For Phase 1, the sync will happen on app launch or via a manual "Sync" button to ensure reliability before moving to complex background workers (which are often killed by Android OEMs like OnePlus).
- Data will be sent securely to the FastAPI `/vitals/` endpoint.

## Conclusion
The technical path is clear and well-documented by the `health` package. The plan will focus on configuring the Android manifest for Health Connect, implementing the Flutter dart logic to request these specific permissions, and building the API push mechanism to the backend.

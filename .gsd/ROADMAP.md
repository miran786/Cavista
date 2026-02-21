# ROADMAP.md

> **Current Phase**: Not started
> **Milestone**: v1.0 (MVP)

## Must-Haves (from SPEC)
- [ ] Secure User Authentication (Supabase).
- [ ] Real-time Vitals Sync from Health Connect/HealthKit.
- [ ] Backend API for Vitals Storage & Retrieval.
- [ ] Basic AI Trend Analysis (Heuristic or ML-based).
- [ ] Vitals History & Visualization Dashboard.

## Phases

### Phase 1: Foundation & Auth
**Status**: ⬜ Not Started
**Objective**: Establish secure authentication and basic backend infrastructure.
**Tasks**:
- Configure Supabase Auth.
- Implement Login/Signup screens in Flutter.
- Set up Backend middleware for Auth verification.

### Phase 2: Vitals Sync & Storage
**Status**: ⬜ Not Started
**Objective**: Build the data pipeline from mobile sensors to the database.
**Tasks**:
- Implement `HealthService` permissions handling.
- Build background sync for vitals (Heart Rate, BP).
- Create Backend endpoints for batch vital uploads.

### Phase 3: AI Analysis Layer
**Status**: ⬜ Not Started
**Objective**: Implement the "AI-Driven" core of the application.
**Tasks**:
- Create an analysis engine to identify trends (e.g., rising resting heart rate).
- Implement personalized alert generation.
- Integrate a basic LLM or heuristic model for "Health Tips".

### Phase 4: visualization & Polish
**Status**: ⬜ Not Started
**Objective**: Deliver a premium user experience for health tracking.
**Tasks**:
- Build a chart-based dashboard for vitals.
- Implement push notifications for health alerts.
- Final UI/UX polish and bug fixes.

# ROADMAP.md

> **Current Phase**: Not started
> **Milestone**: v1.0 (Advanced Health Sync)
> **Milestone**: v2.0 (AI-Driven Prediction & Coaching)

## Must-Haves (from SPEC)
- [ ] Multi-Vital Wearable Sync (HR, BP, Glucose, Sleep).
- [ ] Predictive Risk Module for Cardiac/Diabetes alerts.
- [ ] Virtual Health Assistant (LLM-based) for triage & reminders.
- [ ] Smart Alert system for caregivers.
- [ ] Personalized Diet & Lifestyle Coaching engine.

## Phases

### Phase 1: Foundation & Vitals Sync (OnePlus/Health Connect)
**Status**: ⬜ Not Started
**Objective**: Build the core data pipeline connecting OHealth to the backend.
**Requirements**: REQ-01, REQ-02
**Tasks**:
- Config Supabase Auth & RLS.
- Implement `HealthService` to bridge OnePlus/OHealth data via Android Health Connect.
- Build sync logic for all 4 primary vitals (HR, BP, Glucose, Sleep).
- Create multi-modal vital dashboards (charts/trends) in Flutter.

### Phase 2: Predictive Risk Modeling & Smart Alerts
**Status**: ⬜ Not Started
**Objective**: Transform raw vitals into predictive insights and real-time warnings.
**Requirements**: REQ-03, REQ-04
**Tasks**:
- Integrate Predictive Risk engine (Target: Forecasting cardiac variability and diabetic glucose trends).
- Design the anomaly detection threshold system based on historical user baselines.
- Build the Notification/Escalation worker for immediate caregiver/clinician alerts.

### Phase 3: Virtual Health Assistant
**Status**: ⬜ Not Started
**Objective**: Provide an interactive, AI-driven interface for users.
**Requirements**: REQ-05
**Tasks**:
- Deploy Assistant backend (LLM integration: OpenAI/Gemini/Local LLM).
- Implement Symptom Triage conversational flow (Rule-guarded LLM).
- Build Medication Tracker & Appointment Scheduler conversational modules.

### Phase 4: Coaching & Personalization
**Status**: ⬜ Not Started
**Objective**: Deliver proactive, continuous lifestyle interventions.
**Requirements**: REQ-06
**Tasks**:
- Implement the Lifestyle Coaching engine.
- Create automated dietary and exercise recommendation logic driven by real-time vitals and AI predictions.
- Final integration, UI/UX polish, and end-to-end performance optimization.

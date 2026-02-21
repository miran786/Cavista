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

### Phase 1: Foundation & Vitals Sync
**Status**: ⬜ Not Started
**Objective**: Build the core data pipeline.
**Tasks**:
- Config Supabase Auth & RLS.
- Implement `HealthService` with full permission cycle for all vitals.
- Create multi-modal vital dashboards (charts/trends).

### Phase 2: AI Risk & Smart Alerts
**Status**: ⬜ Not Started
**Objective**: Transform data into predictions and alerts.
**Tasks**:
- Integrate Predictive Risk engine (Target: Cardiac variability, Glucose trends).
- Build the Notification/Escalation worker for caregiver alerts.
- Design the anomaly detection threshold system.

### Phase 3: Virtual Health Assistant
**Status**: ⬜ Not Started
**Objective**: Provide an interactive interface for users.
**Tasks**:
- Deploy Assistant backend (LLM integration).
- Implement Symptom Triage conversational flow.
- Build Medication Tracker & Appointment Scheduler modules.

### Phase 4: Coaching & Personalization
**Status**: ⬜ Not Started
**Objective**: Deliver proactive lifestyle interventions.
**Tasks**:
- Implement the Lifestyle Coaching engine (Rules-based + Generative AI).
- Create automated dietary recommendation logic based on vitals.
- Final integration and performance optimization.

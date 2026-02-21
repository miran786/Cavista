---
phase: 1
plan: 1
wave: 1
---

# Plan 1.1: Backend Schema & API Update for Vitals

## Objective
Update the FastAPI backend to accept and correctly map the 4 primary vitals (Heart Rate, Blood Pressure, Blood Glucose, Sleep Duration) needed for the OnePlus/Health Connect integration, fulfilling REQ-02 requirements.

## Context
- .gsd/SPEC.md
- d:\App_new\Cavista_Hackathon_Dangling_Pointers\backend\app\schemas.py
- d:\App_new\Cavista_Hackathon_Dangling_Pointers\backend\app\routes\vitals.py

## Tasks

<task type="auto">
  <name>Update Pydantic Schemas</name>
  <files>
    d:\App_new\Cavista_Hackathon_Dangling_Pointers\backend\app\schemas.py
  </files>
  <action>
    Update `VitalCreate` schema to match the data extracted by Health Connect:
    - Retain `user_id` (str)
    - Retain `heart_rate` (int)
    - Retain `blood_pressure` (str, representing "Systolic/Diastolic")
    - Add `blood_glucose` (float)
    - Add `sleep_minutes` (int)
    - Remove/make optional `temperature` as it is not an MVP priority.
  </action>
  <verify>python -c "from app.schemas import VitalCreate"</verify>
  <done>The `VitalCreate` schema reflects the 4 primary vitals required.</done>
</task>

<task type="auto">
  <name>Update API Route Logic</name>
  <files>
    d:\App_new\Cavista_Hackathon_Dangling_Pointers\backend\app\routes\vitals.py
  </files>
  <action>
    Modify `add_vitals` POST endpoint to map the new `VitalCreate` fields to the Supabase `vitals` table dictionary block before execution. Ensure all 4 primary fields map correctly.
  </action>
  <verify>python -m py_compile app/routes/vitals.py</verify>
  <done>Backend `/vitals/` securely handles POST requests for the new multi-vital payload.</done>
</task>

## Success Criteria
- [ ] Backend API accepts Heart Rate, Blood Pressure, Blood Glucose, and Sleep data without throwing schema validation errors.

# REQUIREMENTS.md

| ID | Requirement | Source | Status | Phase |
|----|-------------|--------|--------|-------|
| REQ-01 | **Health Connect Integration**: The app must request and handle permissions for Heart Rate, Blood Pressure, Blood Glucose, and Sleep data via Android Health Connect, specifically ensuring compatibility with data synced from the OnePlus Watch (OHealth app). | SPEC Goal 1 | Pending | Phase 1 |
| REQ-02 | **Vitals Synchronization Pipeline**: The Flutter app must run a background or foreground sync process to extract vitals from Health Connect and transmit them securely to the FastAPI backend (`/vitals/` endpoint) for storage in Supabase. | SPEC Goal 1, 6 | Pending | Phase 1 |
| REQ-03 | **Predictive Risk Engine Deployment**: The backend must integrate a machine learning / heuristic inference engine capable of reading historical vitals (e.g., Blood Pressure trends, Glucose volatility) to generate a "Risk Score" or categorical warning for cardiac and diabetic complications. | SPEC Goal 2 | Pending | Phase 2 |
| REQ-04 | **Smart Alert Escalation**: Upon the Predictive Risk Engine flagging a high-risk anomaly, the system must automatically trigger a notification (Push/SMS) to the user and designated caregiver accounts within 5 seconds. | SPEC Goal 4 | Pending | Phase 2 |
| REQ-05 | **Virtual Health Assistant Interface**: The mobile app must feature a chat/voice interface backed by an LLM (via the FastAPI backend) capable of guiding the user through symptom triage, generating medication reminders, and integrating with an appointment scheduling module. | SPEC Goal 3 | Pending | Phase 3 |
| REQ-06 | **Automated Lifestyle Coaching**: The system must synthesize the user's vitals history and demographic profile to generate personalized, dynamic diet and exercise recommendations (delivered via the mobile dashboard or virtual assistant). | SPEC Goal 5 | Pending | Phase 4 |

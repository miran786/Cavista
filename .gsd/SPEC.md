# SPEC.md — Project Specification

> **Status**: `FINALIZED` (Incorporating expanded scope)

## Vision
To create an intelligent, AI-first health companion that shift health management from reactive to preventive. By integrating wearable data, advanced predictive modeling, and a virtual assistant, the platform empowers users and caregivers with real-time insights and proactive interventions to prevent cardiac and diabetic complications.

## Goals
1. **Wearable Integration**: Modules to collect and process high-fidelity vitals (Heart Rate, BP, Blood Glucose, Sleep) primarily via **Health Connect** (Android), effectively bridging data from the **OnePlus Watch (OHealth app)** and other compatible devices.
2. **Predictive Risk Modeling**: Advanced AI forecasting engine specifically targeting early detection and warning for cardiac events and diabetic complications.
3. **Virtual Health Assistant**: Integrated chatbot/voice assistant for symptom triage, medication management, and appointment scheduling.
4. **Smart Alert System**: real-time anomaly detection with automated escalation to caregivers or clinicians.
5. **Personalized Health Coaching**: AI-generated diet and lifestyle plans tailored to the user's real-time vitals and medical history.
6. **Secure Data Persistence**: Robust Cloud infra via Supabase with enterprise-grade security for health data.

## Non-Goals (Out of Scope)
- **Direct Medical Treatment**: The app will not prescribe medication or replace licensed clinical judgment.
- **Hardware Manufacturing**: The project focuses on the software layer and integration with existing third-party wearables.

## Users
- **Patients with Chronic Conditions**: Individuals managing hypertension or diabetes.
- **Health-Conscious Users**: People interested in long-term preventive health.
- **Caregivers & Clinicians**: Authorized individuals receiving alerts and monitoring patient progress.

## Constraints
- **Technical**: Flutter (Frontend), FastAPI (Backend), Supabase (Storage/Auth), Large Language Models (Virtual Assistant/Coaching).
- **Compliance**: Alignment with health data privacy standards (GDPA/HIPAA-ready).

## Success Criteria
- [ ] Successful cross-platform vitals sync for all 4 primary types (HR, BP, Glucose, Sleep).
- [ ] AI model achieves validated "At-Risk" prediction for synthetic/historical datasets.
- [ ] Virtual assistant successfully processes symptom triage logic flow.
- [ ] Alert system delivers sub-5s notifications to designated caregivers upon detected anomaly.

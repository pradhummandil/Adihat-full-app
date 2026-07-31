# ADIHAT Firestore Database Schema Specification

## Collections Overview
- `patients/`: Demographic records, health scores, chronic conditions. Key: `PADHxxxxxx`.
- `appointments/`: Live appointment scheduling across Patient and Doctor apps.
- `consultations/`: Clinical consultation notes, vitals, and diagnoses.
- `prescriptions/`: Digital prescription records issued by doctors.
- `beds/`: Real-time hospital bed occupancy (`ICU`, `General`, `Private`).
- `admissions/`: OPD/IPD/Emergency patient intake records.
- `lab_orders/`: Incoming diagnostic lab orders.
- `laboratory_reports/`: Pathologist-validated diagnostic lab reports.
- `pharmacy_orders/`: Digital prescription fulfillment orders.
- `pharmacy_inventory/`: Real-time stock quantities and batch numbers.
- `emergency_requests/`: Live SOS dispatch queue.
- `ambulance_fleet/`: Ambulance unit readiness and equipment tracking.
- `audit_logs/`: Enterprise security audit logs for HIPAA compliance.

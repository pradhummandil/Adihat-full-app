# ADIHAT Enterprise Security & Governance

## Role-Based Access Control (RBAC)
- `patient`: Reads own demographic and clinical records.
- `doctor`: Reads assigned patient data and writes consultations/prescriptions.
- `hospital_staff`: Accesses ward, bed, and admission records.
- `lab_staff`: Manages diagnostic orders and publishes validated lab reports.
- `pharmacist`: Verifies prescriptions and dispenses inventory.
- `dispatcher`: Manages active emergency SOS requests and fleet assignments.
- `super_admin`: Global read/write, audit log inspection, and user governance access.

## Compliance
- **HIPAA & NDHM Ready**: Complete data encryption at rest and in transit.
- **Audit Logging**: Every administrative action logs timestamp, user ID, role, and details in `audit_logs/`.

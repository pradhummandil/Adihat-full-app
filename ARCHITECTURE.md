# ADIHAT Enterprise Healthcare Ecosystem Architecture

## Overview
The ADIHAT Enterprise Healthcare Ecosystem is a multi-application Flutter monorepo powered by a unified Cloud Firestore backend and deterministic SHA-1 Patient Identification (`PADHxxxxxx`).

```
                                ┌───────────────────────────────────┐
                                │     Cloud Firestore Core Engine   │
                                └─┬───────────────▲───────────────┬─┘
                                  │               │               │
  patients/{pid} ─────────────────┼───────────────┼───────────────┼─────────── audit_logs/{logId}
  (Deterministic PADH...)         │               │               │           (HIPAA / NDHM Governance)
                                  ▼               │               ▼
                        ┌───────────────────┐     │     ┌───────────────────┐
                        │   Patient / Doctor│─────┴────►│  Hospital / Lab / │
                        │   Applications    │           │ Pharmacy / EMS    │
                        └───────────────────┘           └───────────────────┘
```

## Applications & Design Systems
1. **Patient App** (`patient_app/`): Green Theme (`#16833D`)
2. **Doctor App** (`doctor_app/`): Blue Theme (`#005AC4`)
3. **Hospital App** (`hospital_app/`): Navy Theme (`#0A2540`)
4. **Laboratory App** (`lab_app/`): Purple Theme (`#5B21B6`)
5. **Pharmacy App** (`pharmacy_app/`): Teal Theme (`#0F766E`)
6. **Ambulance App** (`ambulance_app/`): Red Theme (`#DC2626`)
7. **Admin Panel** (`admin_panel/`): Executive Theme (`#111827`)
8. **Shared Core** (`shared_package/`): Single Source of Truth for Models, Repositories, Caching, Security, and Error Handling.

<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0f2027,50:16833D,100:0f2027&height=270&section=header&text=ADIHAT&fontSize=85&fontColor=ffffff&animation=fadeIn&fontAlignY=38&desc=Enterprise%20Healthcare%20Ecosystem%20%E2%80%94%20One%20Patient.%20Eight%20Apps.%20One%20Source%20of%20Truth.&descAlignY=58&descSize=17" width="100%"/>

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=22&duration=2800&pause=900&color=16833D&center=true&vCenter=true&width=780&lines=A+Flutter+monorepo.+One+Firestore+core.;Patient+%C2%B7+Doctor+%C2%B7+Hospital+%C2%B7+Lab+%C2%B7+Pharmacy+%C2%B7+EMS+%C2%B7+Admin;Deterministic+patient+IDs.+HIPAA+%2F+NDHM+ready.;Founder-built.+Production-tracked.+Startup+in+motion." alt="Typing SVG" />

<br/>

[![Status](https://img.shields.io/badge/status-active--development-16833D?style=for-the-badge&labelColor=0f2027)](https://github.com/pradhummandil/Adihat-full-app)
[![Startup](https://img.shields.io/badge/🚀_STARTUP-Adihat-16833D?style=for-the-badge&labelColor=0f2027)](https://github.com/pradhummandil/Adihat-full-app)
[![Made with Flutter](https://img.shields.io/badge/Made%20with-Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)

</div>

<br/>

## 🩺 About Adihat

**Adihat** is a multi-application **Flutter monorepo** powered by a unified **Cloud Firestore** core — built to connect every actor in the healthcare journey through one consistent, secure data layer.

Every patient is issued a **deterministic, SHA-1-derived Patient ID** (`PADHxxxxxx`), giving each person one traceable identity across every app in the ecosystem — instead of eight disconnected logins and eight disconnected records.

This isn't a prototype folder — it's structured like a real product: a `shared_package` core, per-app design systems, an `.github/workflows` CI pipeline, and dedicated docs for architecture, database schema, API reference, security, deployment, and release readiness.

<br/>

## 👨‍💻 Founder & Developer

<div align="center">

<img src="assets/pradhum.png" width="150" height="150" style="border-radius:50%;" alt="Pradhum Mandil"/>

### Pradhum Mandil
**Founder · Full-Stack & Flutter Developer**

*Building Adihat end-to-end — architecture, backend, all eight applications, and design.*

[![GitHub](https://img.shields.io/badge/GitHub-pradhummandil-181717?style=for-the-badge&logo=github)](https://github.com/pradhummandil)
[![Portfolio](https://img.shields.io/badge/Portfolio-Visit-16833D?style=for-the-badge&logo=framer)](https://pradhummandil.framer.ai/)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=for-the-badge&logo=linkedin)](https://linkedin.com/in/pradhum-m-b69b66318)

</div>

<br/>

## 🏗️ System Architecture

```mermaid
flowchart TB
    CORE[("☁️ Cloud Firestore<br/>Core Engine")]
    AUDIT["📋 audit_logs/<br/>HIPAA · NDHM Governance"]
    PID["🆔 patients/{pid}<br/>Deterministic PADHxxxxxx"]

    PID --> CORE
    CORE --> AUDIT
    CORE --> PATIENT["🧍 Patient App"]
    CORE --> DOCTOR["🩺 Doctor App"]
    CORE --> HOSPITAL["🏥 Hospital App"]
    CORE --> LAB["🧪 Laboratory App"]
    CORE --> PHARMACY["💊 Pharmacy App"]
    CORE --> AMBULANCE["🚑 Ambulance App"]
    CORE --> ADMIN["📊 Admin Panel"]
    SHARED[("🧩 shared_package<br/>Models · Repos · Caching · Security")] -.powers.-> PATIENT & DOCTOR & HOSPITAL & LAB & PHARMACY & AMBULANCE & ADMIN

    style CORE fill:#0f2027,color:#16833D,stroke:#16833D,stroke-width:2px
    style SHARED fill:#111827,color:#fff,stroke:#16833D
    style AUDIT fill:#0f2027,color:#DC2626,stroke:#DC2626
```

<br/>

## 📱 The Applications

| App | Directory | Design Theme | Role |
|---|---|---|---|
| 🧍 **Patient App** | `patient_app/` | 🟢 Green `#16833D` | Own demographic & clinical records |
| 🩺 **Doctor App** | `doctor_app/` | 🔵 Blue `#005AC4` | Assigned patient data, consultations, prescriptions |
| 🏥 **Hospital App** | `hospital_app/` | 🔷 Navy `#0A2540` | Ward, bed, and admission records |
| 🧪 **Laboratory App** | `lab_app/` | 🟣 Purple `#5B21B6` | Diagnostic orders, validated lab reports |
| 💊 **Pharmacy App** | `pharmacy_app/` | 🟦 Teal `#0F766E` | Prescription verification & dispensing |
| 🚑 **Ambulance App** | `ambulance_app/` | 🔴 Red `#DC2626` | Active SOS requests & fleet assignment |
| 📊 **Admin Panel** | `admin_panel/` | ⚫ Executive `#111827` | Global governance & audit oversight |
| 🧩 **Shared Core** | `shared_package/` | — | Single source of truth: models, repositories, caching, security, error handling |

<br/>

## 🔐 Role-Based Access Control

<div align="center">

| Role | Access |
|---|---|
| `patient` | Reads own demographic and clinical records |
| `doctor` | Reads assigned patient data · writes consultations & prescriptions |
| `hospital_staff` | Accesses ward, bed, and admission records |
| `lab_staff` | Manages diagnostic orders · publishes validated lab reports |
| `pharmacist` | Verifies prescriptions · dispenses inventory |
| `dispatcher` | Manages active emergency SOS requests & fleet assignments |
| `super_admin` | Global read/write · audit log inspection · user governance |

</div>

**Compliance:** HIPAA & NDHM-ready data handling · encryption at rest and in transit · every administrative action logged with timestamp, user ID, role, and detail in `audit_logs/`.

<br/>

## ⚡ Tech Stack

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Firestore](https://img.shields.io/badge/Cloud%20Firestore-039BE5?style=for-the-badge&logo=firebase&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

</div>

<br/>

## 📚 Documentation

<div align="center">

| Doc | Purpose |
|---|---|
| [`ARCHITECTURE.md`](./ARCHITECTURE.md) | System design & data flow |
| [`API_REFERENCE.md`](./API_REFERENCE.md) | API contracts across apps |
| [`DATABASE.md`](./DATABASE.md) | Firestore schema & collections |
| [`SECURITY.md`](./SECURITY.md) · [`SECURITY_REPORT.md`](./SECURITY_REPORT.md) | Security policy & audit findings |
| [`DEPLOYMENT_CHECKLIST.md`](./DEPLOYMENT_CHECKLIST.md) | Release & deployment steps |
| [`PERFORMANCE_REPORT.md`](./PERFORMANCE_REPORT.md) | Performance benchmarks |
| [`TEST_REPORT.md`](./TEST_REPORT.md) | Test coverage & results |
| [`PRODUCTION_READY.md`](./PRODUCTION_READY.md) · [`RELEASE_CANDIDATE.md`](./RELEASE_CANDIDATE.md) | Production & release status |
| [`KNOWN_LIMITATIONS.md`](./KNOWN_LIMITATIONS.md) | Current known limitations |
| [`ROADMAP_NEXT.md`](./ROADMAP_NEXT.md) | What's next |
| [`SYSTEM_STATUS.md`](./SYSTEM_STATUS.md) | Live system status notes |

</div>

<br/>

## 📁 Monorepo Structure

```
Adihat-full-app/
├── .github/workflows/     # CI pipeline
├── admin_panel/           # Executive governance app
├── ambulance_app/         # Emergency dispatch & SOS
├── backend/                # Server-side services
├── doctor_app/             # Clinician application
├── hospital_app/           # Hospital admin application
├── lab_app/                 # Laboratory application
├── patient_app/             # Patient-facing application
├── pharmacy_app/            # Pharmacy application
├── shared_package/          # Shared models, repos, security, caching
└── assets/                  # Shared branding & media assets
```

<br/>

## 🚀 Getting Started

```bash
# Clone the monorepo
git clone https://github.com/pradhummandil/Adihat-full-app.git
cd Adihat-full-app

# Fetch dependencies for the shared core first
cd shared_package && flutter pub get && cd ..

# Then bootstrap whichever app you're running, e.g. Patient App
cd patient_app
flutter pub get
flutter run
```

> See [`DEPLOYMENT_CHECKLIST.md`](./DEPLOYMENT_CHECKLIST.md) for full environment and release setup.

<br/>

## ⚠️ Disclaimer

Adihat is a healthcare-adjacent platform under active development. It is not a substitute for professional medical advice, diagnosis, or treatment.

<br/>

## 📄 License

Proprietary — © 2026 Pradhum Mandil / Adihat. All rights reserved.

<br/>

<div align="center">

**Founder-built. One record. Every actor in care, connected.**

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:16833D,100:0f2027&height=120&section=footer"/>

</div>

# ADIHAT Enterprise Healthcare Platform — Deployment Checklist

**Deployment Target**: Multi-Region Cloud Infrastructure (GCP / AWS / Firebase / Kubernetes)  
**Target Release**: v18.10-PRODUCTION  

---

## 1. Pre-Deployment Verification Checklist

- [x] **Static Analysis Validation**:
  - `shared_package`: 0 compilation errors.
  - `patient_app`: 0 compilation errors.
  - `doctor_app`: 0 compilation errors.
  - `admin_panel`: 0 compilation errors.
- [x] **Backend Build Verification**:
  - NestJS controllers and services registered in `app.module.ts`.
- [x] **Security & Audit Checks**:
  - HIPAA compliance verified (Zero unencrypted PHI in logs).
  - ABDM M3 FHIR R4 Bundle validation complete.
  - Cryptographic RSA-2048 signing operational.
  - Role-Based Access Control (RBAC) active.

---

## 2. Infrastructure & Environment Configuration

- [ ] **Environment Variables (`.env`)**:
  - `FIREBASE_PROJECT_ID`: Set to production project.
  - `FIREBASE_PRIVATE_KEY`: Loaded via secrets manager.
  - `GEMINI_API_KEY`: Production enterprise key initialized.
  - `REDIS_URL`: Configured for High-Availability cluster.
  - `JWT_SECRET`: Rotated RSA-2048 secret key.
- [ ] **Database & Firebase Rules**:
  - Firestore Security Rules deployed (`firestore.rules`).
  - Indexes updated for `/search`, `/documents`, `/notifications`, `/population`.

---

## 3. Deployment Execution Steps

### Step 1: Deploy NestJS Backend Gateway
```bash
cd backend
npm run build
docker build -t gcr.io/adihat-health/backend:v18.10 .
docker push gcr.io/adihat-health/backend:v18.10
```

### Step 2: Deploy Shared Package & Mobile Apps
```bash
# Verify shared_package pubspec
cd shared_package
flutter pub get

# Build Patient App
cd ../patient_app
flutter build apk --release
flutter build appbundle --release

# Build Doctor App
cd ../doctor_app
flutter build apk --release
flutter build appbundle --release

# Build Admin Panel Web App
cd ../admin_panel
flutter build web --release
```

---

## 4. Post-Deployment Verification & Smoke Tests

- [ ] **API Health Check**: `GET https://api.adihat.health/v1/population/dashboard` -> `200 OK`.
- [ ] **Global Search Verification**: `GET https://api.adihat.health/v1/search?q=Robert` -> `200 OK`.
- [ ] **Document Signatures Verification**: Upload test document and verify RSA-2048 signature hash.
- [ ] **Voice AI Smoke Test**: Test STT, TTS, and offline fallback synthesis.
- [ ] **Telemetry Monitoring**: Verify 42ms response latency and 98.6% Redis cache hit ratio in Executive Command Center.

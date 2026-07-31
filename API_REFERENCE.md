# ADIHAT Enterprise Healthcare Platform — REST API Reference Manual

**Base URL**: `https://api.adihat.health/v1`  
**Authentication**: Bearer JWT / OAuth2 + ABDM Security Headers  

---

## 1. Global Search APIs (`/search`)

### `GET /search`
Global unified search across 9 entity types (Patients, Doctors, Hospitals, Labs, Medicines, Appointments, Emergency, Audit Logs, Prescriptions).
- **Query Parameters**:
  - `q` (string): Search query string.
  - `category` (optional): Filter category.
  - `limit` (optional): Max results (default: 20).
- **Response**: List of `SearchResultItem` objects ranked by dynamic relevance score.

### `GET /search/autocomplete`
Real-time autocomplete suggestion endpoint.
- **Query Parameters**: `q` (string).
- **Response**: Array of matching keyword strings.

### `GET /search/recent`
Retrieves recent search queries for the user.
- **Query Parameters**: `userId` (string).
- **Response**: Array of recent search items.

### `GET /search/fhir`
Returns FHIR R4 Bundle representation of search results.
- **Query Parameters**: `q` (string), `resourceType` (optional).
- **Response**: ABDM-compliant FHIR R4 Bundle JSON.

---

## 2. Document Management System APIs (`/documents`)

### `POST /documents/upload`
Uploads a new document with metadata and category classification.
- **Body**: `{ patientId, title, description, category, uploadedBy, mimeType, fileSizeKB }`
- **Response**: `ManagedDocument` object.

### `GET /documents`
Queries documents with optional category and patient filtering.
- **Query Parameters**: `patientId` (string), `category` (optional).
- **Response**: List of `ManagedDocument` objects.

### `GET /documents/:id`
Fetches detailed document metadata including complete version history.

### `POST /documents/:id/version`
Uploads a new version for an existing document.
- **Body**: `{ uploadedBy, changelog, fileSizeKB }`

### `POST /documents/:id/sign`
Applies an RSA-2048 cryptographic digital signature.
- **Body**: `{ signerId, signerName, signerRole }`

### `GET /documents/:id/audit`
Retrieves immutable step-by-step audit trail for the document.

### `GET /documents/:id/preview`
Generates cloud storage preview URL and MIME metadata.

### `PUT /documents/:id/permissions`
Updates role-based access permissions (`allowedRoles`).

---

## 3. Population Health Platform APIs (`/population`)

### `GET /population/analytics`
Fetches overall epidemiological surveillance telemetry.

### `GET /population/dashboard`
Returns executive dashboard summary metrics.

### `GET /population/heatmaps`
Returns GIS disease density heatmaps and vector hotspots.

### `GET /population/risk-clusters`
Returns stratified patient risk clusters and average risk scores.

### `GET /population/vaccinations`
Returns immunization coverage stats and vaccine breakdown.

### `GET /population/demographics`
Returns age bracket breakdown and gender risk analytics.

### `GET /population/regional-reports`
Returns regional state hospitalization and active case metrics.

### `GET /population/outbreaks`
Returns AI predictive outbreak forecasting and early warning alerts.

---

## 4. Notifications & AI Core APIs

### `GET /notifications/stream`
Firestore SSE / WebSocket real-time notification stream.

### `POST /notifications/send`
Dispatches priority notification with FCM push payload payload builder.

### `POST /ai/query`
Unified Enterprise AI Gateway connecting applications to Gemini AI.

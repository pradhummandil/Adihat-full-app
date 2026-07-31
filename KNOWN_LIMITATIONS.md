# ADIHAT Healthcare Platform — Known Limitations & Operational Bounds

**Document Version**: `v19.10.0-RC1`  
**Date**: 30 July 2026  

---

## 1. Subsystem Operational Bounds

### A. PACS DICOM Viewer (`shared_package/lib/imaging/`)
- Multi-gigabyte 4D Cardiac CT series (over 2,000 slices) require browser WebGL hardware acceleration enabled. On low-end mobile devices (< 2GB RAM), rendering slice series may fallback to progressive 2D canvas preview mode.

### B. Enterprise Telemedicine Call Console (`shared_package/lib/telemedicine/`)
- Peer-to-peer WebRTC video stream max participants per active session: `12 active video streams` (Doctor + Patient + 10 Specialists). Meetings exceeding 12 participants automatically route through SFU media gateway.

### C. Wearables & Continuous RPM Telemetry (`shared_package/lib/rpm/` & `wearables/`)
- Offline telemetry local storage queue limit: `100,000 vital records` per device. Upon reconnection to 4G/5G/Wi-Fi, queue synchronizes to Firestore `rpm_data/` in batch streams of 500 records.

### D. ABDM Government FHIR R4 Bundle Export (`shared_package/lib/government/`)
- ABDM Health Information Exchange (HIP/HIU) gateway payload cap: `10 MB` per FHIR R4 Bundle document payload. Larger diagnostic attachments automatically download via signed HTTPS CDN URLs.

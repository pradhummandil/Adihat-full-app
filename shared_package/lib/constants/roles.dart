class EnterpriseRoles {
  static const String patient = 'patient';
  static const String doctor = 'doctor';
  static const String hospitalAdmin = 'hospital_admin';
  static const String hospitalStaff = 'hospital_staff';
  static const String labAdmin = 'lab_admin';
  static const String labStaff = 'lab_staff';
  static const String pharmacyAdmin = 'pharmacy_admin';
  static const String pharmacist = 'pharmacist';
  static const String ambulanceDriver = 'ambulance_driver';
  static const String dispatcher = 'dispatcher';
  static const String superAdmin = 'super_admin';

  static const List<String> allRoles = [
    patient,
    doctor,
    hospitalAdmin,
    hospitalStaff,
    labAdmin,
    labStaff,
    pharmacyAdmin,
    pharmacist,
    ambulanceDriver,
    dispatcher,
    superAdmin,
  ];

  static String normalizeRole(String? rawRole) {
    if (rawRole == null || rawRole.trim().isEmpty) return patient;
    final clean = rawRole.trim().toLowerCase().replaceAll(' ', '_');
    if (clean.contains('super')) return superAdmin;
    if (clean.contains('hospital_admin') || clean.contains('his_admin')) return hospitalAdmin;
    if (clean.contains('hospital_staff') || clean.contains('his_staff') || clean.contains('nurse')) return hospitalStaff;
    if (clean.contains('lab') || clean.contains('lis')) return labAdmin;
    if (clean.contains('pharm') || clean.contains('pms')) return pharmacist;
    if (clean.contains('dispatch') || clean.contains('ems') || clean.contains('ambulance')) return dispatcher;
    if (clean.contains('doctor') || clean.contains('physician')) return doctor;
    return patient;
  }
}

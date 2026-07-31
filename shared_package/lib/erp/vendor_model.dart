class VendorModel {
  final String vendorId; // VEN-xxxx
  final String vendorName; // Siemens Healthineers, Philips Healthcare, Sun Pharma
  final String contactPerson;
  final String email;
  final String phone;
  final String gstin;
  final String status; // active, pending_approval, blacklisted

  VendorModel({
    required this.vendorId,
    required this.vendorName,
    required this.contactPerson,
    required this.email,
    required this.phone,
    required this.gstin,
    required this.status,
  });

  Map<String, dynamic> toJson() => {
        'vendorId': vendorId,
        'vendorName': vendorName,
        'contactPerson': contactPerson,
        'email': email,
        'phone': phone,
        'gstin': gstin,
        'status': status,
      };
}

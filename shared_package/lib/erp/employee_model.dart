class EmployeeModel {
  final String employeeId; // EMP-xxxx
  final String fullName;
  final String role; // Doctor, Nurse, Radiologist, Admin, Pharmacist
  final String departmentId;
  final String email;
  final String phone;
  final DateTime dateOfJoining;
  final String status; // active, on_leave, terminated

  EmployeeModel({
    required this.employeeId,
    required this.fullName,
    required this.role,
    required this.departmentId,
    required this.email,
    required this.phone,
    required this.dateOfJoining,
    required this.status,
  });

  Map<String, dynamic> toJson() => {
        'employeeId': employeeId,
        'fullName': fullName,
        'role': role,
        'departmentId': departmentId,
        'email': email,
        'phone': phone,
        'dateOfJoining': dateOfJoining.toIso8601String(),
        'status': status,
      };
}

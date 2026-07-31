class DepartmentModel {
  final String departmentId;
  final String departmentName; // Cardiology, Radiology, Emergency, Intensive Care
  final String headOfDepartment; // Staff ID / Doctor ID
  final int totalStaffCount;
  final String status; // active, inactive

  DepartmentModel({
    required this.departmentId,
    required this.departmentName,
    required this.headOfDepartment,
    required this.totalStaffCount,
    required this.status,
  });

  Map<String, dynamic> toJson() => {
        'departmentId': departmentId,
        'departmentName': departmentName,
        'headOfDepartment': headOfDepartment,
        'totalStaffCount': totalStaffCount,
        'status': status,
      };
}

import 'package:flutter/foundation.dart';
import '../constants/roles.dart';

enum ShiftType { morning, evening, night, rotating }

class PayrollMetadata {
  final double basicSalary;
  final double allowances;
  final double deductions;
  final double netSalary;
  final String bankAccountNumber;
  final String ifscCode;

  PayrollMetadata({
    required this.basicSalary,
    this.allowances = 0.0,
    this.deductions = 0.0,
    required this.netSalary,
    required this.bankAccountNumber,
    required this.ifscCode,
  });

  Map<String, dynamic> toJson() => {
        'basicSalary': basicSalary,
        'allowances': allowances,
        'deductions': deductions,
        'netSalary': netSalary,
        'bankAccountNumber': bankAccountNumber,
        'ifscCode': ifscCode,
      };
}

class DetailedEmployeeProfile {
  final String employeeId; // EMP-xxxx
  final String fullName;
  final String role; // Reuses RBAC EnterpriseRoles
  final String departmentId;
  final ShiftType activeShift;
  final PayrollMetadata payroll;
  final double performanceRating; // 1.0 - 5.0
  final List<String> employeeDocumentUrls;
  final bool isPresentToday;

  DetailedEmployeeProfile({
    required this.employeeId,
    required this.fullName,
    required this.role,
    required this.departmentId,
    required this.activeShift,
    required this.payroll,
    this.performanceRating = 4.5,
    this.employeeDocumentUrls = const [],
    this.isPresentToday = true,
  });

  Map<String, dynamic> toJson() => {
        'employeeId': employeeId,
        'fullName': fullName,
        'role': role,
        'departmentId': departmentId,
        'activeShift': activeShift.name,
        'payroll': payroll.toJson(),
        'performanceRating': performanceRating,
        'employeeDocumentUrls': employeeDocumentUrls,
        'isPresentToday': isPresentToday,
      };
}

class HrManagementManager {
  static Future<bool> recordAttendance(String employeeId, bool isPresent) async {
    debugPrint('HrManagementManager: Recorded attendance for $employeeId: ${isPresent ? "PRESENT" : "ABSENT"}');
    return isPresent;
  }

  static Future<bool> requestLeave(String employeeId, String leaveType, int daysCount) async {
    debugPrint('HrManagementManager: Submitted $leaveType leave request ($daysCount days) for $employeeId');
    return true;
  }

  static Future<ShiftType> assignShift(String employeeId, ShiftType newShift) async {
    debugPrint('HrManagementManager: Assigned ${newShift.name.toUpperCase()} shift to $employeeId');
    return newShift;
  }
}

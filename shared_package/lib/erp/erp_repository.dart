import 'package:flutter/foundation.dart';
import 'department_model.dart';
import 'employee_model.dart';
import 'asset_model.dart';
import 'erp_models.dart';

class SharedErpRepository {
  Future<List<DepartmentModel>> getDepartments() async {
    debugPrint('SharedErpRepository: Fetching hospital departments');
    return [
      DepartmentModel(departmentId: 'DEP-01', departmentName: 'Cardiology', headOfDepartment: 'DOC-101', totalStaffCount: 24, status: 'active'),
      DepartmentModel(departmentId: 'DEP-02', departmentName: 'Radiology PACS', headOfDepartment: 'RAD-101', totalStaffCount: 18, status: 'active'),
    ];
  }

  Future<List<EmployeeModel>> getEmployees() async {
    debugPrint('SharedErpRepository: Fetching hospital employees');
    return [
      EmployeeModel(employeeId: 'EMP-101', fullName: 'Dr. John Doe', role: 'Doctor', departmentId: 'DEP-01', email: 'john@adihat.health', phone: '+91 9876543210', dateOfJoining: DateTime.now(), status: 'active'),
    ];
  }

  Future<AssetModel> registerAsset(AssetModel asset) async {
    debugPrint('SharedErpRepository: Registering asset ${asset.assetId}');
    return asset;
  }

  Future<PurchaseOrderModel> createPurchaseOrder(PurchaseOrderModel po) async {
    debugPrint('SharedErpRepository: Creating Purchase Order ${po.poNumber}');
    return po;
  }
}

import 'department_model.dart';
import 'employee_model.dart';
import 'asset_model.dart';
import 'erp_models.dart';
import 'erp_repository.dart';

class SharedErpService {
  final SharedErpRepository _repository = SharedErpRepository();

  Future<List<DepartmentModel>> fetchDepartments() => _repository.getDepartments();
  Future<List<EmployeeModel>> fetchEmployees() => _repository.getEmployees();
  Future<AssetModel> addAsset(AssetModel asset) => _repository.registerAsset(asset);
  Future<PurchaseOrderModel> issuePurchaseOrder(PurchaseOrderModel po) => _repository.createPurchaseOrder(po);
}

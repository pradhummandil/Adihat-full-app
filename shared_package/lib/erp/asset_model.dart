class AssetModel {
  final String assetId; // AST-xxxx
  final String assetName; // GE MRI 3T Scanner, Ventilator V100, Defibrillator
  final String category; // Medical Device, IT Infrastructure, Bed
  final String departmentId;
  final String serialNumber;
  final double purchaseCost;
  final DateTime purchaseDate;
  final String status; // active, maintenance, decommissioned

  AssetModel({
    required this.assetId,
    required this.assetName,
    required this.category,
    required this.departmentId,
    required this.serialNumber,
    required this.purchaseCost,
    required this.purchaseDate,
    required this.status,
  });

  Map<String, dynamic> toJson() => {
        'assetId': assetId,
        'assetName': assetName,
        'category': category,
        'departmentId': departmentId,
        'serialNumber': serialNumber,
        'purchaseCost': purchaseCost,
        'purchaseDate': purchaseDate.toIso8601String(),
        'status': status,
      };
}

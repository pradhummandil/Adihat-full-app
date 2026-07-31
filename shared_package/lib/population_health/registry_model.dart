class RegistryModel {
  final String registryId; // REG-xxxx
  final String diseaseName; // Diabetes Mellitus, Essential Hypertension, Oncology Registry
  final String icd10Prefix; // E11, I10, C00-D48
  final int activeCasesCount;
  final double prevalenceRatePercentage;

  RegistryModel({
    required this.registryId,
    required this.diseaseName,
    required this.icd10Prefix,
    required this.activeCasesCount,
    required this.prevalenceRatePercentage,
  });

  Map<String, dynamic> toJson() => {
        'registryId': registryId,
        'diseaseName': diseaseName,
        'icd10Prefix': icd10Prefix,
        'activeCasesCount': activeCasesCount,
        'prevalenceRatePercentage': prevalenceRatePercentage,
      };
}

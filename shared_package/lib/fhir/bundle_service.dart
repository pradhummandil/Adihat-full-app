class FhirBundleService {
  static Map<String, dynamic> createBundle(List<Map<String, dynamic>> resources) {
    return {
      'resourceType': 'Bundle',
      'type': 'transaction',
      'entry': resources
          .map((res) => {
                'resource': res,
                'request': {
                  'method': 'POST',
                  'url': res['resourceType'] ?? 'Resource',
                }
              })
          .toList(),
    };
  }
}

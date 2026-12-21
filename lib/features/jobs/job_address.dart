import 'dart:convert';

import '../../data/database/app_database.dart';

const riskLocationLabel = 'Risk location';

/// Labels offered in the job form. "Other" lets people type their own.
const addressLabels = [
  riskLocationLabel,
  'Home address',
  'Mailing address',
  'Billing address',
];

class JobAddress {
  const JobAddress({required this.label, required this.address});
  final String label;
  final String address;
}

String encodeAddresses(List<JobAddress> list) => jsonEncode([
      for (final a in list) {'label': a.label, 'address': a.address},
    ]);

/// The address shown in job lists and used for the weather: the risk location,
/// or the first address if none has that label.
String mainAddress(List<JobAddress> list) {
  for (final a in list) {
    if (a.label == riskLocationLabel) return a.address;
  }
  return list.first.address;
}

extension JobAddresses on Job {
  /// Every labeled address. Jobs made before labels existed have just one,
  /// treated as the risk location.
  List<JobAddress> get addresses {
    final text = addressesJson;
    if (text != null && text.isNotEmpty) {
      try {
        final list = [
          for (final m in jsonDecode(text) as List)
            JobAddress(
              label: (m as Map)['label'] as String,
              address: m['address'] as String,
            ),
        ];
        if (list.isNotEmpty) return list;
      } catch (_) {
        // Unreadable: fall through to the plain address.
      }
    }
    return [JobAddress(label: riskLocationLabel, address: propertyAddress)];
  }
}

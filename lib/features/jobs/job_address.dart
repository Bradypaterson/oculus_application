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

const _provinces = {
  // Canada
  'AB', 'BC', 'MB', 'NB', 'NL', 'NS', 'NT', 'NU', 'ON', 'PE', 'QC', 'SK', 'YT',
  // USA
  'AL', 'AK', 'AZ', 'AR', 'CA', 'CO', 'CT', 'DC', 'DE', 'FL', 'GA', 'HI', 'IA',
  'ID', 'IL', 'IN', 'KS', 'KY', 'LA', 'MA', 'MD', 'ME', 'MI', 'MN', 'MO', 'MS',
  'MT', 'NC', 'ND', 'NE', 'NH', 'NJ', 'NM', 'NV', 'NY', 'OH', 'OK', 'OR', 'PA',
  'RI', 'SC', 'SD', 'TN', 'TX', 'UT', 'VA', 'VT', 'WA', 'WI', 'WV', 'WY', //
};

class JobAddress {
  const JobAddress({
    required this.label,
    required this.street,
    this.city = '',
    this.province = '',
    this.postal = '',
  });

  /// Splits an address saved as one line, before city had its own box. If it
  /// isn't clearly "street, city, ON L8P 1A1", all of it stays in [street].
  factory JobAddress.fromLine(String label, String line) {
    var rest = line.trim();
    var postal = '', province = '';

    final code = RegExp(
      r'[,\s]+([A-Za-z]\d[A-Za-z][ -]?\d[A-Za-z]\d|\d{5}(?:-\d{4})?)$',
    ).firstMatch(rest);
    if (code != null) {
      postal = code.group(1)!;
      rest = rest.substring(0, code.start);
    }
    final area = RegExp(r'[,\s]+([A-Z]{2})$').firstMatch(rest);
    if (area != null && _provinces.contains(area.group(1))) {
      province = area.group(1)!;
      rest = rest.substring(0, area.start);
    }
    final comma = rest.lastIndexOf(',');
    final city = comma < 0 ? '' : rest.substring(comma + 1).trim();
    // A digit means it is a unit or another street, not a city.
    if (city.isEmpty || city.contains(RegExp(r'\d'))) {
      return JobAddress(label: label, street: line.trim());
    }
    return JobAddress(
      label: label,
      street: rest.substring(0, comma).trim(),
      city: city,
      province: province,
      postal: tidyPostal(postal),
    );
  }

  final String label;
  final String street;
  final String city;
  final String province;
  final String postal;

  /// All of it on one line, as shown everywhere and given to maps.
  String get address => [
        street,
        city,
        [province, postal].where((s) => s.isNotEmpty).join(' '),
      ].where((s) => s.isNotEmpty).join(', ');

  /// Enough to know which town it is in. The same street name exists in many.
  bool get hasTown => city.isNotEmpty || postal.isNotEmpty;
}

/// "l8p1a1" becomes "L8P 1A1". Anything else is only put in capitals.
String tidyPostal(String text) {
  final t = text.trim().toUpperCase();
  final m = RegExp(r'^([A-Z]\d[A-Z])[ -]?(\d[A-Z]\d)$').firstMatch(t);
  return m == null ? t : '${m[1]} ${m[2]}';
}

String encodeAddresses(List<JobAddress> list) => jsonEncode([
      for (final a in list)
        {
          'label': a.label,
          'address': a.address, // Phones on an older version read this one.
          'street': a.street,
          'city': a.city,
          'province': a.province,
          'postal': a.postal,
        },
    ]);

/// The address shown in job lists and used for the weather: the risk location,
/// or the first address if none has that label.
JobAddress mainJobAddress(List<JobAddress> list) => list.firstWhere(
      (a) => a.label == riskLocationLabel,
      orElse: () => list.first,
    );

String mainAddress(List<JobAddress> list) => mainJobAddress(list).address;

extension JobAddresses on Job {
  /// Every labeled address. Jobs made before labels existed have just one,
  /// treated as the risk location.
  List<JobAddress> get addresses {
    final text = addressesJson;
    if (text != null && text.isNotEmpty) {
      try {
        final list = [
          for (final m in (jsonDecode(text) as List).cast<Map>())
            m['street'] is String
                ? JobAddress(
                    label: m['label'] as String,
                    street: m['street'] as String,
                    city: m['city'] as String? ?? '',
                    province: m['province'] as String? ?? '',
                    postal: m['postal'] as String? ?? '',
                  )
                : JobAddress.fromLine(
                    m['label'] as String,
                    m['address'] as String,
                  ),
        ];
        if (list.isNotEmpty) return list;
      } catch (_) {
        // Unreadable: fall through to the plain address.
      }
    }
    return [JobAddress.fromLine(riskLocationLabel, propertyAddress)];
  }
}

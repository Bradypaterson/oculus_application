import '../time/pay_period.dart';

/// A company's editable lists: job types, work types and checklist templates.
/// Built-in defaults live here. Owners can change them in Settings; their
/// version is stored in Supabase (table company_settings) and cached on the
/// phone so it works offline.

/// "water_damage_2" -> "Water damage 2". Used if an option was deleted but old
/// jobs still point at it.
String prettyId(String id) {
  final t = id.replaceAll('_', ' ').trim();
  if (t.isEmpty) return 'Unknown';
  return t[0].toUpperCase() + t.substring(1);
}

class ListOption {
  const ListOption({
    required this.id,
    required this.label,
    this.urgent = false,
  });

  final String id;
  final String label;

  /// Jobs with an urgent option are highlighted everywhere (Emergency by default).
  final bool urgent;

  ListOption copyWith({String? label, bool? urgent}) => ListOption(
        id: id,
        label: label ?? this.label,
        urgent: urgent ?? this.urgent,
      );

  Map<String, dynamic> toJson() => {'id': id, 'label': label, 'urgent': urgent};

  factory ListOption.fromJson(Map<String, dynamic> j) => ListOption(
        id: j['id'] as String,
        label: j['label'] as String,
        urgent: j['urgent'] == true,
      );
}

enum ProofType {
  none('none', 'No proof needed'),
  note('note', 'Note required'),
  photo('photo', 'Photo required');

  const ProofType(this.dbValue, this.label);
  final String dbValue;
  final String label;

  static ProofType fromDb(String? v) => ProofType.values.firstWhere(
        (p) => p.dbValue == v,
        orElse: () => ProofType.none,
      );
}

class TemplateItem {
  const TemplateItem({
    required this.id,
    required this.section,
    required this.title,
    this.critical = false,
    this.proof = ProofType.none,
  });

  final String id;
  final String section;
  final String title;
  final bool critical;
  final ProofType proof;

  TemplateItem copyWith({
    String? section,
    String? title,
    bool? critical,
    ProofType? proof,
  }) =>
      TemplateItem(
        id: id,
        section: section ?? this.section,
        title: title ?? this.title,
        critical: critical ?? this.critical,
        proof: proof ?? this.proof,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'section': section,
        'title': title,
        'critical': critical,
        'proof': proof.dbValue,
      };

  factory TemplateItem.fromJson(Map<String, dynamic> j) => TemplateItem(
        id: j['id'] as String,
        section: (j['section'] as String?) ?? '',
        title: j['title'] as String,
        critical: j['critical'] == true,
        proof: ProofType.fromDb(j['proof'] as String?),
      );
}

/// What homeowners agree to before scans and voice notes, unless the owner
/// writes their own.
const defaultConsentText =
    'I have been told that this company will do the following in my home, and I '
    'agree to it:\n\n'
    '•  Take photos\n'
    '•  Scan rooms with a phone\n'
    '•  Record spoken notes by its staff, which are turned into text on the '
    'phone. The recording is not kept.';

/// The wording customers sign.
class FormTexts {
  const FormTexts({
    this.workAuthorization = '',
    this.consent = defaultConsentText,
  });

  /// Blank until the owner adds their own: it is a contract, so the app doesn't
  /// make one up.
  final String workAuthorization;
  final String consent;

  FormTexts copyWith({String? workAuthorization, String? consent}) => FormTexts(
        workAuthorization: workAuthorization ?? this.workAuthorization,
        consent: consent ?? this.consent,
      );

  Map<String, dynamic> toJson() => {
        'work_authorization': workAuthorization,
        // Left out when it is ours, so improving ours reaches everyone.
        if (consent != defaultConsentText) 'consent': consent,
      };

  factory FormTexts.fromJson(Object? j) => j is! Map
      ? const FormTexts()
      : FormTexts(
          workAuthorization: (j['work_authorization'] as String?) ?? '',
          consent: (j['consent'] as String?) ?? defaultConsentText,
        );
}

class CompanySettings {
  const CompanySettings({
    required this.jobCategories,
    required this.workTypes,
    required this.checklists,
    required this.pay,
    this.forms = const FormTexts(),
  });

  /// Residential / Industrial by default.
  final List<ListOption> jobCategories;

  /// Demo / Restoration / Build / Emergency by default.
  final List<ListOption> workTypes;

  /// Checklist steps for each work type, keyed by work type id.
  final Map<String, List<TemplateItem>> checklists;

  /// Pay periods and the check-out reminder.
  final PaySchedule pay;

  /// The wording customers sign.
  final FormTexts forms;

  ListOption? categoryById(String id) {
    for (final o in jobCategories) {
      if (o.id == id) return o;
    }
    return null;
  }

  ListOption? workTypeById(String id) {
    for (final o in workTypes) {
      if (o.id == id) return o;
    }
    return null;
  }

  String categoryLabel(String id) => categoryById(id)?.label ?? prettyId(id);
  String workTypeLabel(String id) => workTypeById(id)?.label ?? prettyId(id);

  /// True for jobs that must be highlighted. If the option was deleted, the
  /// built-in "emergency" id still counts.
  bool isUrgent(String workTypeId) {
    final o = workTypeById(workTypeId);
    return o != null ? o.urgent : workTypeId == 'emergency';
  }

  List<TemplateItem> checklistFor(String workTypeId) =>
      checklists[workTypeId] ?? const [];

  CompanySettings copyWith({
    List<ListOption>? jobCategories,
    List<ListOption>? workTypes,
    Map<String, List<TemplateItem>>? checklists,
    PaySchedule? pay,
    FormTexts? forms,
  }) =>
      CompanySettings(
        jobCategories: jobCategories ?? this.jobCategories,
        workTypes: workTypes ?? this.workTypes,
        checklists: checklists ?? this.checklists,
        pay: pay ?? this.pay,
        forms: forms ?? this.forms,
      );

  Map<String, dynamic> toJson() => {
        'job_categories': [for (final o in jobCategories) o.toJson()],
        'work_types': [for (final o in workTypes) o.toJson()],
        'checklists': {
          for (final e in checklists.entries)
            e.key: [for (final i in e.value) i.toJson()],
        },
        'pay': pay.toJson(),
        'forms': forms.toJson(),
      };

  factory CompanySettings.fromJson(Map<String, dynamic> j) {
    final d = CompanySettings.defaults();

    List<ListOption> options(dynamic v, List<ListOption> fallback) {
      if (v is! List || v.isEmpty) return fallback;
      return [
        for (final e in v)
          ListOption.fromJson(Map<String, dynamic>.from(e as Map)),
      ];
    }

    final raw = j['checklists'];
    final checks = <String, List<TemplateItem>>{};
    if (raw is Map) {
      raw.forEach((k, v) {
        if (v is List) {
          checks[k as String] = [
            for (final e in v)
              TemplateItem.fromJson(Map<String, dynamic>.from(e as Map)),
          ];
        }
      });
    }

    return CompanySettings(
      jobCategories: options(j['job_categories'], d.jobCategories),
      workTypes: options(j['work_types'], d.workTypes),
      checklists: raw is Map ? checks : d.checklists,
      pay: PaySchedule.fromJson(j['pay']),
      forms: FormTexts.fromJson(j['forms']),
    );
  }

  // -------------------------------------------------------------------------
  // BUILT-IN DEFAULTS
  // -------------------------------------------------------------------------

  static CompanySettings defaults() => CompanySettings(
        jobCategories: const [
          ListOption(id: 'residential', label: 'Residential'),
          ListOption(id: 'industrial', label: 'Industrial'),
        ],
        workTypes: const [
          ListOption(id: 'demo', label: 'Demo'),
          ListOption(id: 'restoration', label: 'Restoration'),
          ListOption(id: 'build', label: 'Build'),
          ListOption(id: 'emergency', label: 'Emergency', urgent: true),
        ],
        // No built-in steps: each company adds its own in Customizations.
        checklists: const {},
        pay: PaySchedule(),
      );
}

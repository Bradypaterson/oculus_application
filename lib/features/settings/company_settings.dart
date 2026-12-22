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
        checklists: {
          'demo': _demo(),
          'restoration': _restoration(),
          'build': _build(),
          'emergency': _emergency(),
        },
        pay: PaySchedule(),
      );
}

TemplateItem _t(
  String id,
  String section,
  String title, {
  bool critical = false,
  ProofType proof = ProofType.none,
}) =>
    TemplateItem(
      id: id,
      section: section,
      title: title,
      critical: critical,
      proof: proof,
    );

List<TemplateItem> _emergency() => [
      _t('em01', 'Arrival & safety', 'Contact the client and confirm arrival'),
      _t('em02', 'Arrival & safety',
          'Walk the property and check for hazards (electrical, structural, slip)',
          critical: true, proof: ProofType.note),
      _t('em03', 'Arrival & safety',
          'Find and shut off the water source if it is safe to do so',
          critical: true, proof: ProofType.note),
      _t('em04', 'Arrival & safety',
          'Stop work and notify the office if asbestos or lead is suspected',
          critical: true, proof: ProofType.note),
      _t('em05', 'Arrival & safety', 'Get the work authorization signed',
          critical: true),
      _t('em06', 'Documentation', 'Photograph all affected areas before any work',
          critical: true, proof: ProofType.photo),
      _t('em07', 'Documentation', 'Record the date, time and cause of the loss',
          proof: ProofType.note),
      _t('em08', 'Documentation', 'Take starting moisture and atmospheric readings',
          critical: true),
      _t('em09', 'Mitigation', 'Extract standing water'),
      _t('em10', 'Mitigation', 'Protect or move contents out of the affected area'),
      _t('em11', 'Mitigation', 'Set up containment and floor protection'),
      _t('em12', 'Mitigation',
          'Place air movers and dehumidifiers and record their serial numbers',
          critical: true, proof: ProofType.note),
      _t('em13', 'Mitigation', 'Apply antimicrobial treatment where needed'),
      _t('em14', 'Before leaving', 'Photograph the final equipment setup',
          proof: ProofType.photo),
      _t('em15', 'Before leaving', 'Explain next steps and the timeline to the client'),
      _t('em16', 'Before leaving', 'Report status to the office', critical: true),
    ];

List<TemplateItem> _demo() => [
      _t('dm01', 'Preparation', 'Confirm the demo scope with the office or estimator',
          critical: true),
      _t('dm02', 'Preparation', 'Photograph the area before any demo',
          critical: true, proof: ProofType.photo),
      _t('dm03', 'Preparation',
          'Isolate or lock out electrical, plumbing and gas in the work area',
          critical: true, proof: ProofType.note),
      _t('dm04', 'Preparation',
          'Check for asbestos and lead. Stop and notify the office if suspected',
          critical: true, proof: ProofType.note),
      _t('dm05', 'Preparation', 'Set up dust containment and protect adjacent areas'),
      _t('dm06', 'Preparation', 'Confirm the disposal plan and dumpster location'),
      _t('dm07', 'Demolition',
          'Remove flooring, drywall and insulation as scoped, recording cut heights',
          proof: ProofType.note),
      _t('dm08', 'Demolition', 'Look for hidden moisture, mold or damage while opening up',
          proof: ProofType.note),
      _t('dm09', 'Demolition', 'Photograph exposed framing and conditions',
          proof: ProofType.photo),
      _t('dm10', 'Demolition', 'Bag and remove debris daily'),
      _t('dm11', 'Cleanup & closeout', 'HEPA vacuum and clean the work area'),
      _t('dm12', 'Cleanup & closeout', 'Haul debris and confirm proper disposal'),
      _t('dm13', 'Cleanup & closeout', 'Photograph the finished demo',
          critical: true, proof: ProofType.photo),
      _t('dm14', 'Cleanup & closeout', 'Walk through the site with the crew lead or client',
          critical: true),
      _t('dm15', 'Cleanup & closeout', 'Update the job status and notify the office'),
    ];

List<TemplateItem> _restoration() => [
      _t('rs01', 'Setup', 'Review the scope and moisture map'),
      _t('rs02', 'Setup', 'Photograph the area before starting',
          critical: true, proof: ProofType.photo),
      _t('rs03', 'Setup', 'Set up containment and floor protection'),
      _t('rs04', 'Drying',
          'Place drying equipment according to the drying plan',
          critical: true, proof: ProofType.note),
      _t('rs05', 'Drying', 'Record temperature, humidity and GPP readings daily',
          critical: true),
      _t('rs06', 'Drying', 'Record moisture readings at every monitoring point daily',
          critical: true),
      _t('rs07', 'Drying', 'Adjust or relocate equipment as the structure dries',
          proof: ProofType.note),
      _t('rs08', 'Drying', 'Confirm the dry standard is met before removing equipment',
          critical: true, proof: ProofType.note),
      _t('rs09', 'Cleaning & treatment', 'Clean and sanitize affected surfaces'),
      _t('rs10', 'Cleaning & treatment', 'Apply antimicrobial where needed'),
      _t('rs11', 'Cleaning & treatment',
          'Run HEPA air scrubbers where mold or dust is a concern'),
      _t('rs12', 'Closeout', 'Remove equipment and record final readings',
          critical: true),
      _t('rs13', 'Closeout', 'Photograph the finished work', proof: ProofType.photo),
      _t('rs14', 'Closeout', 'Walk through with the client and get sign-off',
          critical: true),
      _t('rs15', 'Closeout', 'Complete the job report'),
    ];

List<TemplateItem> _build() => [
      _t('bd01', 'Pre-construction', 'Confirm scope, estimate and approvals',
          critical: true),
      _t('bd02', 'Pre-construction', 'Confirm permits are in place if required',
          proof: ProofType.note),
      _t('bd03', 'Pre-construction', 'Order materials and confirm delivery dates'),
      _t('bd04', 'Pre-construction', 'Schedule trades and crew'),
      _t('bd05', 'Pre-construction', 'Photograph the site before starting',
          proof: ProofType.photo),
      _t('bd06', 'Construction', 'Inspect framing and insulation before closing up',
          critical: true, proof: ProofType.photo),
      _t('bd07', 'Construction', 'Hang, tape, mud and sand drywall'),
      _t('bd08', 'Construction', 'Prime and paint'),
      _t('bd09', 'Construction', 'Install flooring, trim and baseboard'),
      _t('bd10', 'Construction', 'Complete electrical and plumbing finish with licensed trades',
          proof: ProofType.note),
      _t('bd11', 'Construction', 'Clean the site at the end of each day'),
      _t('bd12', 'Closeout', 'Complete a punch list walkthrough',
          critical: true, proof: ProofType.note),
      _t('bd13', 'Closeout', 'Fix punch list items and touch up'),
      _t('bd14', 'Closeout', 'Final clean'),
      _t('bd15', 'Closeout', 'Photograph the finished work', proof: ProofType.photo),
      _t('bd16', 'Closeout', 'Get client sign-off', critical: true),
      _t('bd17', 'Closeout', 'Hand over warranty and closeout documents'),
    ];

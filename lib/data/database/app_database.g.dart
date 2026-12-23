// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $JobsTable extends Jobs with TableInfo<$JobsTable, Job> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JobsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _claimNumberMeta = const VerificationMeta(
    'claimNumber',
  );
  @override
  late final GeneratedColumn<String> claimNumber = GeneratedColumn<String>(
    'claim_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientNameMeta = const VerificationMeta(
    'clientName',
  );
  @override
  late final GeneratedColumn<String> clientName = GeneratedColumn<String>(
    'client_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clientPhoneMeta = const VerificationMeta(
    'clientPhone',
  );
  @override
  late final GeneratedColumn<String> clientPhone = GeneratedColumn<String>(
    'client_phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _propertyAddressMeta = const VerificationMeta(
    'propertyAddress',
  );
  @override
  late final GeneratedColumn<String> propertyAddress = GeneratedColumn<String>(
    'property_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lossTypeMeta = const VerificationMeta(
    'lossType',
  );
  @override
  late final GeneratedColumn<String> lossType = GeneratedColumn<String>(
    'loss_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jobCategoryMeta = const VerificationMeta(
    'jobCategory',
  );
  @override
  late final GeneratedColumn<String> jobCategory = GeneratedColumn<String>(
    'job_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('residential'),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('normal'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('not_started'),
  );
  static const VerificationMeta _startAtMeta = const VerificationMeta(
    'startAt',
  );
  @override
  late final GeneratedColumn<DateTime> startAt = GeneratedColumn<DateTime>(
    'start_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endAtMeta = const VerificationMeta('endAt');
  @override
  late final GeneratedColumn<DateTime> endAt = GeneratedColumn<DateTime>(
    'end_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<String> branch = GeneratedColumn<String>(
    'branch',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _insuranceCarrierMeta = const VerificationMeta(
    'insuranceCarrier',
  );
  @override
  late final GeneratedColumn<String> insuranceCarrier = GeneratedColumn<String>(
    'insurance_carrier',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _adjusterNameMeta = const VerificationMeta(
    'adjusterName',
  );
  @override
  late final GeneratedColumn<String> adjusterName = GeneratedColumn<String>(
    'adjuster_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _crewLeadIdMeta = const VerificationMeta(
    'crewLeadId',
  );
  @override
  late final GeneratedColumn<String> crewLeadId = GeneratedColumn<String>(
    'crew_lead_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinnedOfflineMeta = const VerificationMeta(
    'pinnedOffline',
  );
  @override
  late final GeneratedColumn<bool> pinnedOffline = GeneratedColumn<bool>(
    'pinned_offline',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pinned_offline" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressesJsonMeta = const VerificationMeta(
    'addressesJson',
  );
  @override
  late final GeneratedColumn<String> addressesJson = GeneratedColumn<String>(
    'addresses_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherTempCMeta = const VerificationMeta(
    'weatherTempC',
  );
  @override
  late final GeneratedColumn<double> weatherTempC = GeneratedColumn<double>(
    'weather_temp_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherHumidityMeta = const VerificationMeta(
    'weatherHumidity',
  );
  @override
  late final GeneratedColumn<double> weatherHumidity = GeneratedColumn<double>(
    'weather_humidity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherDewPointCMeta = const VerificationMeta(
    'weatherDewPointC',
  );
  @override
  late final GeneratedColumn<double> weatherDewPointC = GeneratedColumn<double>(
    'weather_dew_point_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherAtMeta = const VerificationMeta(
    'weatherAt',
  );
  @override
  late final GeneratedColumn<DateTime> weatherAt = GeneratedColumn<DateTime>(
    'weather_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherPlaceMeta = const VerificationMeta(
    'weatherPlace',
  );
  @override
  late final GeneratedColumn<String> weatherPlace = GeneratedColumn<String>(
    'weather_place',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consentNameMeta = const VerificationMeta(
    'consentName',
  );
  @override
  late final GeneratedColumn<String> consentName = GeneratedColumn<String>(
    'consent_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consentByMeta = const VerificationMeta(
    'consentBy',
  );
  @override
  late final GeneratedColumn<String> consentBy = GeneratedColumn<String>(
    'consent_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consentAtMeta = const VerificationMeta(
    'consentAt',
  );
  @override
  late final GeneratedColumn<DateTime> consentAt = GeneratedColumn<DateTime>(
    'consent_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    claimNumber,
    clientName,
    clientPhone,
    propertyAddress,
    lossType,
    jobCategory,
    priority,
    status,
    startAt,
    endAt,
    branch,
    insuranceCarrier,
    adjusterName,
    crewLeadId,
    pinnedOffline,
    notes,
    addressesJson,
    weatherTempC,
    weatherHumidity,
    weatherDewPointC,
    weatherAt,
    weatherPlace,
    consentName,
    consentBy,
    consentAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'jobs';
  @override
  VerificationContext validateIntegrity(
    Insertable<Job> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('claim_number')) {
      context.handle(
        _claimNumberMeta,
        claimNumber.isAcceptableOrUnknown(
          data['claim_number']!,
          _claimNumberMeta,
        ),
      );
    }
    if (data.containsKey('client_name')) {
      context.handle(
        _clientNameMeta,
        clientName.isAcceptableOrUnknown(data['client_name']!, _clientNameMeta),
      );
    } else if (isInserting) {
      context.missing(_clientNameMeta);
    }
    if (data.containsKey('client_phone')) {
      context.handle(
        _clientPhoneMeta,
        clientPhone.isAcceptableOrUnknown(
          data['client_phone']!,
          _clientPhoneMeta,
        ),
      );
    }
    if (data.containsKey('property_address')) {
      context.handle(
        _propertyAddressMeta,
        propertyAddress.isAcceptableOrUnknown(
          data['property_address']!,
          _propertyAddressMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_propertyAddressMeta);
    }
    if (data.containsKey('loss_type')) {
      context.handle(
        _lossTypeMeta,
        lossType.isAcceptableOrUnknown(data['loss_type']!, _lossTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_lossTypeMeta);
    }
    if (data.containsKey('job_category')) {
      context.handle(
        _jobCategoryMeta,
        jobCategory.isAcceptableOrUnknown(
          data['job_category']!,
          _jobCategoryMeta,
        ),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('start_at')) {
      context.handle(
        _startAtMeta,
        startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta),
      );
    }
    if (data.containsKey('end_at')) {
      context.handle(
        _endAtMeta,
        endAt.isAcceptableOrUnknown(data['end_at']!, _endAtMeta),
      );
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    }
    if (data.containsKey('insurance_carrier')) {
      context.handle(
        _insuranceCarrierMeta,
        insuranceCarrier.isAcceptableOrUnknown(
          data['insurance_carrier']!,
          _insuranceCarrierMeta,
        ),
      );
    }
    if (data.containsKey('adjuster_name')) {
      context.handle(
        _adjusterNameMeta,
        adjusterName.isAcceptableOrUnknown(
          data['adjuster_name']!,
          _adjusterNameMeta,
        ),
      );
    }
    if (data.containsKey('crew_lead_id')) {
      context.handle(
        _crewLeadIdMeta,
        crewLeadId.isAcceptableOrUnknown(
          data['crew_lead_id']!,
          _crewLeadIdMeta,
        ),
      );
    }
    if (data.containsKey('pinned_offline')) {
      context.handle(
        _pinnedOfflineMeta,
        pinnedOffline.isAcceptableOrUnknown(
          data['pinned_offline']!,
          _pinnedOfflineMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('addresses_json')) {
      context.handle(
        _addressesJsonMeta,
        addressesJson.isAcceptableOrUnknown(
          data['addresses_json']!,
          _addressesJsonMeta,
        ),
      );
    }
    if (data.containsKey('weather_temp_c')) {
      context.handle(
        _weatherTempCMeta,
        weatherTempC.isAcceptableOrUnknown(
          data['weather_temp_c']!,
          _weatherTempCMeta,
        ),
      );
    }
    if (data.containsKey('weather_humidity')) {
      context.handle(
        _weatherHumidityMeta,
        weatherHumidity.isAcceptableOrUnknown(
          data['weather_humidity']!,
          _weatherHumidityMeta,
        ),
      );
    }
    if (data.containsKey('weather_dew_point_c')) {
      context.handle(
        _weatherDewPointCMeta,
        weatherDewPointC.isAcceptableOrUnknown(
          data['weather_dew_point_c']!,
          _weatherDewPointCMeta,
        ),
      );
    }
    if (data.containsKey('weather_at')) {
      context.handle(
        _weatherAtMeta,
        weatherAt.isAcceptableOrUnknown(data['weather_at']!, _weatherAtMeta),
      );
    }
    if (data.containsKey('weather_place')) {
      context.handle(
        _weatherPlaceMeta,
        weatherPlace.isAcceptableOrUnknown(
          data['weather_place']!,
          _weatherPlaceMeta,
        ),
      );
    }
    if (data.containsKey('consent_name')) {
      context.handle(
        _consentNameMeta,
        consentName.isAcceptableOrUnknown(
          data['consent_name']!,
          _consentNameMeta,
        ),
      );
    }
    if (data.containsKey('consent_by')) {
      context.handle(
        _consentByMeta,
        consentBy.isAcceptableOrUnknown(data['consent_by']!, _consentByMeta),
      );
    }
    if (data.containsKey('consent_at')) {
      context.handle(
        _consentAtMeta,
        consentAt.isAcceptableOrUnknown(data['consent_at']!, _consentAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Job map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Job(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      claimNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}claim_number'],
      ),
      clientName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_name'],
      )!,
      clientPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_phone'],
      ),
      propertyAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_address'],
      )!,
      lossType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}loss_type'],
      )!,
      jobCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_category'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_at'],
      ),
      endAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_at'],
      ),
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch'],
      ),
      insuranceCarrier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}insurance_carrier'],
      ),
      adjusterName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}adjuster_name'],
      ),
      crewLeadId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crew_lead_id'],
      ),
      pinnedOffline: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pinned_offline'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      addressesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}addresses_json'],
      ),
      weatherTempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weather_temp_c'],
      ),
      weatherHumidity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weather_humidity'],
      ),
      weatherDewPointC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weather_dew_point_c'],
      ),
      weatherAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}weather_at'],
      ),
      weatherPlace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weather_place'],
      ),
      consentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consent_name'],
      ),
      consentBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consent_by'],
      ),
      consentAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}consent_at'],
      ),
    );
  }

  @override
  $JobsTable createAlias(String alias) {
    return $JobsTable(attachedDatabase, alias);
  }
}

class Job extends DataClass implements Insertable<Job> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String? claimNumber;
  final String clientName;
  final String? clientPhone;
  final String propertyAddress;
  final String lossType;
  final String jobCategory;
  final String priority;
  final String status;
  final DateTime? startAt;
  final DateTime? endAt;
  final String? branch;
  final String? insuranceCarrier;
  final String? adjusterName;
  final String? crewLeadId;
  final bool pinnedOffline;
  final String? notes;
  final String? addressesJson;
  final double? weatherTempC;
  final double? weatherHumidity;
  final double? weatherDewPointC;
  final DateTime? weatherAt;
  final String? weatherPlace;
  final String? consentName;
  final String? consentBy;
  final DateTime? consentAt;
  const Job({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    this.claimNumber,
    required this.clientName,
    this.clientPhone,
    required this.propertyAddress,
    required this.lossType,
    required this.jobCategory,
    required this.priority,
    required this.status,
    this.startAt,
    this.endAt,
    this.branch,
    this.insuranceCarrier,
    this.adjusterName,
    this.crewLeadId,
    required this.pinnedOffline,
    this.notes,
    this.addressesJson,
    this.weatherTempC,
    this.weatherHumidity,
    this.weatherDewPointC,
    this.weatherAt,
    this.weatherPlace,
    this.consentName,
    this.consentBy,
    this.consentAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || claimNumber != null) {
      map['claim_number'] = Variable<String>(claimNumber);
    }
    map['client_name'] = Variable<String>(clientName);
    if (!nullToAbsent || clientPhone != null) {
      map['client_phone'] = Variable<String>(clientPhone);
    }
    map['property_address'] = Variable<String>(propertyAddress);
    map['loss_type'] = Variable<String>(lossType);
    map['job_category'] = Variable<String>(jobCategory);
    map['priority'] = Variable<String>(priority);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || startAt != null) {
      map['start_at'] = Variable<DateTime>(startAt);
    }
    if (!nullToAbsent || endAt != null) {
      map['end_at'] = Variable<DateTime>(endAt);
    }
    if (!nullToAbsent || branch != null) {
      map['branch'] = Variable<String>(branch);
    }
    if (!nullToAbsent || insuranceCarrier != null) {
      map['insurance_carrier'] = Variable<String>(insuranceCarrier);
    }
    if (!nullToAbsent || adjusterName != null) {
      map['adjuster_name'] = Variable<String>(adjusterName);
    }
    if (!nullToAbsent || crewLeadId != null) {
      map['crew_lead_id'] = Variable<String>(crewLeadId);
    }
    map['pinned_offline'] = Variable<bool>(pinnedOffline);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || addressesJson != null) {
      map['addresses_json'] = Variable<String>(addressesJson);
    }
    if (!nullToAbsent || weatherTempC != null) {
      map['weather_temp_c'] = Variable<double>(weatherTempC);
    }
    if (!nullToAbsent || weatherHumidity != null) {
      map['weather_humidity'] = Variable<double>(weatherHumidity);
    }
    if (!nullToAbsent || weatherDewPointC != null) {
      map['weather_dew_point_c'] = Variable<double>(weatherDewPointC);
    }
    if (!nullToAbsent || weatherAt != null) {
      map['weather_at'] = Variable<DateTime>(weatherAt);
    }
    if (!nullToAbsent || weatherPlace != null) {
      map['weather_place'] = Variable<String>(weatherPlace);
    }
    if (!nullToAbsent || consentName != null) {
      map['consent_name'] = Variable<String>(consentName);
    }
    if (!nullToAbsent || consentBy != null) {
      map['consent_by'] = Variable<String>(consentBy);
    }
    if (!nullToAbsent || consentAt != null) {
      map['consent_at'] = Variable<DateTime>(consentAt);
    }
    return map;
  }

  JobsCompanion toCompanion(bool nullToAbsent) {
    return JobsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      claimNumber: claimNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(claimNumber),
      clientName: Value(clientName),
      clientPhone: clientPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(clientPhone),
      propertyAddress: Value(propertyAddress),
      lossType: Value(lossType),
      jobCategory: Value(jobCategory),
      priority: Value(priority),
      status: Value(status),
      startAt: startAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startAt),
      endAt: endAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endAt),
      branch: branch == null && nullToAbsent
          ? const Value.absent()
          : Value(branch),
      insuranceCarrier: insuranceCarrier == null && nullToAbsent
          ? const Value.absent()
          : Value(insuranceCarrier),
      adjusterName: adjusterName == null && nullToAbsent
          ? const Value.absent()
          : Value(adjusterName),
      crewLeadId: crewLeadId == null && nullToAbsent
          ? const Value.absent()
          : Value(crewLeadId),
      pinnedOffline: Value(pinnedOffline),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      addressesJson: addressesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(addressesJson),
      weatherTempC: weatherTempC == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherTempC),
      weatherHumidity: weatherHumidity == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherHumidity),
      weatherDewPointC: weatherDewPointC == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherDewPointC),
      weatherAt: weatherAt == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherAt),
      weatherPlace: weatherPlace == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherPlace),
      consentName: consentName == null && nullToAbsent
          ? const Value.absent()
          : Value(consentName),
      consentBy: consentBy == null && nullToAbsent
          ? const Value.absent()
          : Value(consentBy),
      consentAt: consentAt == null && nullToAbsent
          ? const Value.absent()
          : Value(consentAt),
    );
  }

  factory Job.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Job(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      claimNumber: serializer.fromJson<String?>(json['claimNumber']),
      clientName: serializer.fromJson<String>(json['clientName']),
      clientPhone: serializer.fromJson<String?>(json['clientPhone']),
      propertyAddress: serializer.fromJson<String>(json['propertyAddress']),
      lossType: serializer.fromJson<String>(json['lossType']),
      jobCategory: serializer.fromJson<String>(json['jobCategory']),
      priority: serializer.fromJson<String>(json['priority']),
      status: serializer.fromJson<String>(json['status']),
      startAt: serializer.fromJson<DateTime?>(json['startAt']),
      endAt: serializer.fromJson<DateTime?>(json['endAt']),
      branch: serializer.fromJson<String?>(json['branch']),
      insuranceCarrier: serializer.fromJson<String?>(json['insuranceCarrier']),
      adjusterName: serializer.fromJson<String?>(json['adjusterName']),
      crewLeadId: serializer.fromJson<String?>(json['crewLeadId']),
      pinnedOffline: serializer.fromJson<bool>(json['pinnedOffline']),
      notes: serializer.fromJson<String?>(json['notes']),
      addressesJson: serializer.fromJson<String?>(json['addressesJson']),
      weatherTempC: serializer.fromJson<double?>(json['weatherTempC']),
      weatherHumidity: serializer.fromJson<double?>(json['weatherHumidity']),
      weatherDewPointC: serializer.fromJson<double?>(json['weatherDewPointC']),
      weatherAt: serializer.fromJson<DateTime?>(json['weatherAt']),
      weatherPlace: serializer.fromJson<String?>(json['weatherPlace']),
      consentName: serializer.fromJson<String?>(json['consentName']),
      consentBy: serializer.fromJson<String?>(json['consentBy']),
      consentAt: serializer.fromJson<DateTime?>(json['consentAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'claimNumber': serializer.toJson<String?>(claimNumber),
      'clientName': serializer.toJson<String>(clientName),
      'clientPhone': serializer.toJson<String?>(clientPhone),
      'propertyAddress': serializer.toJson<String>(propertyAddress),
      'lossType': serializer.toJson<String>(lossType),
      'jobCategory': serializer.toJson<String>(jobCategory),
      'priority': serializer.toJson<String>(priority),
      'status': serializer.toJson<String>(status),
      'startAt': serializer.toJson<DateTime?>(startAt),
      'endAt': serializer.toJson<DateTime?>(endAt),
      'branch': serializer.toJson<String?>(branch),
      'insuranceCarrier': serializer.toJson<String?>(insuranceCarrier),
      'adjusterName': serializer.toJson<String?>(adjusterName),
      'crewLeadId': serializer.toJson<String?>(crewLeadId),
      'pinnedOffline': serializer.toJson<bool>(pinnedOffline),
      'notes': serializer.toJson<String?>(notes),
      'addressesJson': serializer.toJson<String?>(addressesJson),
      'weatherTempC': serializer.toJson<double?>(weatherTempC),
      'weatherHumidity': serializer.toJson<double?>(weatherHumidity),
      'weatherDewPointC': serializer.toJson<double?>(weatherDewPointC),
      'weatherAt': serializer.toJson<DateTime?>(weatherAt),
      'weatherPlace': serializer.toJson<String?>(weatherPlace),
      'consentName': serializer.toJson<String?>(consentName),
      'consentBy': serializer.toJson<String?>(consentBy),
      'consentAt': serializer.toJson<DateTime?>(consentAt),
    };
  }

  Job copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    Value<String?> claimNumber = const Value.absent(),
    String? clientName,
    Value<String?> clientPhone = const Value.absent(),
    String? propertyAddress,
    String? lossType,
    String? jobCategory,
    String? priority,
    String? status,
    Value<DateTime?> startAt = const Value.absent(),
    Value<DateTime?> endAt = const Value.absent(),
    Value<String?> branch = const Value.absent(),
    Value<String?> insuranceCarrier = const Value.absent(),
    Value<String?> adjusterName = const Value.absent(),
    Value<String?> crewLeadId = const Value.absent(),
    bool? pinnedOffline,
    Value<String?> notes = const Value.absent(),
    Value<String?> addressesJson = const Value.absent(),
    Value<double?> weatherTempC = const Value.absent(),
    Value<double?> weatherHumidity = const Value.absent(),
    Value<double?> weatherDewPointC = const Value.absent(),
    Value<DateTime?> weatherAt = const Value.absent(),
    Value<String?> weatherPlace = const Value.absent(),
    Value<String?> consentName = const Value.absent(),
    Value<String?> consentBy = const Value.absent(),
    Value<DateTime?> consentAt = const Value.absent(),
  }) => Job(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    claimNumber: claimNumber.present ? claimNumber.value : this.claimNumber,
    clientName: clientName ?? this.clientName,
    clientPhone: clientPhone.present ? clientPhone.value : this.clientPhone,
    propertyAddress: propertyAddress ?? this.propertyAddress,
    lossType: lossType ?? this.lossType,
    jobCategory: jobCategory ?? this.jobCategory,
    priority: priority ?? this.priority,
    status: status ?? this.status,
    startAt: startAt.present ? startAt.value : this.startAt,
    endAt: endAt.present ? endAt.value : this.endAt,
    branch: branch.present ? branch.value : this.branch,
    insuranceCarrier: insuranceCarrier.present
        ? insuranceCarrier.value
        : this.insuranceCarrier,
    adjusterName: adjusterName.present ? adjusterName.value : this.adjusterName,
    crewLeadId: crewLeadId.present ? crewLeadId.value : this.crewLeadId,
    pinnedOffline: pinnedOffline ?? this.pinnedOffline,
    notes: notes.present ? notes.value : this.notes,
    addressesJson: addressesJson.present
        ? addressesJson.value
        : this.addressesJson,
    weatherTempC: weatherTempC.present ? weatherTempC.value : this.weatherTempC,
    weatherHumidity: weatherHumidity.present
        ? weatherHumidity.value
        : this.weatherHumidity,
    weatherDewPointC: weatherDewPointC.present
        ? weatherDewPointC.value
        : this.weatherDewPointC,
    weatherAt: weatherAt.present ? weatherAt.value : this.weatherAt,
    weatherPlace: weatherPlace.present ? weatherPlace.value : this.weatherPlace,
    consentName: consentName.present ? consentName.value : this.consentName,
    consentBy: consentBy.present ? consentBy.value : this.consentBy,
    consentAt: consentAt.present ? consentAt.value : this.consentAt,
  );
  Job copyWithCompanion(JobsCompanion data) {
    return Job(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      claimNumber: data.claimNumber.present
          ? data.claimNumber.value
          : this.claimNumber,
      clientName: data.clientName.present
          ? data.clientName.value
          : this.clientName,
      clientPhone: data.clientPhone.present
          ? data.clientPhone.value
          : this.clientPhone,
      propertyAddress: data.propertyAddress.present
          ? data.propertyAddress.value
          : this.propertyAddress,
      lossType: data.lossType.present ? data.lossType.value : this.lossType,
      jobCategory: data.jobCategory.present
          ? data.jobCategory.value
          : this.jobCategory,
      priority: data.priority.present ? data.priority.value : this.priority,
      status: data.status.present ? data.status.value : this.status,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      branch: data.branch.present ? data.branch.value : this.branch,
      insuranceCarrier: data.insuranceCarrier.present
          ? data.insuranceCarrier.value
          : this.insuranceCarrier,
      adjusterName: data.adjusterName.present
          ? data.adjusterName.value
          : this.adjusterName,
      crewLeadId: data.crewLeadId.present
          ? data.crewLeadId.value
          : this.crewLeadId,
      pinnedOffline: data.pinnedOffline.present
          ? data.pinnedOffline.value
          : this.pinnedOffline,
      notes: data.notes.present ? data.notes.value : this.notes,
      addressesJson: data.addressesJson.present
          ? data.addressesJson.value
          : this.addressesJson,
      weatherTempC: data.weatherTempC.present
          ? data.weatherTempC.value
          : this.weatherTempC,
      weatherHumidity: data.weatherHumidity.present
          ? data.weatherHumidity.value
          : this.weatherHumidity,
      weatherDewPointC: data.weatherDewPointC.present
          ? data.weatherDewPointC.value
          : this.weatherDewPointC,
      weatherAt: data.weatherAt.present ? data.weatherAt.value : this.weatherAt,
      weatherPlace: data.weatherPlace.present
          ? data.weatherPlace.value
          : this.weatherPlace,
      consentName: data.consentName.present
          ? data.consentName.value
          : this.consentName,
      consentBy: data.consentBy.present ? data.consentBy.value : this.consentBy,
      consentAt: data.consentAt.present ? data.consentAt.value : this.consentAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Job(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('claimNumber: $claimNumber, ')
          ..write('clientName: $clientName, ')
          ..write('clientPhone: $clientPhone, ')
          ..write('propertyAddress: $propertyAddress, ')
          ..write('lossType: $lossType, ')
          ..write('jobCategory: $jobCategory, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('branch: $branch, ')
          ..write('insuranceCarrier: $insuranceCarrier, ')
          ..write('adjusterName: $adjusterName, ')
          ..write('crewLeadId: $crewLeadId, ')
          ..write('pinnedOffline: $pinnedOffline, ')
          ..write('notes: $notes, ')
          ..write('addressesJson: $addressesJson, ')
          ..write('weatherTempC: $weatherTempC, ')
          ..write('weatherHumidity: $weatherHumidity, ')
          ..write('weatherDewPointC: $weatherDewPointC, ')
          ..write('weatherAt: $weatherAt, ')
          ..write('weatherPlace: $weatherPlace, ')
          ..write('consentName: $consentName, ')
          ..write('consentBy: $consentBy, ')
          ..write('consentAt: $consentAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    claimNumber,
    clientName,
    clientPhone,
    propertyAddress,
    lossType,
    jobCategory,
    priority,
    status,
    startAt,
    endAt,
    branch,
    insuranceCarrier,
    adjusterName,
    crewLeadId,
    pinnedOffline,
    notes,
    addressesJson,
    weatherTempC,
    weatherHumidity,
    weatherDewPointC,
    weatherAt,
    weatherPlace,
    consentName,
    consentBy,
    consentAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Job &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.claimNumber == this.claimNumber &&
          other.clientName == this.clientName &&
          other.clientPhone == this.clientPhone &&
          other.propertyAddress == this.propertyAddress &&
          other.lossType == this.lossType &&
          other.jobCategory == this.jobCategory &&
          other.priority == this.priority &&
          other.status == this.status &&
          other.startAt == this.startAt &&
          other.endAt == this.endAt &&
          other.branch == this.branch &&
          other.insuranceCarrier == this.insuranceCarrier &&
          other.adjusterName == this.adjusterName &&
          other.crewLeadId == this.crewLeadId &&
          other.pinnedOffline == this.pinnedOffline &&
          other.notes == this.notes &&
          other.addressesJson == this.addressesJson &&
          other.weatherTempC == this.weatherTempC &&
          other.weatherHumidity == this.weatherHumidity &&
          other.weatherDewPointC == this.weatherDewPointC &&
          other.weatherAt == this.weatherAt &&
          other.weatherPlace == this.weatherPlace &&
          other.consentName == this.consentName &&
          other.consentBy == this.consentBy &&
          other.consentAt == this.consentAt);
}

class JobsCompanion extends UpdateCompanion<Job> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String?> claimNumber;
  final Value<String> clientName;
  final Value<String?> clientPhone;
  final Value<String> propertyAddress;
  final Value<String> lossType;
  final Value<String> jobCategory;
  final Value<String> priority;
  final Value<String> status;
  final Value<DateTime?> startAt;
  final Value<DateTime?> endAt;
  final Value<String?> branch;
  final Value<String?> insuranceCarrier;
  final Value<String?> adjusterName;
  final Value<String?> crewLeadId;
  final Value<bool> pinnedOffline;
  final Value<String?> notes;
  final Value<String?> addressesJson;
  final Value<double?> weatherTempC;
  final Value<double?> weatherHumidity;
  final Value<double?> weatherDewPointC;
  final Value<DateTime?> weatherAt;
  final Value<String?> weatherPlace;
  final Value<String?> consentName;
  final Value<String?> consentBy;
  final Value<DateTime?> consentAt;
  final Value<int> rowid;
  const JobsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.claimNumber = const Value.absent(),
    this.clientName = const Value.absent(),
    this.clientPhone = const Value.absent(),
    this.propertyAddress = const Value.absent(),
    this.lossType = const Value.absent(),
    this.jobCategory = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.startAt = const Value.absent(),
    this.endAt = const Value.absent(),
    this.branch = const Value.absent(),
    this.insuranceCarrier = const Value.absent(),
    this.adjusterName = const Value.absent(),
    this.crewLeadId = const Value.absent(),
    this.pinnedOffline = const Value.absent(),
    this.notes = const Value.absent(),
    this.addressesJson = const Value.absent(),
    this.weatherTempC = const Value.absent(),
    this.weatherHumidity = const Value.absent(),
    this.weatherDewPointC = const Value.absent(),
    this.weatherAt = const Value.absent(),
    this.weatherPlace = const Value.absent(),
    this.consentName = const Value.absent(),
    this.consentBy = const Value.absent(),
    this.consentAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JobsCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.claimNumber = const Value.absent(),
    required String clientName,
    this.clientPhone = const Value.absent(),
    required String propertyAddress,
    required String lossType,
    this.jobCategory = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.startAt = const Value.absent(),
    this.endAt = const Value.absent(),
    this.branch = const Value.absent(),
    this.insuranceCarrier = const Value.absent(),
    this.adjusterName = const Value.absent(),
    this.crewLeadId = const Value.absent(),
    this.pinnedOffline = const Value.absent(),
    this.notes = const Value.absent(),
    this.addressesJson = const Value.absent(),
    this.weatherTempC = const Value.absent(),
    this.weatherHumidity = const Value.absent(),
    this.weatherDewPointC = const Value.absent(),
    this.weatherAt = const Value.absent(),
    this.weatherPlace = const Value.absent(),
    this.consentName = const Value.absent(),
    this.consentBy = const Value.absent(),
    this.consentAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       clientName = Value(clientName),
       propertyAddress = Value(propertyAddress),
       lossType = Value(lossType);
  static Insertable<Job> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? claimNumber,
    Expression<String>? clientName,
    Expression<String>? clientPhone,
    Expression<String>? propertyAddress,
    Expression<String>? lossType,
    Expression<String>? jobCategory,
    Expression<String>? priority,
    Expression<String>? status,
    Expression<DateTime>? startAt,
    Expression<DateTime>? endAt,
    Expression<String>? branch,
    Expression<String>? insuranceCarrier,
    Expression<String>? adjusterName,
    Expression<String>? crewLeadId,
    Expression<bool>? pinnedOffline,
    Expression<String>? notes,
    Expression<String>? addressesJson,
    Expression<double>? weatherTempC,
    Expression<double>? weatherHumidity,
    Expression<double>? weatherDewPointC,
    Expression<DateTime>? weatherAt,
    Expression<String>? weatherPlace,
    Expression<String>? consentName,
    Expression<String>? consentBy,
    Expression<DateTime>? consentAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (claimNumber != null) 'claim_number': claimNumber,
      if (clientName != null) 'client_name': clientName,
      if (clientPhone != null) 'client_phone': clientPhone,
      if (propertyAddress != null) 'property_address': propertyAddress,
      if (lossType != null) 'loss_type': lossType,
      if (jobCategory != null) 'job_category': jobCategory,
      if (priority != null) 'priority': priority,
      if (status != null) 'status': status,
      if (startAt != null) 'start_at': startAt,
      if (endAt != null) 'end_at': endAt,
      if (branch != null) 'branch': branch,
      if (insuranceCarrier != null) 'insurance_carrier': insuranceCarrier,
      if (adjusterName != null) 'adjuster_name': adjusterName,
      if (crewLeadId != null) 'crew_lead_id': crewLeadId,
      if (pinnedOffline != null) 'pinned_offline': pinnedOffline,
      if (notes != null) 'notes': notes,
      if (addressesJson != null) 'addresses_json': addressesJson,
      if (weatherTempC != null) 'weather_temp_c': weatherTempC,
      if (weatherHumidity != null) 'weather_humidity': weatherHumidity,
      if (weatherDewPointC != null) 'weather_dew_point_c': weatherDewPointC,
      if (weatherAt != null) 'weather_at': weatherAt,
      if (weatherPlace != null) 'weather_place': weatherPlace,
      if (consentName != null) 'consent_name': consentName,
      if (consentBy != null) 'consent_by': consentBy,
      if (consentAt != null) 'consent_at': consentAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JobsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String?>? claimNumber,
    Value<String>? clientName,
    Value<String?>? clientPhone,
    Value<String>? propertyAddress,
    Value<String>? lossType,
    Value<String>? jobCategory,
    Value<String>? priority,
    Value<String>? status,
    Value<DateTime?>? startAt,
    Value<DateTime?>? endAt,
    Value<String?>? branch,
    Value<String?>? insuranceCarrier,
    Value<String?>? adjusterName,
    Value<String?>? crewLeadId,
    Value<bool>? pinnedOffline,
    Value<String?>? notes,
    Value<String?>? addressesJson,
    Value<double?>? weatherTempC,
    Value<double?>? weatherHumidity,
    Value<double?>? weatherDewPointC,
    Value<DateTime?>? weatherAt,
    Value<String?>? weatherPlace,
    Value<String?>? consentName,
    Value<String?>? consentBy,
    Value<DateTime?>? consentAt,
    Value<int>? rowid,
  }) {
    return JobsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      claimNumber: claimNumber ?? this.claimNumber,
      clientName: clientName ?? this.clientName,
      clientPhone: clientPhone ?? this.clientPhone,
      propertyAddress: propertyAddress ?? this.propertyAddress,
      lossType: lossType ?? this.lossType,
      jobCategory: jobCategory ?? this.jobCategory,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      branch: branch ?? this.branch,
      insuranceCarrier: insuranceCarrier ?? this.insuranceCarrier,
      adjusterName: adjusterName ?? this.adjusterName,
      crewLeadId: crewLeadId ?? this.crewLeadId,
      pinnedOffline: pinnedOffline ?? this.pinnedOffline,
      notes: notes ?? this.notes,
      addressesJson: addressesJson ?? this.addressesJson,
      weatherTempC: weatherTempC ?? this.weatherTempC,
      weatherHumidity: weatherHumidity ?? this.weatherHumidity,
      weatherDewPointC: weatherDewPointC ?? this.weatherDewPointC,
      weatherAt: weatherAt ?? this.weatherAt,
      weatherPlace: weatherPlace ?? this.weatherPlace,
      consentName: consentName ?? this.consentName,
      consentBy: consentBy ?? this.consentBy,
      consentAt: consentAt ?? this.consentAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (claimNumber.present) {
      map['claim_number'] = Variable<String>(claimNumber.value);
    }
    if (clientName.present) {
      map['client_name'] = Variable<String>(clientName.value);
    }
    if (clientPhone.present) {
      map['client_phone'] = Variable<String>(clientPhone.value);
    }
    if (propertyAddress.present) {
      map['property_address'] = Variable<String>(propertyAddress.value);
    }
    if (lossType.present) {
      map['loss_type'] = Variable<String>(lossType.value);
    }
    if (jobCategory.present) {
      map['job_category'] = Variable<String>(jobCategory.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<DateTime>(startAt.value);
    }
    if (endAt.present) {
      map['end_at'] = Variable<DateTime>(endAt.value);
    }
    if (branch.present) {
      map['branch'] = Variable<String>(branch.value);
    }
    if (insuranceCarrier.present) {
      map['insurance_carrier'] = Variable<String>(insuranceCarrier.value);
    }
    if (adjusterName.present) {
      map['adjuster_name'] = Variable<String>(adjusterName.value);
    }
    if (crewLeadId.present) {
      map['crew_lead_id'] = Variable<String>(crewLeadId.value);
    }
    if (pinnedOffline.present) {
      map['pinned_offline'] = Variable<bool>(pinnedOffline.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (addressesJson.present) {
      map['addresses_json'] = Variable<String>(addressesJson.value);
    }
    if (weatherTempC.present) {
      map['weather_temp_c'] = Variable<double>(weatherTempC.value);
    }
    if (weatherHumidity.present) {
      map['weather_humidity'] = Variable<double>(weatherHumidity.value);
    }
    if (weatherDewPointC.present) {
      map['weather_dew_point_c'] = Variable<double>(weatherDewPointC.value);
    }
    if (weatherAt.present) {
      map['weather_at'] = Variable<DateTime>(weatherAt.value);
    }
    if (weatherPlace.present) {
      map['weather_place'] = Variable<String>(weatherPlace.value);
    }
    if (consentName.present) {
      map['consent_name'] = Variable<String>(consentName.value);
    }
    if (consentBy.present) {
      map['consent_by'] = Variable<String>(consentBy.value);
    }
    if (consentAt.present) {
      map['consent_at'] = Variable<DateTime>(consentAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JobsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('claimNumber: $claimNumber, ')
          ..write('clientName: $clientName, ')
          ..write('clientPhone: $clientPhone, ')
          ..write('propertyAddress: $propertyAddress, ')
          ..write('lossType: $lossType, ')
          ..write('jobCategory: $jobCategory, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('branch: $branch, ')
          ..write('insuranceCarrier: $insuranceCarrier, ')
          ..write('adjusterName: $adjusterName, ')
          ..write('crewLeadId: $crewLeadId, ')
          ..write('pinnedOffline: $pinnedOffline, ')
          ..write('notes: $notes, ')
          ..write('addressesJson: $addressesJson, ')
          ..write('weatherTempC: $weatherTempC, ')
          ..write('weatherHumidity: $weatherHumidity, ')
          ..write('weatherDewPointC: $weatherDewPointC, ')
          ..write('weatherAt: $weatherAt, ')
          ..write('weatherPlace: $weatherPlace, ')
          ..write('consentName: $consentName, ')
          ..write('consentBy: $consentBy, ')
          ..write('consentAt: $consentAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoomsTable extends Rooms with TableInfo<$RoomsTable, Room> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
    'job_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES jobs (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lengthFtMeta = const VerificationMeta(
    'lengthFt',
  );
  @override
  late final GeneratedColumn<double> lengthFt = GeneratedColumn<double>(
    'length_ft',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _widthFtMeta = const VerificationMeta(
    'widthFt',
  );
  @override
  late final GeneratedColumn<double> widthFt = GeneratedColumn<double>(
    'width_ft',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightFtMeta = const VerificationMeta(
    'heightFt',
  );
  @override
  late final GeneratedColumn<double> heightFt = GeneratedColumn<double>(
    'height_ft',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(8.0),
  );
  static const VerificationMeta _doorCountMeta = const VerificationMeta(
    'doorCount',
  );
  @override
  late final GeneratedColumn<int> doorCount = GeneratedColumn<int>(
    'door_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _windowCountMeta = const VerificationMeta(
    'windowCount',
  );
  @override
  late final GeneratedColumn<int> windowCount = GeneratedColumn<int>(
    'window_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _cutHeightFtMeta = const VerificationMeta(
    'cutHeightFt',
  );
  @override
  late final GeneratedColumn<double> cutHeightFt = GeneratedColumn<double>(
    'cut_height_ft',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scanSourceMeta = const VerificationMeta(
    'scanSource',
  );
  @override
  late final GeneratedColumn<String> scanSource = GeneratedColumn<String>(
    'scan_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
  );
  static const VerificationMeta _scanDataPathMeta = const VerificationMeta(
    'scanDataPath',
  );
  @override
  late final GeneratedColumn<String> scanDataPath = GeneratedColumn<String>(
    'scan_data_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _usdzPathMeta = const VerificationMeta(
    'usdzPath',
  );
  @override
  late final GeneratedColumn<String> usdzPath = GeneratedColumn<String>(
    'usdz_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _floorAreaSqFtMeta = const VerificationMeta(
    'floorAreaSqFt',
  );
  @override
  late final GeneratedColumn<double> floorAreaSqFt = GeneratedColumn<double>(
    'floor_area_sq_ft',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wallAreaSqFtMeta = const VerificationMeta(
    'wallAreaSqFt',
  );
  @override
  late final GeneratedColumn<double> wallAreaSqFt = GeneratedColumn<double>(
    'wall_area_sq_ft',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _perimeterFtMeta = const VerificationMeta(
    'perimeterFt',
  );
  @override
  late final GeneratedColumn<double> perimeterFt = GeneratedColumn<double>(
    'perimeter_ft',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _planJsonMeta = const VerificationMeta(
    'planJson',
  );
  @override
  late final GeneratedColumn<String> planJson = GeneratedColumn<String>(
    'plan_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    name,
    lengthFt,
    widthFt,
    heightFt,
    doorCount,
    windowCount,
    cutHeightFt,
    scanSource,
    scanDataPath,
    usdzPath,
    floorAreaSqFt,
    wallAreaSqFt,
    perimeterFt,
    planJson,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rooms';
  @override
  VerificationContext validateIntegrity(
    Insertable<Room> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('job_id')) {
      context.handle(
        _jobIdMeta,
        jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta),
      );
    } else if (isInserting) {
      context.missing(_jobIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('length_ft')) {
      context.handle(
        _lengthFtMeta,
        lengthFt.isAcceptableOrUnknown(data['length_ft']!, _lengthFtMeta),
      );
    }
    if (data.containsKey('width_ft')) {
      context.handle(
        _widthFtMeta,
        widthFt.isAcceptableOrUnknown(data['width_ft']!, _widthFtMeta),
      );
    }
    if (data.containsKey('height_ft')) {
      context.handle(
        _heightFtMeta,
        heightFt.isAcceptableOrUnknown(data['height_ft']!, _heightFtMeta),
      );
    }
    if (data.containsKey('door_count')) {
      context.handle(
        _doorCountMeta,
        doorCount.isAcceptableOrUnknown(data['door_count']!, _doorCountMeta),
      );
    }
    if (data.containsKey('window_count')) {
      context.handle(
        _windowCountMeta,
        windowCount.isAcceptableOrUnknown(
          data['window_count']!,
          _windowCountMeta,
        ),
      );
    }
    if (data.containsKey('cut_height_ft')) {
      context.handle(
        _cutHeightFtMeta,
        cutHeightFt.isAcceptableOrUnknown(
          data['cut_height_ft']!,
          _cutHeightFtMeta,
        ),
      );
    }
    if (data.containsKey('scan_source')) {
      context.handle(
        _scanSourceMeta,
        scanSource.isAcceptableOrUnknown(data['scan_source']!, _scanSourceMeta),
      );
    }
    if (data.containsKey('scan_data_path')) {
      context.handle(
        _scanDataPathMeta,
        scanDataPath.isAcceptableOrUnknown(
          data['scan_data_path']!,
          _scanDataPathMeta,
        ),
      );
    }
    if (data.containsKey('usdz_path')) {
      context.handle(
        _usdzPathMeta,
        usdzPath.isAcceptableOrUnknown(data['usdz_path']!, _usdzPathMeta),
      );
    }
    if (data.containsKey('floor_area_sq_ft')) {
      context.handle(
        _floorAreaSqFtMeta,
        floorAreaSqFt.isAcceptableOrUnknown(
          data['floor_area_sq_ft']!,
          _floorAreaSqFtMeta,
        ),
      );
    }
    if (data.containsKey('wall_area_sq_ft')) {
      context.handle(
        _wallAreaSqFtMeta,
        wallAreaSqFt.isAcceptableOrUnknown(
          data['wall_area_sq_ft']!,
          _wallAreaSqFtMeta,
        ),
      );
    }
    if (data.containsKey('perimeter_ft')) {
      context.handle(
        _perimeterFtMeta,
        perimeterFt.isAcceptableOrUnknown(
          data['perimeter_ft']!,
          _perimeterFtMeta,
        ),
      );
    }
    if (data.containsKey('plan_json')) {
      context.handle(
        _planJsonMeta,
        planJson.isAcceptableOrUnknown(data['plan_json']!, _planJsonMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Room map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Room(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      jobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      lengthFt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}length_ft'],
      ),
      widthFt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}width_ft'],
      ),
      heightFt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_ft'],
      )!,
      doorCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}door_count'],
      )!,
      windowCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}window_count'],
      )!,
      cutHeightFt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cut_height_ft'],
      ),
      scanSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scan_source'],
      )!,
      scanDataPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scan_data_path'],
      ),
      usdzPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usdz_path'],
      ),
      floorAreaSqFt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}floor_area_sq_ft'],
      ),
      wallAreaSqFt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}wall_area_sq_ft'],
      ),
      perimeterFt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}perimeter_ft'],
      ),
      planJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_json'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $RoomsTable createAlias(String alias) {
    return $RoomsTable(attachedDatabase, alias);
  }
}

class Room extends DataClass implements Insertable<Room> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String jobId;
  final String name;
  final double? lengthFt;
  final double? widthFt;
  final double heightFt;
  final int doorCount;
  final int windowCount;
  final double? cutHeightFt;
  final String scanSource;
  final String? scanDataPath;
  final String? usdzPath;
  final double? floorAreaSqFt;
  final double? wallAreaSqFt;
  final double? perimeterFt;
  final String? planJson;
  final String? notes;
  const Room({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.jobId,
    required this.name,
    this.lengthFt,
    this.widthFt,
    required this.heightFt,
    required this.doorCount,
    required this.windowCount,
    this.cutHeightFt,
    required this.scanSource,
    this.scanDataPath,
    this.usdzPath,
    this.floorAreaSqFt,
    this.wallAreaSqFt,
    this.perimeterFt,
    this.planJson,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['job_id'] = Variable<String>(jobId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || lengthFt != null) {
      map['length_ft'] = Variable<double>(lengthFt);
    }
    if (!nullToAbsent || widthFt != null) {
      map['width_ft'] = Variable<double>(widthFt);
    }
    map['height_ft'] = Variable<double>(heightFt);
    map['door_count'] = Variable<int>(doorCount);
    map['window_count'] = Variable<int>(windowCount);
    if (!nullToAbsent || cutHeightFt != null) {
      map['cut_height_ft'] = Variable<double>(cutHeightFt);
    }
    map['scan_source'] = Variable<String>(scanSource);
    if (!nullToAbsent || scanDataPath != null) {
      map['scan_data_path'] = Variable<String>(scanDataPath);
    }
    if (!nullToAbsent || usdzPath != null) {
      map['usdz_path'] = Variable<String>(usdzPath);
    }
    if (!nullToAbsent || floorAreaSqFt != null) {
      map['floor_area_sq_ft'] = Variable<double>(floorAreaSqFt);
    }
    if (!nullToAbsent || wallAreaSqFt != null) {
      map['wall_area_sq_ft'] = Variable<double>(wallAreaSqFt);
    }
    if (!nullToAbsent || perimeterFt != null) {
      map['perimeter_ft'] = Variable<double>(perimeterFt);
    }
    if (!nullToAbsent || planJson != null) {
      map['plan_json'] = Variable<String>(planJson);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  RoomsCompanion toCompanion(bool nullToAbsent) {
    return RoomsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      jobId: Value(jobId),
      name: Value(name),
      lengthFt: lengthFt == null && nullToAbsent
          ? const Value.absent()
          : Value(lengthFt),
      widthFt: widthFt == null && nullToAbsent
          ? const Value.absent()
          : Value(widthFt),
      heightFt: Value(heightFt),
      doorCount: Value(doorCount),
      windowCount: Value(windowCount),
      cutHeightFt: cutHeightFt == null && nullToAbsent
          ? const Value.absent()
          : Value(cutHeightFt),
      scanSource: Value(scanSource),
      scanDataPath: scanDataPath == null && nullToAbsent
          ? const Value.absent()
          : Value(scanDataPath),
      usdzPath: usdzPath == null && nullToAbsent
          ? const Value.absent()
          : Value(usdzPath),
      floorAreaSqFt: floorAreaSqFt == null && nullToAbsent
          ? const Value.absent()
          : Value(floorAreaSqFt),
      wallAreaSqFt: wallAreaSqFt == null && nullToAbsent
          ? const Value.absent()
          : Value(wallAreaSqFt),
      perimeterFt: perimeterFt == null && nullToAbsent
          ? const Value.absent()
          : Value(perimeterFt),
      planJson: planJson == null && nullToAbsent
          ? const Value.absent()
          : Value(planJson),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Room.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Room(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      jobId: serializer.fromJson<String>(json['jobId']),
      name: serializer.fromJson<String>(json['name']),
      lengthFt: serializer.fromJson<double?>(json['lengthFt']),
      widthFt: serializer.fromJson<double?>(json['widthFt']),
      heightFt: serializer.fromJson<double>(json['heightFt']),
      doorCount: serializer.fromJson<int>(json['doorCount']),
      windowCount: serializer.fromJson<int>(json['windowCount']),
      cutHeightFt: serializer.fromJson<double?>(json['cutHeightFt']),
      scanSource: serializer.fromJson<String>(json['scanSource']),
      scanDataPath: serializer.fromJson<String?>(json['scanDataPath']),
      usdzPath: serializer.fromJson<String?>(json['usdzPath']),
      floorAreaSqFt: serializer.fromJson<double?>(json['floorAreaSqFt']),
      wallAreaSqFt: serializer.fromJson<double?>(json['wallAreaSqFt']),
      perimeterFt: serializer.fromJson<double?>(json['perimeterFt']),
      planJson: serializer.fromJson<String?>(json['planJson']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'jobId': serializer.toJson<String>(jobId),
      'name': serializer.toJson<String>(name),
      'lengthFt': serializer.toJson<double?>(lengthFt),
      'widthFt': serializer.toJson<double?>(widthFt),
      'heightFt': serializer.toJson<double>(heightFt),
      'doorCount': serializer.toJson<int>(doorCount),
      'windowCount': serializer.toJson<int>(windowCount),
      'cutHeightFt': serializer.toJson<double?>(cutHeightFt),
      'scanSource': serializer.toJson<String>(scanSource),
      'scanDataPath': serializer.toJson<String?>(scanDataPath),
      'usdzPath': serializer.toJson<String?>(usdzPath),
      'floorAreaSqFt': serializer.toJson<double?>(floorAreaSqFt),
      'wallAreaSqFt': serializer.toJson<double?>(wallAreaSqFt),
      'perimeterFt': serializer.toJson<double?>(perimeterFt),
      'planJson': serializer.toJson<String?>(planJson),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Room copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? jobId,
    String? name,
    Value<double?> lengthFt = const Value.absent(),
    Value<double?> widthFt = const Value.absent(),
    double? heightFt,
    int? doorCount,
    int? windowCount,
    Value<double?> cutHeightFt = const Value.absent(),
    String? scanSource,
    Value<String?> scanDataPath = const Value.absent(),
    Value<String?> usdzPath = const Value.absent(),
    Value<double?> floorAreaSqFt = const Value.absent(),
    Value<double?> wallAreaSqFt = const Value.absent(),
    Value<double?> perimeterFt = const Value.absent(),
    Value<String?> planJson = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => Room(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    jobId: jobId ?? this.jobId,
    name: name ?? this.name,
    lengthFt: lengthFt.present ? lengthFt.value : this.lengthFt,
    widthFt: widthFt.present ? widthFt.value : this.widthFt,
    heightFt: heightFt ?? this.heightFt,
    doorCount: doorCount ?? this.doorCount,
    windowCount: windowCount ?? this.windowCount,
    cutHeightFt: cutHeightFt.present ? cutHeightFt.value : this.cutHeightFt,
    scanSource: scanSource ?? this.scanSource,
    scanDataPath: scanDataPath.present ? scanDataPath.value : this.scanDataPath,
    usdzPath: usdzPath.present ? usdzPath.value : this.usdzPath,
    floorAreaSqFt: floorAreaSqFt.present
        ? floorAreaSqFt.value
        : this.floorAreaSqFt,
    wallAreaSqFt: wallAreaSqFt.present ? wallAreaSqFt.value : this.wallAreaSqFt,
    perimeterFt: perimeterFt.present ? perimeterFt.value : this.perimeterFt,
    planJson: planJson.present ? planJson.value : this.planJson,
    notes: notes.present ? notes.value : this.notes,
  );
  Room copyWithCompanion(RoomsCompanion data) {
    return Room(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      name: data.name.present ? data.name.value : this.name,
      lengthFt: data.lengthFt.present ? data.lengthFt.value : this.lengthFt,
      widthFt: data.widthFt.present ? data.widthFt.value : this.widthFt,
      heightFt: data.heightFt.present ? data.heightFt.value : this.heightFt,
      doorCount: data.doorCount.present ? data.doorCount.value : this.doorCount,
      windowCount: data.windowCount.present
          ? data.windowCount.value
          : this.windowCount,
      cutHeightFt: data.cutHeightFt.present
          ? data.cutHeightFt.value
          : this.cutHeightFt,
      scanSource: data.scanSource.present
          ? data.scanSource.value
          : this.scanSource,
      scanDataPath: data.scanDataPath.present
          ? data.scanDataPath.value
          : this.scanDataPath,
      usdzPath: data.usdzPath.present ? data.usdzPath.value : this.usdzPath,
      floorAreaSqFt: data.floorAreaSqFt.present
          ? data.floorAreaSqFt.value
          : this.floorAreaSqFt,
      wallAreaSqFt: data.wallAreaSqFt.present
          ? data.wallAreaSqFt.value
          : this.wallAreaSqFt,
      perimeterFt: data.perimeterFt.present
          ? data.perimeterFt.value
          : this.perimeterFt,
      planJson: data.planJson.present ? data.planJson.value : this.planJson,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Room(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('name: $name, ')
          ..write('lengthFt: $lengthFt, ')
          ..write('widthFt: $widthFt, ')
          ..write('heightFt: $heightFt, ')
          ..write('doorCount: $doorCount, ')
          ..write('windowCount: $windowCount, ')
          ..write('cutHeightFt: $cutHeightFt, ')
          ..write('scanSource: $scanSource, ')
          ..write('scanDataPath: $scanDataPath, ')
          ..write('usdzPath: $usdzPath, ')
          ..write('floorAreaSqFt: $floorAreaSqFt, ')
          ..write('wallAreaSqFt: $wallAreaSqFt, ')
          ..write('perimeterFt: $perimeterFt, ')
          ..write('planJson: $planJson, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    name,
    lengthFt,
    widthFt,
    heightFt,
    doorCount,
    windowCount,
    cutHeightFt,
    scanSource,
    scanDataPath,
    usdzPath,
    floorAreaSqFt,
    wallAreaSqFt,
    perimeterFt,
    planJson,
    notes,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Room &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.jobId == this.jobId &&
          other.name == this.name &&
          other.lengthFt == this.lengthFt &&
          other.widthFt == this.widthFt &&
          other.heightFt == this.heightFt &&
          other.doorCount == this.doorCount &&
          other.windowCount == this.windowCount &&
          other.cutHeightFt == this.cutHeightFt &&
          other.scanSource == this.scanSource &&
          other.scanDataPath == this.scanDataPath &&
          other.usdzPath == this.usdzPath &&
          other.floorAreaSqFt == this.floorAreaSqFt &&
          other.wallAreaSqFt == this.wallAreaSqFt &&
          other.perimeterFt == this.perimeterFt &&
          other.planJson == this.planJson &&
          other.notes == this.notes);
}

class RoomsCompanion extends UpdateCompanion<Room> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> jobId;
  final Value<String> name;
  final Value<double?> lengthFt;
  final Value<double?> widthFt;
  final Value<double> heightFt;
  final Value<int> doorCount;
  final Value<int> windowCount;
  final Value<double?> cutHeightFt;
  final Value<String> scanSource;
  final Value<String?> scanDataPath;
  final Value<String?> usdzPath;
  final Value<double?> floorAreaSqFt;
  final Value<double?> wallAreaSqFt;
  final Value<double?> perimeterFt;
  final Value<String?> planJson;
  final Value<String?> notes;
  final Value<int> rowid;
  const RoomsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.jobId = const Value.absent(),
    this.name = const Value.absent(),
    this.lengthFt = const Value.absent(),
    this.widthFt = const Value.absent(),
    this.heightFt = const Value.absent(),
    this.doorCount = const Value.absent(),
    this.windowCount = const Value.absent(),
    this.cutHeightFt = const Value.absent(),
    this.scanSource = const Value.absent(),
    this.scanDataPath = const Value.absent(),
    this.usdzPath = const Value.absent(),
    this.floorAreaSqFt = const Value.absent(),
    this.wallAreaSqFt = const Value.absent(),
    this.perimeterFt = const Value.absent(),
    this.planJson = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoomsCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String jobId,
    required String name,
    this.lengthFt = const Value.absent(),
    this.widthFt = const Value.absent(),
    this.heightFt = const Value.absent(),
    this.doorCount = const Value.absent(),
    this.windowCount = const Value.absent(),
    this.cutHeightFt = const Value.absent(),
    this.scanSource = const Value.absent(),
    this.scanDataPath = const Value.absent(),
    this.usdzPath = const Value.absent(),
    this.floorAreaSqFt = const Value.absent(),
    this.wallAreaSqFt = const Value.absent(),
    this.perimeterFt = const Value.absent(),
    this.planJson = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       jobId = Value(jobId),
       name = Value(name);
  static Insertable<Room> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? jobId,
    Expression<String>? name,
    Expression<double>? lengthFt,
    Expression<double>? widthFt,
    Expression<double>? heightFt,
    Expression<int>? doorCount,
    Expression<int>? windowCount,
    Expression<double>? cutHeightFt,
    Expression<String>? scanSource,
    Expression<String>? scanDataPath,
    Expression<String>? usdzPath,
    Expression<double>? floorAreaSqFt,
    Expression<double>? wallAreaSqFt,
    Expression<double>? perimeterFt,
    Expression<String>? planJson,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (jobId != null) 'job_id': jobId,
      if (name != null) 'name': name,
      if (lengthFt != null) 'length_ft': lengthFt,
      if (widthFt != null) 'width_ft': widthFt,
      if (heightFt != null) 'height_ft': heightFt,
      if (doorCount != null) 'door_count': doorCount,
      if (windowCount != null) 'window_count': windowCount,
      if (cutHeightFt != null) 'cut_height_ft': cutHeightFt,
      if (scanSource != null) 'scan_source': scanSource,
      if (scanDataPath != null) 'scan_data_path': scanDataPath,
      if (usdzPath != null) 'usdz_path': usdzPath,
      if (floorAreaSqFt != null) 'floor_area_sq_ft': floorAreaSqFt,
      if (wallAreaSqFt != null) 'wall_area_sq_ft': wallAreaSqFt,
      if (perimeterFt != null) 'perimeter_ft': perimeterFt,
      if (planJson != null) 'plan_json': planJson,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoomsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? jobId,
    Value<String>? name,
    Value<double?>? lengthFt,
    Value<double?>? widthFt,
    Value<double>? heightFt,
    Value<int>? doorCount,
    Value<int>? windowCount,
    Value<double?>? cutHeightFt,
    Value<String>? scanSource,
    Value<String?>? scanDataPath,
    Value<String?>? usdzPath,
    Value<double?>? floorAreaSqFt,
    Value<double?>? wallAreaSqFt,
    Value<double?>? perimeterFt,
    Value<String?>? planJson,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return RoomsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      jobId: jobId ?? this.jobId,
      name: name ?? this.name,
      lengthFt: lengthFt ?? this.lengthFt,
      widthFt: widthFt ?? this.widthFt,
      heightFt: heightFt ?? this.heightFt,
      doorCount: doorCount ?? this.doorCount,
      windowCount: windowCount ?? this.windowCount,
      cutHeightFt: cutHeightFt ?? this.cutHeightFt,
      scanSource: scanSource ?? this.scanSource,
      scanDataPath: scanDataPath ?? this.scanDataPath,
      usdzPath: usdzPath ?? this.usdzPath,
      floorAreaSqFt: floorAreaSqFt ?? this.floorAreaSqFt,
      wallAreaSqFt: wallAreaSqFt ?? this.wallAreaSqFt,
      perimeterFt: perimeterFt ?? this.perimeterFt,
      planJson: planJson ?? this.planJson,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (lengthFt.present) {
      map['length_ft'] = Variable<double>(lengthFt.value);
    }
    if (widthFt.present) {
      map['width_ft'] = Variable<double>(widthFt.value);
    }
    if (heightFt.present) {
      map['height_ft'] = Variable<double>(heightFt.value);
    }
    if (doorCount.present) {
      map['door_count'] = Variable<int>(doorCount.value);
    }
    if (windowCount.present) {
      map['window_count'] = Variable<int>(windowCount.value);
    }
    if (cutHeightFt.present) {
      map['cut_height_ft'] = Variable<double>(cutHeightFt.value);
    }
    if (scanSource.present) {
      map['scan_source'] = Variable<String>(scanSource.value);
    }
    if (scanDataPath.present) {
      map['scan_data_path'] = Variable<String>(scanDataPath.value);
    }
    if (usdzPath.present) {
      map['usdz_path'] = Variable<String>(usdzPath.value);
    }
    if (floorAreaSqFt.present) {
      map['floor_area_sq_ft'] = Variable<double>(floorAreaSqFt.value);
    }
    if (wallAreaSqFt.present) {
      map['wall_area_sq_ft'] = Variable<double>(wallAreaSqFt.value);
    }
    if (perimeterFt.present) {
      map['perimeter_ft'] = Variable<double>(perimeterFt.value);
    }
    if (planJson.present) {
      map['plan_json'] = Variable<String>(planJson.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('name: $name, ')
          ..write('lengthFt: $lengthFt, ')
          ..write('widthFt: $widthFt, ')
          ..write('heightFt: $heightFt, ')
          ..write('doorCount: $doorCount, ')
          ..write('windowCount: $windowCount, ')
          ..write('cutHeightFt: $cutHeightFt, ')
          ..write('scanSource: $scanSource, ')
          ..write('scanDataPath: $scanDataPath, ')
          ..write('usdzPath: $usdzPath, ')
          ..write('floorAreaSqFt: $floorAreaSqFt, ')
          ..write('wallAreaSqFt: $wallAreaSqFt, ')
          ..write('perimeterFt: $perimeterFt, ')
          ..write('planJson: $planJson, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PhotosTable extends Photos with TableInfo<$PhotosTable, Photo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
    'job_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES jobs (id)',
    ),
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
    'room_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id)',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remotePathMeta = const VerificationMeta(
    'remotePath',
  );
  @override
  late final GeneratedColumn<String> remotePath = GeneratedColumn<String>(
    'remote_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uploadStatusMeta = const VerificationMeta(
    'uploadStatus',
  );
  @override
  late final GeneratedColumn<String> uploadStatus = GeneratedColumn<String>(
    'upload_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _takenByMeta = const VerificationMeta(
    'takenBy',
  );
  @override
  late final GeneratedColumn<String> takenBy = GeneratedColumn<String>(
    'taken_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roomNameMeta = const VerificationMeta(
    'roomName',
  );
  @override
  late final GeneratedColumn<String> roomName = GeneratedColumn<String>(
    'room_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    roomId,
    category,
    caption,
    localPath,
    remotePath,
    takenAt,
    latitude,
    longitude,
    uploadStatus,
    takenBy,
    roomName,
    itemId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Photo> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('job_id')) {
      context.handle(
        _jobIdMeta,
        jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta),
      );
    } else if (isInserting) {
      context.missing(_jobIdMeta);
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('remote_path')) {
      context.handle(
        _remotePathMeta,
        remotePath.isAcceptableOrUnknown(data['remote_path']!, _remotePathMeta),
      );
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('upload_status')) {
      context.handle(
        _uploadStatusMeta,
        uploadStatus.isAcceptableOrUnknown(
          data['upload_status']!,
          _uploadStatusMeta,
        ),
      );
    }
    if (data.containsKey('taken_by')) {
      context.handle(
        _takenByMeta,
        takenBy.isAcceptableOrUnknown(data['taken_by']!, _takenByMeta),
      );
    }
    if (data.containsKey('room_name')) {
      context.handle(
        _roomNameMeta,
        roomName.isAcceptableOrUnknown(data['room_name']!, _roomNameMeta),
      );
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Photo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Photo(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      jobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_id'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_id'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      ),
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      )!,
      remotePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_path'],
      ),
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      uploadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}upload_status'],
      )!,
      takenBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}taken_by'],
      ),
      roomName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_name'],
      ),
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      ),
    );
  }

  @override
  $PhotosTable createAlias(String alias) {
    return $PhotosTable(attachedDatabase, alias);
  }
}

class Photo extends DataClass implements Insertable<Photo> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String jobId;
  final String? roomId;
  final String category;
  final String? caption;
  final String localPath;
  final String? remotePath;
  final DateTime takenAt;
  final double? latitude;
  final double? longitude;
  final String uploadStatus;
  final String? takenBy;
  final String? roomName;
  final String? itemId;
  const Photo({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.jobId,
    this.roomId,
    required this.category,
    this.caption,
    required this.localPath,
    this.remotePath,
    required this.takenAt,
    this.latitude,
    this.longitude,
    required this.uploadStatus,
    this.takenBy,
    this.roomName,
    this.itemId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['job_id'] = Variable<String>(jobId);
    if (!nullToAbsent || roomId != null) {
      map['room_id'] = Variable<String>(roomId);
    }
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || caption != null) {
      map['caption'] = Variable<String>(caption);
    }
    map['local_path'] = Variable<String>(localPath);
    if (!nullToAbsent || remotePath != null) {
      map['remote_path'] = Variable<String>(remotePath);
    }
    map['taken_at'] = Variable<DateTime>(takenAt);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    map['upload_status'] = Variable<String>(uploadStatus);
    if (!nullToAbsent || takenBy != null) {
      map['taken_by'] = Variable<String>(takenBy);
    }
    if (!nullToAbsent || roomName != null) {
      map['room_name'] = Variable<String>(roomName);
    }
    if (!nullToAbsent || itemId != null) {
      map['item_id'] = Variable<String>(itemId);
    }
    return map;
  }

  PhotosCompanion toCompanion(bool nullToAbsent) {
    return PhotosCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      jobId: Value(jobId),
      roomId: roomId == null && nullToAbsent
          ? const Value.absent()
          : Value(roomId),
      category: Value(category),
      caption: caption == null && nullToAbsent
          ? const Value.absent()
          : Value(caption),
      localPath: Value(localPath),
      remotePath: remotePath == null && nullToAbsent
          ? const Value.absent()
          : Value(remotePath),
      takenAt: Value(takenAt),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      uploadStatus: Value(uploadStatus),
      takenBy: takenBy == null && nullToAbsent
          ? const Value.absent()
          : Value(takenBy),
      roomName: roomName == null && nullToAbsent
          ? const Value.absent()
          : Value(roomName),
      itemId: itemId == null && nullToAbsent
          ? const Value.absent()
          : Value(itemId),
    );
  }

  factory Photo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Photo(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      jobId: serializer.fromJson<String>(json['jobId']),
      roomId: serializer.fromJson<String?>(json['roomId']),
      category: serializer.fromJson<String>(json['category']),
      caption: serializer.fromJson<String?>(json['caption']),
      localPath: serializer.fromJson<String>(json['localPath']),
      remotePath: serializer.fromJson<String?>(json['remotePath']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      uploadStatus: serializer.fromJson<String>(json['uploadStatus']),
      takenBy: serializer.fromJson<String?>(json['takenBy']),
      roomName: serializer.fromJson<String?>(json['roomName']),
      itemId: serializer.fromJson<String?>(json['itemId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'jobId': serializer.toJson<String>(jobId),
      'roomId': serializer.toJson<String?>(roomId),
      'category': serializer.toJson<String>(category),
      'caption': serializer.toJson<String?>(caption),
      'localPath': serializer.toJson<String>(localPath),
      'remotePath': serializer.toJson<String?>(remotePath),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'uploadStatus': serializer.toJson<String>(uploadStatus),
      'takenBy': serializer.toJson<String?>(takenBy),
      'roomName': serializer.toJson<String?>(roomName),
      'itemId': serializer.toJson<String?>(itemId),
    };
  }

  Photo copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? jobId,
    Value<String?> roomId = const Value.absent(),
    String? category,
    Value<String?> caption = const Value.absent(),
    String? localPath,
    Value<String?> remotePath = const Value.absent(),
    DateTime? takenAt,
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    String? uploadStatus,
    Value<String?> takenBy = const Value.absent(),
    Value<String?> roomName = const Value.absent(),
    Value<String?> itemId = const Value.absent(),
  }) => Photo(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    jobId: jobId ?? this.jobId,
    roomId: roomId.present ? roomId.value : this.roomId,
    category: category ?? this.category,
    caption: caption.present ? caption.value : this.caption,
    localPath: localPath ?? this.localPath,
    remotePath: remotePath.present ? remotePath.value : this.remotePath,
    takenAt: takenAt ?? this.takenAt,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    uploadStatus: uploadStatus ?? this.uploadStatus,
    takenBy: takenBy.present ? takenBy.value : this.takenBy,
    roomName: roomName.present ? roomName.value : this.roomName,
    itemId: itemId.present ? itemId.value : this.itemId,
  );
  Photo copyWithCompanion(PhotosCompanion data) {
    return Photo(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      category: data.category.present ? data.category.value : this.category,
      caption: data.caption.present ? data.caption.value : this.caption,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      remotePath: data.remotePath.present
          ? data.remotePath.value
          : this.remotePath,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      uploadStatus: data.uploadStatus.present
          ? data.uploadStatus.value
          : this.uploadStatus,
      takenBy: data.takenBy.present ? data.takenBy.value : this.takenBy,
      roomName: data.roomName.present ? data.roomName.value : this.roomName,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Photo(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('roomId: $roomId, ')
          ..write('category: $category, ')
          ..write('caption: $caption, ')
          ..write('localPath: $localPath, ')
          ..write('remotePath: $remotePath, ')
          ..write('takenAt: $takenAt, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('uploadStatus: $uploadStatus, ')
          ..write('takenBy: $takenBy, ')
          ..write('roomName: $roomName, ')
          ..write('itemId: $itemId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    roomId,
    category,
    caption,
    localPath,
    remotePath,
    takenAt,
    latitude,
    longitude,
    uploadStatus,
    takenBy,
    roomName,
    itemId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Photo &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.jobId == this.jobId &&
          other.roomId == this.roomId &&
          other.category == this.category &&
          other.caption == this.caption &&
          other.localPath == this.localPath &&
          other.remotePath == this.remotePath &&
          other.takenAt == this.takenAt &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.uploadStatus == this.uploadStatus &&
          other.takenBy == this.takenBy &&
          other.roomName == this.roomName &&
          other.itemId == this.itemId);
}

class PhotosCompanion extends UpdateCompanion<Photo> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> jobId;
  final Value<String?> roomId;
  final Value<String> category;
  final Value<String?> caption;
  final Value<String> localPath;
  final Value<String?> remotePath;
  final Value<DateTime> takenAt;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String> uploadStatus;
  final Value<String?> takenBy;
  final Value<String?> roomName;
  final Value<String?> itemId;
  final Value<int> rowid;
  const PhotosCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.jobId = const Value.absent(),
    this.roomId = const Value.absent(),
    this.category = const Value.absent(),
    this.caption = const Value.absent(),
    this.localPath = const Value.absent(),
    this.remotePath = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.uploadStatus = const Value.absent(),
    this.takenBy = const Value.absent(),
    this.roomName = const Value.absent(),
    this.itemId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PhotosCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String jobId,
    this.roomId = const Value.absent(),
    required String category,
    this.caption = const Value.absent(),
    required String localPath,
    this.remotePath = const Value.absent(),
    required DateTime takenAt,
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.uploadStatus = const Value.absent(),
    this.takenBy = const Value.absent(),
    this.roomName = const Value.absent(),
    this.itemId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       jobId = Value(jobId),
       category = Value(category),
       localPath = Value(localPath),
       takenAt = Value(takenAt);
  static Insertable<Photo> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? jobId,
    Expression<String>? roomId,
    Expression<String>? category,
    Expression<String>? caption,
    Expression<String>? localPath,
    Expression<String>? remotePath,
    Expression<DateTime>? takenAt,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? uploadStatus,
    Expression<String>? takenBy,
    Expression<String>? roomName,
    Expression<String>? itemId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (jobId != null) 'job_id': jobId,
      if (roomId != null) 'room_id': roomId,
      if (category != null) 'category': category,
      if (caption != null) 'caption': caption,
      if (localPath != null) 'local_path': localPath,
      if (remotePath != null) 'remote_path': remotePath,
      if (takenAt != null) 'taken_at': takenAt,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (uploadStatus != null) 'upload_status': uploadStatus,
      if (takenBy != null) 'taken_by': takenBy,
      if (roomName != null) 'room_name': roomName,
      if (itemId != null) 'item_id': itemId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PhotosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? jobId,
    Value<String?>? roomId,
    Value<String>? category,
    Value<String?>? caption,
    Value<String>? localPath,
    Value<String?>? remotePath,
    Value<DateTime>? takenAt,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String>? uploadStatus,
    Value<String?>? takenBy,
    Value<String?>? roomName,
    Value<String?>? itemId,
    Value<int>? rowid,
  }) {
    return PhotosCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      jobId: jobId ?? this.jobId,
      roomId: roomId ?? this.roomId,
      category: category ?? this.category,
      caption: caption ?? this.caption,
      localPath: localPath ?? this.localPath,
      remotePath: remotePath ?? this.remotePath,
      takenAt: takenAt ?? this.takenAt,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      uploadStatus: uploadStatus ?? this.uploadStatus,
      takenBy: takenBy ?? this.takenBy,
      roomName: roomName ?? this.roomName,
      itemId: itemId ?? this.itemId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (remotePath.present) {
      map['remote_path'] = Variable<String>(remotePath.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (uploadStatus.present) {
      map['upload_status'] = Variable<String>(uploadStatus.value);
    }
    if (takenBy.present) {
      map['taken_by'] = Variable<String>(takenBy.value);
    }
    if (roomName.present) {
      map['room_name'] = Variable<String>(roomName.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotosCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('roomId: $roomId, ')
          ..write('category: $category, ')
          ..write('caption: $caption, ')
          ..write('localPath: $localPath, ')
          ..write('remotePath: $remotePath, ')
          ..write('takenAt: $takenAt, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('uploadStatus: $uploadStatus, ')
          ..write('takenBy: $takenBy, ')
          ..write('roomName: $roomName, ')
          ..write('itemId: $itemId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChecklistItemsTable extends ChecklistItems
    with TableInfo<$ChecklistItemsTable, ChecklistItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChecklistItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
    'job_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES jobs (id)',
    ),
  );
  static const VerificationMeta _templateKeyMeta = const VerificationMeta(
    'templateKey',
  );
  @override
  late final GeneratedColumn<String> templateKey = GeneratedColumn<String>(
    'template_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sectionMeta = const VerificationMeta(
    'section',
  );
  @override
  late final GeneratedColumn<String> section = GeneratedColumn<String>(
    'section',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _proofMeta = const VerificationMeta('proof');
  @override
  late final GeneratedColumn<String> proof = GeneratedColumn<String>(
    'proof',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isCriticalMeta = const VerificationMeta(
    'isCritical',
  );
  @override
  late final GeneratedColumn<bool> isCritical = GeneratedColumn<bool>(
    'is_critical',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_critical" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _requiresPhotoMeta = const VerificationMeta(
    'requiresPhoto',
  );
  @override
  late final GeneratedColumn<bool> requiresPhoto = GeneratedColumn<bool>(
    'requires_photo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("requires_photo" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedByMeta = const VerificationMeta(
    'completedBy',
  );
  @override
  late final GeneratedColumn<String> completedBy = GeneratedColumn<String>(
    'completed_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proofPhotoIdMeta = const VerificationMeta(
    'proofPhotoId',
  );
  @override
  late final GeneratedColumn<String> proofPhotoId = GeneratedColumn<String>(
    'proof_photo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES photos (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    templateKey,
    title,
    section,
    proof,
    note,
    sortOrder,
    isCritical,
    requiresPhoto,
    completedAt,
    completedBy,
    proofPhotoId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'checklist_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChecklistItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('job_id')) {
      context.handle(
        _jobIdMeta,
        jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta),
      );
    } else if (isInserting) {
      context.missing(_jobIdMeta);
    }
    if (data.containsKey('template_key')) {
      context.handle(
        _templateKeyMeta,
        templateKey.isAcceptableOrUnknown(
          data['template_key']!,
          _templateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateKeyMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('section')) {
      context.handle(
        _sectionMeta,
        section.isAcceptableOrUnknown(data['section']!, _sectionMeta),
      );
    }
    if (data.containsKey('proof')) {
      context.handle(
        _proofMeta,
        proof.isAcceptableOrUnknown(data['proof']!, _proofMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('is_critical')) {
      context.handle(
        _isCriticalMeta,
        isCritical.isAcceptableOrUnknown(data['is_critical']!, _isCriticalMeta),
      );
    }
    if (data.containsKey('requires_photo')) {
      context.handle(
        _requiresPhotoMeta,
        requiresPhoto.isAcceptableOrUnknown(
          data['requires_photo']!,
          _requiresPhotoMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('completed_by')) {
      context.handle(
        _completedByMeta,
        completedBy.isAcceptableOrUnknown(
          data['completed_by']!,
          _completedByMeta,
        ),
      );
    }
    if (data.containsKey('proof_photo_id')) {
      context.handle(
        _proofPhotoIdMeta,
        proofPhotoId.isAcceptableOrUnknown(
          data['proof_photo_id']!,
          _proofPhotoIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChecklistItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChecklistItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      jobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_id'],
      )!,
      templateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_key'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      section: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}section'],
      )!,
      proof: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proof'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      isCritical: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_critical'],
      )!,
      requiresPhoto: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}requires_photo'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      completedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completed_by'],
      ),
      proofPhotoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proof_photo_id'],
      ),
    );
  }

  @override
  $ChecklistItemsTable createAlias(String alias) {
    return $ChecklistItemsTable(attachedDatabase, alias);
  }
}

class ChecklistItem extends DataClass implements Insertable<ChecklistItem> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String jobId;
  final String templateKey;
  final String title;
  final String section;
  final String proof;
  final String? note;
  final int sortOrder;
  final bool isCritical;
  final bool requiresPhoto;
  final DateTime? completedAt;
  final String? completedBy;
  final String? proofPhotoId;
  const ChecklistItem({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.jobId,
    required this.templateKey,
    required this.title,
    required this.section,
    required this.proof,
    this.note,
    required this.sortOrder,
    required this.isCritical,
    required this.requiresPhoto,
    this.completedAt,
    this.completedBy,
    this.proofPhotoId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['job_id'] = Variable<String>(jobId);
    map['template_key'] = Variable<String>(templateKey);
    map['title'] = Variable<String>(title);
    map['section'] = Variable<String>(section);
    map['proof'] = Variable<String>(proof);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_critical'] = Variable<bool>(isCritical);
    map['requires_photo'] = Variable<bool>(requiresPhoto);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    if (!nullToAbsent || completedBy != null) {
      map['completed_by'] = Variable<String>(completedBy);
    }
    if (!nullToAbsent || proofPhotoId != null) {
      map['proof_photo_id'] = Variable<String>(proofPhotoId);
    }
    return map;
  }

  ChecklistItemsCompanion toCompanion(bool nullToAbsent) {
    return ChecklistItemsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      jobId: Value(jobId),
      templateKey: Value(templateKey),
      title: Value(title),
      section: Value(section),
      proof: Value(proof),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      sortOrder: Value(sortOrder),
      isCritical: Value(isCritical),
      requiresPhoto: Value(requiresPhoto),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      completedBy: completedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(completedBy),
      proofPhotoId: proofPhotoId == null && nullToAbsent
          ? const Value.absent()
          : Value(proofPhotoId),
    );
  }

  factory ChecklistItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChecklistItem(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      jobId: serializer.fromJson<String>(json['jobId']),
      templateKey: serializer.fromJson<String>(json['templateKey']),
      title: serializer.fromJson<String>(json['title']),
      section: serializer.fromJson<String>(json['section']),
      proof: serializer.fromJson<String>(json['proof']),
      note: serializer.fromJson<String?>(json['note']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isCritical: serializer.fromJson<bool>(json['isCritical']),
      requiresPhoto: serializer.fromJson<bool>(json['requiresPhoto']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      completedBy: serializer.fromJson<String?>(json['completedBy']),
      proofPhotoId: serializer.fromJson<String?>(json['proofPhotoId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'jobId': serializer.toJson<String>(jobId),
      'templateKey': serializer.toJson<String>(templateKey),
      'title': serializer.toJson<String>(title),
      'section': serializer.toJson<String>(section),
      'proof': serializer.toJson<String>(proof),
      'note': serializer.toJson<String?>(note),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isCritical': serializer.toJson<bool>(isCritical),
      'requiresPhoto': serializer.toJson<bool>(requiresPhoto),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'completedBy': serializer.toJson<String?>(completedBy),
      'proofPhotoId': serializer.toJson<String?>(proofPhotoId),
    };
  }

  ChecklistItem copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? jobId,
    String? templateKey,
    String? title,
    String? section,
    String? proof,
    Value<String?> note = const Value.absent(),
    int? sortOrder,
    bool? isCritical,
    bool? requiresPhoto,
    Value<DateTime?> completedAt = const Value.absent(),
    Value<String?> completedBy = const Value.absent(),
    Value<String?> proofPhotoId = const Value.absent(),
  }) => ChecklistItem(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    jobId: jobId ?? this.jobId,
    templateKey: templateKey ?? this.templateKey,
    title: title ?? this.title,
    section: section ?? this.section,
    proof: proof ?? this.proof,
    note: note.present ? note.value : this.note,
    sortOrder: sortOrder ?? this.sortOrder,
    isCritical: isCritical ?? this.isCritical,
    requiresPhoto: requiresPhoto ?? this.requiresPhoto,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    completedBy: completedBy.present ? completedBy.value : this.completedBy,
    proofPhotoId: proofPhotoId.present ? proofPhotoId.value : this.proofPhotoId,
  );
  ChecklistItem copyWithCompanion(ChecklistItemsCompanion data) {
    return ChecklistItem(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      templateKey: data.templateKey.present
          ? data.templateKey.value
          : this.templateKey,
      title: data.title.present ? data.title.value : this.title,
      section: data.section.present ? data.section.value : this.section,
      proof: data.proof.present ? data.proof.value : this.proof,
      note: data.note.present ? data.note.value : this.note,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isCritical: data.isCritical.present
          ? data.isCritical.value
          : this.isCritical,
      requiresPhoto: data.requiresPhoto.present
          ? data.requiresPhoto.value
          : this.requiresPhoto,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      completedBy: data.completedBy.present
          ? data.completedBy.value
          : this.completedBy,
      proofPhotoId: data.proofPhotoId.present
          ? data.proofPhotoId.value
          : this.proofPhotoId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChecklistItem(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('templateKey: $templateKey, ')
          ..write('title: $title, ')
          ..write('section: $section, ')
          ..write('proof: $proof, ')
          ..write('note: $note, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isCritical: $isCritical, ')
          ..write('requiresPhoto: $requiresPhoto, ')
          ..write('completedAt: $completedAt, ')
          ..write('completedBy: $completedBy, ')
          ..write('proofPhotoId: $proofPhotoId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    templateKey,
    title,
    section,
    proof,
    note,
    sortOrder,
    isCritical,
    requiresPhoto,
    completedAt,
    completedBy,
    proofPhotoId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChecklistItem &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.jobId == this.jobId &&
          other.templateKey == this.templateKey &&
          other.title == this.title &&
          other.section == this.section &&
          other.proof == this.proof &&
          other.note == this.note &&
          other.sortOrder == this.sortOrder &&
          other.isCritical == this.isCritical &&
          other.requiresPhoto == this.requiresPhoto &&
          other.completedAt == this.completedAt &&
          other.completedBy == this.completedBy &&
          other.proofPhotoId == this.proofPhotoId);
}

class ChecklistItemsCompanion extends UpdateCompanion<ChecklistItem> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> jobId;
  final Value<String> templateKey;
  final Value<String> title;
  final Value<String> section;
  final Value<String> proof;
  final Value<String?> note;
  final Value<int> sortOrder;
  final Value<bool> isCritical;
  final Value<bool> requiresPhoto;
  final Value<DateTime?> completedAt;
  final Value<String?> completedBy;
  final Value<String?> proofPhotoId;
  final Value<int> rowid;
  const ChecklistItemsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.jobId = const Value.absent(),
    this.templateKey = const Value.absent(),
    this.title = const Value.absent(),
    this.section = const Value.absent(),
    this.proof = const Value.absent(),
    this.note = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isCritical = const Value.absent(),
    this.requiresPhoto = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.completedBy = const Value.absent(),
    this.proofPhotoId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChecklistItemsCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String jobId,
    required String templateKey,
    required String title,
    this.section = const Value.absent(),
    this.proof = const Value.absent(),
    this.note = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isCritical = const Value.absent(),
    this.requiresPhoto = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.completedBy = const Value.absent(),
    this.proofPhotoId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       jobId = Value(jobId),
       templateKey = Value(templateKey),
       title = Value(title);
  static Insertable<ChecklistItem> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? jobId,
    Expression<String>? templateKey,
    Expression<String>? title,
    Expression<String>? section,
    Expression<String>? proof,
    Expression<String>? note,
    Expression<int>? sortOrder,
    Expression<bool>? isCritical,
    Expression<bool>? requiresPhoto,
    Expression<DateTime>? completedAt,
    Expression<String>? completedBy,
    Expression<String>? proofPhotoId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (jobId != null) 'job_id': jobId,
      if (templateKey != null) 'template_key': templateKey,
      if (title != null) 'title': title,
      if (section != null) 'section': section,
      if (proof != null) 'proof': proof,
      if (note != null) 'note': note,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isCritical != null) 'is_critical': isCritical,
      if (requiresPhoto != null) 'requires_photo': requiresPhoto,
      if (completedAt != null) 'completed_at': completedAt,
      if (completedBy != null) 'completed_by': completedBy,
      if (proofPhotoId != null) 'proof_photo_id': proofPhotoId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChecklistItemsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? jobId,
    Value<String>? templateKey,
    Value<String>? title,
    Value<String>? section,
    Value<String>? proof,
    Value<String?>? note,
    Value<int>? sortOrder,
    Value<bool>? isCritical,
    Value<bool>? requiresPhoto,
    Value<DateTime?>? completedAt,
    Value<String?>? completedBy,
    Value<String?>? proofPhotoId,
    Value<int>? rowid,
  }) {
    return ChecklistItemsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      jobId: jobId ?? this.jobId,
      templateKey: templateKey ?? this.templateKey,
      title: title ?? this.title,
      section: section ?? this.section,
      proof: proof ?? this.proof,
      note: note ?? this.note,
      sortOrder: sortOrder ?? this.sortOrder,
      isCritical: isCritical ?? this.isCritical,
      requiresPhoto: requiresPhoto ?? this.requiresPhoto,
      completedAt: completedAt ?? this.completedAt,
      completedBy: completedBy ?? this.completedBy,
      proofPhotoId: proofPhotoId ?? this.proofPhotoId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (templateKey.present) {
      map['template_key'] = Variable<String>(templateKey.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (section.present) {
      map['section'] = Variable<String>(section.value);
    }
    if (proof.present) {
      map['proof'] = Variable<String>(proof.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isCritical.present) {
      map['is_critical'] = Variable<bool>(isCritical.value);
    }
    if (requiresPhoto.present) {
      map['requires_photo'] = Variable<bool>(requiresPhoto.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (completedBy.present) {
      map['completed_by'] = Variable<String>(completedBy.value);
    }
    if (proofPhotoId.present) {
      map['proof_photo_id'] = Variable<String>(proofPhotoId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChecklistItemsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('templateKey: $templateKey, ')
          ..write('title: $title, ')
          ..write('section: $section, ')
          ..write('proof: $proof, ')
          ..write('note: $note, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isCritical: $isCritical, ')
          ..write('requiresPhoto: $requiresPhoto, ')
          ..write('completedAt: $completedAt, ')
          ..write('completedBy: $completedBy, ')
          ..write('proofPhotoId: $proofPhotoId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entityTableMeta = const VerificationMeta(
    'entityTable',
  );
  @override
  late final GeneratedColumn<String> entityTable = GeneratedColumn<String>(
    'entity_table',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _queuedAtMeta = const VerificationMeta(
    'queuedAt',
  );
  @override
  late final GeneratedColumn<DateTime> queuedAt = GeneratedColumn<DateTime>(
    'queued_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityTable,
    entityId,
    operation,
    payload,
    queuedAt,
    attempts,
    lastError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_table')) {
      context.handle(
        _entityTableMeta,
        entityTable.isAcceptableOrUnknown(
          data['entity_table']!,
          _entityTableMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_entityTableMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('queued_at')) {
      context.handle(
        _queuedAtMeta,
        queuedAt.isAcceptableOrUnknown(data['queued_at']!, _queuedAtMeta),
      );
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entityTable: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_table'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      queuedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}queued_at'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueData extends DataClass implements Insertable<SyncQueueData> {
  final int id;
  final String entityTable;
  final String entityId;
  final String operation;
  final String payload;
  final DateTime queuedAt;
  final int attempts;
  final String? lastError;
  const SyncQueueData({
    required this.id,
    required this.entityTable,
    required this.entityId,
    required this.operation,
    required this.payload,
    required this.queuedAt,
    required this.attempts,
    this.lastError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entity_table'] = Variable<String>(entityTable);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload'] = Variable<String>(payload);
    map['queued_at'] = Variable<DateTime>(queuedAt);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      id: Value(id),
      entityTable: Value(entityTable),
      entityId: Value(entityId),
      operation: Value(operation),
      payload: Value(payload),
      queuedAt: Value(queuedAt),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory SyncQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueData(
      id: serializer.fromJson<int>(json['id']),
      entityTable: serializer.fromJson<String>(json['entityTable']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payload: serializer.fromJson<String>(json['payload']),
      queuedAt: serializer.fromJson<DateTime>(json['queuedAt']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityTable': serializer.toJson<String>(entityTable),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payload': serializer.toJson<String>(payload),
      'queuedAt': serializer.toJson<DateTime>(queuedAt),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  SyncQueueData copyWith({
    int? id,
    String? entityTable,
    String? entityId,
    String? operation,
    String? payload,
    DateTime? queuedAt,
    int? attempts,
    Value<String?> lastError = const Value.absent(),
  }) => SyncQueueData(
    id: id ?? this.id,
    entityTable: entityTable ?? this.entityTable,
    entityId: entityId ?? this.entityId,
    operation: operation ?? this.operation,
    payload: payload ?? this.payload,
    queuedAt: queuedAt ?? this.queuedAt,
    attempts: attempts ?? this.attempts,
    lastError: lastError.present ? lastError.value : this.lastError,
  );
  SyncQueueData copyWithCompanion(SyncQueueCompanion data) {
    return SyncQueueData(
      id: data.id.present ? data.id.value : this.id,
      entityTable: data.entityTable.present
          ? data.entityTable.value
          : this.entityTable,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payload: data.payload.present ? data.payload.value : this.payload,
      queuedAt: data.queuedAt.present ? data.queuedAt.value : this.queuedAt,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueData(')
          ..write('id: $id, ')
          ..write('entityTable: $entityTable, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityTable,
    entityId,
    operation,
    payload,
    queuedAt,
    attempts,
    lastError,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueData &&
          other.id == this.id &&
          other.entityTable == this.entityTable &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payload == this.payload &&
          other.queuedAt == this.queuedAt &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueData> {
  final Value<int> id;
  final Value<String> entityTable;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payload;
  final Value<DateTime> queuedAt;
  final Value<int> attempts;
  final Value<String?> lastError;
  const SyncQueueCompanion({
    this.id = const Value.absent(),
    this.entityTable = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payload = const Value.absent(),
    this.queuedAt = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    this.id = const Value.absent(),
    required String entityTable,
    required String entityId,
    required String operation,
    required String payload,
    this.queuedAt = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
  }) : entityTable = Value(entityTable),
       entityId = Value(entityId),
       operation = Value(operation),
       payload = Value(payload);
  static Insertable<SyncQueueData> custom({
    Expression<int>? id,
    Expression<String>? entityTable,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payload,
    Expression<DateTime>? queuedAt,
    Expression<int>? attempts,
    Expression<String>? lastError,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityTable != null) 'entity_table': entityTable,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payload != null) 'payload': payload,
      if (queuedAt != null) 'queued_at': queuedAt,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
    });
  }

  SyncQueueCompanion copyWith({
    Value<int>? id,
    Value<String>? entityTable,
    Value<String>? entityId,
    Value<String>? operation,
    Value<String>? payload,
    Value<DateTime>? queuedAt,
    Value<int>? attempts,
    Value<String?>? lastError,
  }) {
    return SyncQueueCompanion(
      id: id ?? this.id,
      entityTable: entityTable ?? this.entityTable,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payload: payload ?? this.payload,
      queuedAt: queuedAt ?? this.queuedAt,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityTable.present) {
      map['entity_table'] = Variable<String>(entityTable.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (queuedAt.present) {
      map['queued_at'] = Variable<DateTime>(queuedAt.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('entityTable: $entityTable, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }
}

class $JobAssignmentsTable extends JobAssignments
    with TableInfo<$JobAssignmentsTable, JobAssignment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JobAssignmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
    'job_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES jobs (id)',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    userId,
    displayName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'job_assignments';
  @override
  VerificationContext validateIntegrity(
    Insertable<JobAssignment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('job_id')) {
      context.handle(
        _jobIdMeta,
        jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta),
      );
    } else if (isInserting) {
      context.missing(_jobIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JobAssignment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JobAssignment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      jobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
    );
  }

  @override
  $JobAssignmentsTable createAlias(String alias) {
    return $JobAssignmentsTable(attachedDatabase, alias);
  }
}

class JobAssignment extends DataClass implements Insertable<JobAssignment> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String jobId;
  final String userId;
  final String displayName;
  const JobAssignment({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.jobId,
    required this.userId,
    required this.displayName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['job_id'] = Variable<String>(jobId);
    map['user_id'] = Variable<String>(userId);
    map['display_name'] = Variable<String>(displayName);
    return map;
  }

  JobAssignmentsCompanion toCompanion(bool nullToAbsent) {
    return JobAssignmentsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      jobId: Value(jobId),
      userId: Value(userId),
      displayName: Value(displayName),
    );
  }

  factory JobAssignment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JobAssignment(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      jobId: serializer.fromJson<String>(json['jobId']),
      userId: serializer.fromJson<String>(json['userId']),
      displayName: serializer.fromJson<String>(json['displayName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'jobId': serializer.toJson<String>(jobId),
      'userId': serializer.toJson<String>(userId),
      'displayName': serializer.toJson<String>(displayName),
    };
  }

  JobAssignment copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? jobId,
    String? userId,
    String? displayName,
  }) => JobAssignment(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    jobId: jobId ?? this.jobId,
    userId: userId ?? this.userId,
    displayName: displayName ?? this.displayName,
  );
  JobAssignment copyWithCompanion(JobAssignmentsCompanion data) {
    return JobAssignment(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      userId: data.userId.present ? data.userId.value : this.userId,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JobAssignment(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('userId: $userId, ')
          ..write('displayName: $displayName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    userId,
    displayName,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JobAssignment &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.jobId == this.jobId &&
          other.userId == this.userId &&
          other.displayName == this.displayName);
}

class JobAssignmentsCompanion extends UpdateCompanion<JobAssignment> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> jobId;
  final Value<String> userId;
  final Value<String> displayName;
  final Value<int> rowid;
  const JobAssignmentsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.jobId = const Value.absent(),
    this.userId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JobAssignmentsCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String jobId,
    required String userId,
    required String displayName,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       jobId = Value(jobId),
       userId = Value(userId),
       displayName = Value(displayName);
  static Insertable<JobAssignment> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? jobId,
    Expression<String>? userId,
    Expression<String>? displayName,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (jobId != null) 'job_id': jobId,
      if (userId != null) 'user_id': userId,
      if (displayName != null) 'display_name': displayName,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JobAssignmentsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? jobId,
    Value<String>? userId,
    Value<String>? displayName,
    Value<int>? rowid,
  }) {
    return JobAssignmentsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      jobId: jobId ?? this.jobId,
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JobAssignmentsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('userId: $userId, ')
          ..write('displayName: $displayName, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AffectedItemsTable extends AffectedItems
    with TableInfo<$AffectedItemsTable, AffectedItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AffectedItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
    'job_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES jobs (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _roomNameMeta = const VerificationMeta(
    'roomName',
  );
  @override
  late final GeneratedColumn<String> roomName = GeneratedColumn<String>(
    'room_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordedByMeta = const VerificationMeta(
    'recordedBy',
  );
  @override
  late final GeneratedColumn<String> recordedBy = GeneratedColumn<String>(
    'recorded_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    name,
    category,
    condition,
    quantity,
    roomName,
    notes,
    recordedBy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'affected_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<AffectedItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('job_id')) {
      context.handle(
        _jobIdMeta,
        jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta),
      );
    } else if (isInserting) {
      context.missing(_jobIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    } else if (isInserting) {
      context.missing(_conditionMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('room_name')) {
      context.handle(
        _roomNameMeta,
        roomName.isAcceptableOrUnknown(data['room_name']!, _roomNameMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('recorded_by')) {
      context.handle(
        _recordedByMeta,
        recordedBy.isAcceptableOrUnknown(data['recorded_by']!, _recordedByMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AffectedItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AffectedItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      jobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      roomName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_name'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      recordedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recorded_by'],
      ),
    );
  }

  @override
  $AffectedItemsTable createAlias(String alias) {
    return $AffectedItemsTable(attachedDatabase, alias);
  }
}

class AffectedItem extends DataClass implements Insertable<AffectedItem> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String jobId;
  final String name;
  final String category;
  final String condition;
  final int quantity;
  final String? roomName;
  final String? notes;
  final String? recordedBy;
  const AffectedItem({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.jobId,
    required this.name,
    required this.category,
    required this.condition,
    required this.quantity,
    this.roomName,
    this.notes,
    this.recordedBy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['job_id'] = Variable<String>(jobId);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['condition'] = Variable<String>(condition);
    map['quantity'] = Variable<int>(quantity);
    if (!nullToAbsent || roomName != null) {
      map['room_name'] = Variable<String>(roomName);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || recordedBy != null) {
      map['recorded_by'] = Variable<String>(recordedBy);
    }
    return map;
  }

  AffectedItemsCompanion toCompanion(bool nullToAbsent) {
    return AffectedItemsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      jobId: Value(jobId),
      name: Value(name),
      category: Value(category),
      condition: Value(condition),
      quantity: Value(quantity),
      roomName: roomName == null && nullToAbsent
          ? const Value.absent()
          : Value(roomName),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      recordedBy: recordedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(recordedBy),
    );
  }

  factory AffectedItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AffectedItem(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      jobId: serializer.fromJson<String>(json['jobId']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      condition: serializer.fromJson<String>(json['condition']),
      quantity: serializer.fromJson<int>(json['quantity']),
      roomName: serializer.fromJson<String?>(json['roomName']),
      notes: serializer.fromJson<String?>(json['notes']),
      recordedBy: serializer.fromJson<String?>(json['recordedBy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'jobId': serializer.toJson<String>(jobId),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'condition': serializer.toJson<String>(condition),
      'quantity': serializer.toJson<int>(quantity),
      'roomName': serializer.toJson<String?>(roomName),
      'notes': serializer.toJson<String?>(notes),
      'recordedBy': serializer.toJson<String?>(recordedBy),
    };
  }

  AffectedItem copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? jobId,
    String? name,
    String? category,
    String? condition,
    int? quantity,
    Value<String?> roomName = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> recordedBy = const Value.absent(),
  }) => AffectedItem(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    jobId: jobId ?? this.jobId,
    name: name ?? this.name,
    category: category ?? this.category,
    condition: condition ?? this.condition,
    quantity: quantity ?? this.quantity,
    roomName: roomName.present ? roomName.value : this.roomName,
    notes: notes.present ? notes.value : this.notes,
    recordedBy: recordedBy.present ? recordedBy.value : this.recordedBy,
  );
  AffectedItem copyWithCompanion(AffectedItemsCompanion data) {
    return AffectedItem(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      condition: data.condition.present ? data.condition.value : this.condition,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      roomName: data.roomName.present ? data.roomName.value : this.roomName,
      notes: data.notes.present ? data.notes.value : this.notes,
      recordedBy: data.recordedBy.present
          ? data.recordedBy.value
          : this.recordedBy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AffectedItem(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('condition: $condition, ')
          ..write('quantity: $quantity, ')
          ..write('roomName: $roomName, ')
          ..write('notes: $notes, ')
          ..write('recordedBy: $recordedBy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    name,
    category,
    condition,
    quantity,
    roomName,
    notes,
    recordedBy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AffectedItem &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.jobId == this.jobId &&
          other.name == this.name &&
          other.category == this.category &&
          other.condition == this.condition &&
          other.quantity == this.quantity &&
          other.roomName == this.roomName &&
          other.notes == this.notes &&
          other.recordedBy == this.recordedBy);
}

class AffectedItemsCompanion extends UpdateCompanion<AffectedItem> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> jobId;
  final Value<String> name;
  final Value<String> category;
  final Value<String> condition;
  final Value<int> quantity;
  final Value<String?> roomName;
  final Value<String?> notes;
  final Value<String?> recordedBy;
  final Value<int> rowid;
  const AffectedItemsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.jobId = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.condition = const Value.absent(),
    this.quantity = const Value.absent(),
    this.roomName = const Value.absent(),
    this.notes = const Value.absent(),
    this.recordedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AffectedItemsCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String jobId,
    required String name,
    required String category,
    required String condition,
    this.quantity = const Value.absent(),
    this.roomName = const Value.absent(),
    this.notes = const Value.absent(),
    this.recordedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       jobId = Value(jobId),
       name = Value(name),
       category = Value(category),
       condition = Value(condition);
  static Insertable<AffectedItem> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? jobId,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? condition,
    Expression<int>? quantity,
    Expression<String>? roomName,
    Expression<String>? notes,
    Expression<String>? recordedBy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (jobId != null) 'job_id': jobId,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (condition != null) 'condition': condition,
      if (quantity != null) 'quantity': quantity,
      if (roomName != null) 'room_name': roomName,
      if (notes != null) 'notes': notes,
      if (recordedBy != null) 'recorded_by': recordedBy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AffectedItemsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? jobId,
    Value<String>? name,
    Value<String>? category,
    Value<String>? condition,
    Value<int>? quantity,
    Value<String?>? roomName,
    Value<String?>? notes,
    Value<String?>? recordedBy,
    Value<int>? rowid,
  }) {
    return AffectedItemsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      jobId: jobId ?? this.jobId,
      name: name ?? this.name,
      category: category ?? this.category,
      condition: condition ?? this.condition,
      quantity: quantity ?? this.quantity,
      roomName: roomName ?? this.roomName,
      notes: notes ?? this.notes,
      recordedBy: recordedBy ?? this.recordedBy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (roomName.present) {
      map['room_name'] = Variable<String>(roomName.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (recordedBy.present) {
      map['recorded_by'] = Variable<String>(recordedBy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AffectedItemsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('condition: $condition, ')
          ..write('quantity: $quantity, ')
          ..write('roomName: $roomName, ')
          ..write('notes: $notes, ')
          ..write('recordedBy: $recordedBy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomerSelectionsTable extends CustomerSelections
    with TableInfo<$CustomerSelectionsTable, CustomerSelection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomerSelectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
    'job_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES jobs (id)',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomNameMeta = const VerificationMeta(
    'roomName',
  );
  @override
  late final GeneratedColumn<String> roomName = GeneratedColumn<String>(
    'room_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _productMeta = const VerificationMeta(
    'product',
  );
  @override
  late final GeneratedColumn<String> product = GeneratedColumn<String>(
    'product',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorNameMeta = const VerificationMeta(
    'colorName',
  );
  @override
  late final GeneratedColumn<String> colorName = GeneratedColumn<String>(
    'color_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorCodeMeta = const VerificationMeta(
    'colorCode',
  );
  @override
  late final GeneratedColumn<String> colorCode = GeneratedColumn<String>(
    'color_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _finishMeta = const VerificationMeta('finish');
  @override
  late final GeneratedColumn<String> finish = GeneratedColumn<String>(
    'finish',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<String> quantity = GeneratedColumn<String>(
    'quantity',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordedByMeta = const VerificationMeta(
    'recordedBy',
  );
  @override
  late final GeneratedColumn<String> recordedBy = GeneratedColumn<String>(
    'recorded_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    kind,
    roomName,
    product,
    brand,
    colorName,
    colorCode,
    finish,
    quantity,
    notes,
    recordedBy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customer_selections';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomerSelection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('job_id')) {
      context.handle(
        _jobIdMeta,
        jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta),
      );
    } else if (isInserting) {
      context.missing(_jobIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('room_name')) {
      context.handle(
        _roomNameMeta,
        roomName.isAcceptableOrUnknown(data['room_name']!, _roomNameMeta),
      );
    }
    if (data.containsKey('product')) {
      context.handle(
        _productMeta,
        product.isAcceptableOrUnknown(data['product']!, _productMeta),
      );
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('color_name')) {
      context.handle(
        _colorNameMeta,
        colorName.isAcceptableOrUnknown(data['color_name']!, _colorNameMeta),
      );
    }
    if (data.containsKey('color_code')) {
      context.handle(
        _colorCodeMeta,
        colorCode.isAcceptableOrUnknown(data['color_code']!, _colorCodeMeta),
      );
    }
    if (data.containsKey('finish')) {
      context.handle(
        _finishMeta,
        finish.isAcceptableOrUnknown(data['finish']!, _finishMeta),
      );
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('recorded_by')) {
      context.handle(
        _recordedByMeta,
        recordedBy.isAcceptableOrUnknown(data['recorded_by']!, _recordedByMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomerSelection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomerSelection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      jobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      roomName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_name'],
      ),
      product: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product'],
      ),
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      ),
      colorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_name'],
      ),
      colorCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_code'],
      ),
      finish: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}finish'],
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quantity'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      recordedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recorded_by'],
      ),
    );
  }

  @override
  $CustomerSelectionsTable createAlias(String alias) {
    return $CustomerSelectionsTable(attachedDatabase, alias);
  }
}

class CustomerSelection extends DataClass
    implements Insertable<CustomerSelection> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String jobId;
  final String kind;
  final String? roomName;
  final String? product;
  final String? brand;
  final String? colorName;
  final String? colorCode;
  final String? finish;
  final String? quantity;
  final String? notes;
  final String? recordedBy;
  const CustomerSelection({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.jobId,
    required this.kind,
    this.roomName,
    this.product,
    this.brand,
    this.colorName,
    this.colorCode,
    this.finish,
    this.quantity,
    this.notes,
    this.recordedBy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['job_id'] = Variable<String>(jobId);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || roomName != null) {
      map['room_name'] = Variable<String>(roomName);
    }
    if (!nullToAbsent || product != null) {
      map['product'] = Variable<String>(product);
    }
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    if (!nullToAbsent || colorName != null) {
      map['color_name'] = Variable<String>(colorName);
    }
    if (!nullToAbsent || colorCode != null) {
      map['color_code'] = Variable<String>(colorCode);
    }
    if (!nullToAbsent || finish != null) {
      map['finish'] = Variable<String>(finish);
    }
    if (!nullToAbsent || quantity != null) {
      map['quantity'] = Variable<String>(quantity);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || recordedBy != null) {
      map['recorded_by'] = Variable<String>(recordedBy);
    }
    return map;
  }

  CustomerSelectionsCompanion toCompanion(bool nullToAbsent) {
    return CustomerSelectionsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      jobId: Value(jobId),
      kind: Value(kind),
      roomName: roomName == null && nullToAbsent
          ? const Value.absent()
          : Value(roomName),
      product: product == null && nullToAbsent
          ? const Value.absent()
          : Value(product),
      brand: brand == null && nullToAbsent
          ? const Value.absent()
          : Value(brand),
      colorName: colorName == null && nullToAbsent
          ? const Value.absent()
          : Value(colorName),
      colorCode: colorCode == null && nullToAbsent
          ? const Value.absent()
          : Value(colorCode),
      finish: finish == null && nullToAbsent
          ? const Value.absent()
          : Value(finish),
      quantity: quantity == null && nullToAbsent
          ? const Value.absent()
          : Value(quantity),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      recordedBy: recordedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(recordedBy),
    );
  }

  factory CustomerSelection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomerSelection(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      jobId: serializer.fromJson<String>(json['jobId']),
      kind: serializer.fromJson<String>(json['kind']),
      roomName: serializer.fromJson<String?>(json['roomName']),
      product: serializer.fromJson<String?>(json['product']),
      brand: serializer.fromJson<String?>(json['brand']),
      colorName: serializer.fromJson<String?>(json['colorName']),
      colorCode: serializer.fromJson<String?>(json['colorCode']),
      finish: serializer.fromJson<String?>(json['finish']),
      quantity: serializer.fromJson<String?>(json['quantity']),
      notes: serializer.fromJson<String?>(json['notes']),
      recordedBy: serializer.fromJson<String?>(json['recordedBy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'jobId': serializer.toJson<String>(jobId),
      'kind': serializer.toJson<String>(kind),
      'roomName': serializer.toJson<String?>(roomName),
      'product': serializer.toJson<String?>(product),
      'brand': serializer.toJson<String?>(brand),
      'colorName': serializer.toJson<String?>(colorName),
      'colorCode': serializer.toJson<String?>(colorCode),
      'finish': serializer.toJson<String?>(finish),
      'quantity': serializer.toJson<String?>(quantity),
      'notes': serializer.toJson<String?>(notes),
      'recordedBy': serializer.toJson<String?>(recordedBy),
    };
  }

  CustomerSelection copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? jobId,
    String? kind,
    Value<String?> roomName = const Value.absent(),
    Value<String?> product = const Value.absent(),
    Value<String?> brand = const Value.absent(),
    Value<String?> colorName = const Value.absent(),
    Value<String?> colorCode = const Value.absent(),
    Value<String?> finish = const Value.absent(),
    Value<String?> quantity = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> recordedBy = const Value.absent(),
  }) => CustomerSelection(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    jobId: jobId ?? this.jobId,
    kind: kind ?? this.kind,
    roomName: roomName.present ? roomName.value : this.roomName,
    product: product.present ? product.value : this.product,
    brand: brand.present ? brand.value : this.brand,
    colorName: colorName.present ? colorName.value : this.colorName,
    colorCode: colorCode.present ? colorCode.value : this.colorCode,
    finish: finish.present ? finish.value : this.finish,
    quantity: quantity.present ? quantity.value : this.quantity,
    notes: notes.present ? notes.value : this.notes,
    recordedBy: recordedBy.present ? recordedBy.value : this.recordedBy,
  );
  CustomerSelection copyWithCompanion(CustomerSelectionsCompanion data) {
    return CustomerSelection(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      kind: data.kind.present ? data.kind.value : this.kind,
      roomName: data.roomName.present ? data.roomName.value : this.roomName,
      product: data.product.present ? data.product.value : this.product,
      brand: data.brand.present ? data.brand.value : this.brand,
      colorName: data.colorName.present ? data.colorName.value : this.colorName,
      colorCode: data.colorCode.present ? data.colorCode.value : this.colorCode,
      finish: data.finish.present ? data.finish.value : this.finish,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      notes: data.notes.present ? data.notes.value : this.notes,
      recordedBy: data.recordedBy.present
          ? data.recordedBy.value
          : this.recordedBy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomerSelection(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('kind: $kind, ')
          ..write('roomName: $roomName, ')
          ..write('product: $product, ')
          ..write('brand: $brand, ')
          ..write('colorName: $colorName, ')
          ..write('colorCode: $colorCode, ')
          ..write('finish: $finish, ')
          ..write('quantity: $quantity, ')
          ..write('notes: $notes, ')
          ..write('recordedBy: $recordedBy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    kind,
    roomName,
    product,
    brand,
    colorName,
    colorCode,
    finish,
    quantity,
    notes,
    recordedBy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomerSelection &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.jobId == this.jobId &&
          other.kind == this.kind &&
          other.roomName == this.roomName &&
          other.product == this.product &&
          other.brand == this.brand &&
          other.colorName == this.colorName &&
          other.colorCode == this.colorCode &&
          other.finish == this.finish &&
          other.quantity == this.quantity &&
          other.notes == this.notes &&
          other.recordedBy == this.recordedBy);
}

class CustomerSelectionsCompanion extends UpdateCompanion<CustomerSelection> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> jobId;
  final Value<String> kind;
  final Value<String?> roomName;
  final Value<String?> product;
  final Value<String?> brand;
  final Value<String?> colorName;
  final Value<String?> colorCode;
  final Value<String?> finish;
  final Value<String?> quantity;
  final Value<String?> notes;
  final Value<String?> recordedBy;
  final Value<int> rowid;
  const CustomerSelectionsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.jobId = const Value.absent(),
    this.kind = const Value.absent(),
    this.roomName = const Value.absent(),
    this.product = const Value.absent(),
    this.brand = const Value.absent(),
    this.colorName = const Value.absent(),
    this.colorCode = const Value.absent(),
    this.finish = const Value.absent(),
    this.quantity = const Value.absent(),
    this.notes = const Value.absent(),
    this.recordedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomerSelectionsCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String jobId,
    required String kind,
    this.roomName = const Value.absent(),
    this.product = const Value.absent(),
    this.brand = const Value.absent(),
    this.colorName = const Value.absent(),
    this.colorCode = const Value.absent(),
    this.finish = const Value.absent(),
    this.quantity = const Value.absent(),
    this.notes = const Value.absent(),
    this.recordedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       jobId = Value(jobId),
       kind = Value(kind);
  static Insertable<CustomerSelection> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? jobId,
    Expression<String>? kind,
    Expression<String>? roomName,
    Expression<String>? product,
    Expression<String>? brand,
    Expression<String>? colorName,
    Expression<String>? colorCode,
    Expression<String>? finish,
    Expression<String>? quantity,
    Expression<String>? notes,
    Expression<String>? recordedBy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (jobId != null) 'job_id': jobId,
      if (kind != null) 'kind': kind,
      if (roomName != null) 'room_name': roomName,
      if (product != null) 'product': product,
      if (brand != null) 'brand': brand,
      if (colorName != null) 'color_name': colorName,
      if (colorCode != null) 'color_code': colorCode,
      if (finish != null) 'finish': finish,
      if (quantity != null) 'quantity': quantity,
      if (notes != null) 'notes': notes,
      if (recordedBy != null) 'recorded_by': recordedBy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomerSelectionsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? jobId,
    Value<String>? kind,
    Value<String?>? roomName,
    Value<String?>? product,
    Value<String?>? brand,
    Value<String?>? colorName,
    Value<String?>? colorCode,
    Value<String?>? finish,
    Value<String?>? quantity,
    Value<String?>? notes,
    Value<String?>? recordedBy,
    Value<int>? rowid,
  }) {
    return CustomerSelectionsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      jobId: jobId ?? this.jobId,
      kind: kind ?? this.kind,
      roomName: roomName ?? this.roomName,
      product: product ?? this.product,
      brand: brand ?? this.brand,
      colorName: colorName ?? this.colorName,
      colorCode: colorCode ?? this.colorCode,
      finish: finish ?? this.finish,
      quantity: quantity ?? this.quantity,
      notes: notes ?? this.notes,
      recordedBy: recordedBy ?? this.recordedBy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (roomName.present) {
      map['room_name'] = Variable<String>(roomName.value);
    }
    if (product.present) {
      map['product'] = Variable<String>(product.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (colorName.present) {
      map['color_name'] = Variable<String>(colorName.value);
    }
    if (colorCode.present) {
      map['color_code'] = Variable<String>(colorCode.value);
    }
    if (finish.present) {
      map['finish'] = Variable<String>(finish.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<String>(quantity.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (recordedBy.present) {
      map['recorded_by'] = Variable<String>(recordedBy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomerSelectionsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('kind: $kind, ')
          ..write('roomName: $roomName, ')
          ..write('product: $product, ')
          ..write('brand: $brand, ')
          ..write('colorName: $colorName, ')
          ..write('colorCode: $colorCode, ')
          ..write('finish: $finish, ')
          ..write('quantity: $quantity, ')
          ..write('notes: $notes, ')
          ..write('recordedBy: $recordedBy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TimeEntriesTable extends TimeEntries
    with TableInfo<$TimeEntriesTable, TimeEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimeEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clockInAtMeta = const VerificationMeta(
    'clockInAt',
  );
  @override
  late final GeneratedColumn<DateTime> clockInAt = GeneratedColumn<DateTime>(
    'clock_in_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clockOutAtMeta = const VerificationMeta(
    'clockOutAt',
  );
  @override
  late final GeneratedColumn<DateTime> clockOutAt = GeneratedColumn<DateTime>(
    'clock_out_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
    'job_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _outTypedMeta = const VerificationMeta(
    'outTyped',
  );
  @override
  late final GeneratedColumn<bool> outTyped = GeneratedColumn<bool>(
    'out_typed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("out_typed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    userId,
    clockInAt,
    clockOutAt,
    jobId,
    outTyped,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'time_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimeEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('clock_in_at')) {
      context.handle(
        _clockInAtMeta,
        clockInAt.isAcceptableOrUnknown(data['clock_in_at']!, _clockInAtMeta),
      );
    } else if (isInserting) {
      context.missing(_clockInAtMeta);
    }
    if (data.containsKey('clock_out_at')) {
      context.handle(
        _clockOutAtMeta,
        clockOutAt.isAcceptableOrUnknown(
          data['clock_out_at']!,
          _clockOutAtMeta,
        ),
      );
    }
    if (data.containsKey('job_id')) {
      context.handle(
        _jobIdMeta,
        jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta),
      );
    }
    if (data.containsKey('out_typed')) {
      context.handle(
        _outTypedMeta,
        outTyped.isAcceptableOrUnknown(data['out_typed']!, _outTypedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TimeEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimeEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      clockInAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}clock_in_at'],
      )!,
      clockOutAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}clock_out_at'],
      ),
      jobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_id'],
      ),
      outTyped: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}out_typed'],
      )!,
    );
  }

  @override
  $TimeEntriesTable createAlias(String alias) {
    return $TimeEntriesTable(attachedDatabase, alias);
  }
}

class TimeEntry extends DataClass implements Insertable<TimeEntry> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String userId;
  final DateTime clockInAt;
  final DateTime? clockOutAt;
  final String? jobId;
  final bool outTyped;
  const TimeEntry({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.userId,
    required this.clockInAt,
    this.clockOutAt,
    this.jobId,
    required this.outTyped,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['user_id'] = Variable<String>(userId);
    map['clock_in_at'] = Variable<DateTime>(clockInAt);
    if (!nullToAbsent || clockOutAt != null) {
      map['clock_out_at'] = Variable<DateTime>(clockOutAt);
    }
    if (!nullToAbsent || jobId != null) {
      map['job_id'] = Variable<String>(jobId);
    }
    map['out_typed'] = Variable<bool>(outTyped);
    return map;
  }

  TimeEntriesCompanion toCompanion(bool nullToAbsent) {
    return TimeEntriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      userId: Value(userId),
      clockInAt: Value(clockInAt),
      clockOutAt: clockOutAt == null && nullToAbsent
          ? const Value.absent()
          : Value(clockOutAt),
      jobId: jobId == null && nullToAbsent
          ? const Value.absent()
          : Value(jobId),
      outTyped: Value(outTyped),
    );
  }

  factory TimeEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimeEntry(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      userId: serializer.fromJson<String>(json['userId']),
      clockInAt: serializer.fromJson<DateTime>(json['clockInAt']),
      clockOutAt: serializer.fromJson<DateTime?>(json['clockOutAt']),
      jobId: serializer.fromJson<String?>(json['jobId']),
      outTyped: serializer.fromJson<bool>(json['outTyped']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'userId': serializer.toJson<String>(userId),
      'clockInAt': serializer.toJson<DateTime>(clockInAt),
      'clockOutAt': serializer.toJson<DateTime?>(clockOutAt),
      'jobId': serializer.toJson<String?>(jobId),
      'outTyped': serializer.toJson<bool>(outTyped),
    };
  }

  TimeEntry copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? userId,
    DateTime? clockInAt,
    Value<DateTime?> clockOutAt = const Value.absent(),
    Value<String?> jobId = const Value.absent(),
    bool? outTyped,
  }) => TimeEntry(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    userId: userId ?? this.userId,
    clockInAt: clockInAt ?? this.clockInAt,
    clockOutAt: clockOutAt.present ? clockOutAt.value : this.clockOutAt,
    jobId: jobId.present ? jobId.value : this.jobId,
    outTyped: outTyped ?? this.outTyped,
  );
  TimeEntry copyWithCompanion(TimeEntriesCompanion data) {
    return TimeEntry(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      userId: data.userId.present ? data.userId.value : this.userId,
      clockInAt: data.clockInAt.present ? data.clockInAt.value : this.clockInAt,
      clockOutAt: data.clockOutAt.present
          ? data.clockOutAt.value
          : this.clockOutAt,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      outTyped: data.outTyped.present ? data.outTyped.value : this.outTyped,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimeEntry(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('userId: $userId, ')
          ..write('clockInAt: $clockInAt, ')
          ..write('clockOutAt: $clockOutAt, ')
          ..write('jobId: $jobId, ')
          ..write('outTyped: $outTyped')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    userId,
    clockInAt,
    clockOutAt,
    jobId,
    outTyped,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimeEntry &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.userId == this.userId &&
          other.clockInAt == this.clockInAt &&
          other.clockOutAt == this.clockOutAt &&
          other.jobId == this.jobId &&
          other.outTyped == this.outTyped);
}

class TimeEntriesCompanion extends UpdateCompanion<TimeEntry> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> userId;
  final Value<DateTime> clockInAt;
  final Value<DateTime?> clockOutAt;
  final Value<String?> jobId;
  final Value<bool> outTyped;
  final Value<int> rowid;
  const TimeEntriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.userId = const Value.absent(),
    this.clockInAt = const Value.absent(),
    this.clockOutAt = const Value.absent(),
    this.jobId = const Value.absent(),
    this.outTyped = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TimeEntriesCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String userId,
    required DateTime clockInAt,
    this.clockOutAt = const Value.absent(),
    this.jobId = const Value.absent(),
    this.outTyped = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       clockInAt = Value(clockInAt);
  static Insertable<TimeEntry> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? userId,
    Expression<DateTime>? clockInAt,
    Expression<DateTime>? clockOutAt,
    Expression<String>? jobId,
    Expression<bool>? outTyped,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (userId != null) 'user_id': userId,
      if (clockInAt != null) 'clock_in_at': clockInAt,
      if (clockOutAt != null) 'clock_out_at': clockOutAt,
      if (jobId != null) 'job_id': jobId,
      if (outTyped != null) 'out_typed': outTyped,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TimeEntriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? userId,
    Value<DateTime>? clockInAt,
    Value<DateTime?>? clockOutAt,
    Value<String?>? jobId,
    Value<bool>? outTyped,
    Value<int>? rowid,
  }) {
    return TimeEntriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      userId: userId ?? this.userId,
      clockInAt: clockInAt ?? this.clockInAt,
      clockOutAt: clockOutAt ?? this.clockOutAt,
      jobId: jobId ?? this.jobId,
      outTyped: outTyped ?? this.outTyped,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (clockInAt.present) {
      map['clock_in_at'] = Variable<DateTime>(clockInAt.value);
    }
    if (clockOutAt.present) {
      map['clock_out_at'] = Variable<DateTime>(clockOutAt.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (outTyped.present) {
      map['out_typed'] = Variable<bool>(outTyped.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TimeEntriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('userId: $userId, ')
          ..write('clockInAt: $clockInAt, ')
          ..write('clockOutAt: $clockOutAt, ')
          ..write('jobId: $jobId, ')
          ..write('outTyped: $outTyped, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EquipmentLogsTable extends EquipmentLogs
    with TableInfo<$EquipmentLogsTable, EquipmentLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquipmentLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
    'job_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES jobs (id)',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roomNameMeta = const VerificationMeta(
    'roomName',
  );
  @override
  late final GeneratedColumn<String> roomName = GeneratedColumn<String>(
    'room_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _placedAtMeta = const VerificationMeta(
    'placedAt',
  );
  @override
  late final GeneratedColumn<DateTime> placedAt = GeneratedColumn<DateTime>(
    'placed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _placedByMeta = const VerificationMeta(
    'placedBy',
  );
  @override
  late final GeneratedColumn<String> placedBy = GeneratedColumn<String>(
    'placed_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _removedAtMeta = const VerificationMeta(
    'removedAt',
  );
  @override
  late final GeneratedColumn<DateTime> removedAt = GeneratedColumn<DateTime>(
    'removed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _removedByMeta = const VerificationMeta(
    'removedBy',
  );
  @override
  late final GeneratedColumn<String> removedBy = GeneratedColumn<String>(
    'removed_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    kind,
    label,
    roomName,
    notes,
    placedAt,
    placedBy,
    removedAt,
    removedBy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equipment_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<EquipmentLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('job_id')) {
      context.handle(
        _jobIdMeta,
        jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta),
      );
    } else if (isInserting) {
      context.missing(_jobIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    }
    if (data.containsKey('room_name')) {
      context.handle(
        _roomNameMeta,
        roomName.isAcceptableOrUnknown(data['room_name']!, _roomNameMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('placed_at')) {
      context.handle(
        _placedAtMeta,
        placedAt.isAcceptableOrUnknown(data['placed_at']!, _placedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_placedAtMeta);
    }
    if (data.containsKey('placed_by')) {
      context.handle(
        _placedByMeta,
        placedBy.isAcceptableOrUnknown(data['placed_by']!, _placedByMeta),
      );
    }
    if (data.containsKey('removed_at')) {
      context.handle(
        _removedAtMeta,
        removedAt.isAcceptableOrUnknown(data['removed_at']!, _removedAtMeta),
      );
    }
    if (data.containsKey('removed_by')) {
      context.handle(
        _removedByMeta,
        removedBy.isAcceptableOrUnknown(data['removed_by']!, _removedByMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EquipmentLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquipmentLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      jobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      ),
      roomName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_name'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      placedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}placed_at'],
      )!,
      placedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}placed_by'],
      ),
      removedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}removed_at'],
      ),
      removedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}removed_by'],
      ),
    );
  }

  @override
  $EquipmentLogsTable createAlias(String alias) {
    return $EquipmentLogsTable(attachedDatabase, alias);
  }
}

class EquipmentLog extends DataClass implements Insertable<EquipmentLog> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String jobId;
  final String kind;
  final String? label;
  final String? roomName;
  final String? notes;
  final DateTime placedAt;
  final String? placedBy;
  final DateTime? removedAt;
  final String? removedBy;
  const EquipmentLog({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.jobId,
    required this.kind,
    this.label,
    this.roomName,
    this.notes,
    required this.placedAt,
    this.placedBy,
    this.removedAt,
    this.removedBy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['job_id'] = Variable<String>(jobId);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || label != null) {
      map['label'] = Variable<String>(label);
    }
    if (!nullToAbsent || roomName != null) {
      map['room_name'] = Variable<String>(roomName);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['placed_at'] = Variable<DateTime>(placedAt);
    if (!nullToAbsent || placedBy != null) {
      map['placed_by'] = Variable<String>(placedBy);
    }
    if (!nullToAbsent || removedAt != null) {
      map['removed_at'] = Variable<DateTime>(removedAt);
    }
    if (!nullToAbsent || removedBy != null) {
      map['removed_by'] = Variable<String>(removedBy);
    }
    return map;
  }

  EquipmentLogsCompanion toCompanion(bool nullToAbsent) {
    return EquipmentLogsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      jobId: Value(jobId),
      kind: Value(kind),
      label: label == null && nullToAbsent
          ? const Value.absent()
          : Value(label),
      roomName: roomName == null && nullToAbsent
          ? const Value.absent()
          : Value(roomName),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      placedAt: Value(placedAt),
      placedBy: placedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(placedBy),
      removedAt: removedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(removedAt),
      removedBy: removedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(removedBy),
    );
  }

  factory EquipmentLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquipmentLog(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      jobId: serializer.fromJson<String>(json['jobId']),
      kind: serializer.fromJson<String>(json['kind']),
      label: serializer.fromJson<String?>(json['label']),
      roomName: serializer.fromJson<String?>(json['roomName']),
      notes: serializer.fromJson<String?>(json['notes']),
      placedAt: serializer.fromJson<DateTime>(json['placedAt']),
      placedBy: serializer.fromJson<String?>(json['placedBy']),
      removedAt: serializer.fromJson<DateTime?>(json['removedAt']),
      removedBy: serializer.fromJson<String?>(json['removedBy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'jobId': serializer.toJson<String>(jobId),
      'kind': serializer.toJson<String>(kind),
      'label': serializer.toJson<String?>(label),
      'roomName': serializer.toJson<String?>(roomName),
      'notes': serializer.toJson<String?>(notes),
      'placedAt': serializer.toJson<DateTime>(placedAt),
      'placedBy': serializer.toJson<String?>(placedBy),
      'removedAt': serializer.toJson<DateTime?>(removedAt),
      'removedBy': serializer.toJson<String?>(removedBy),
    };
  }

  EquipmentLog copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? jobId,
    String? kind,
    Value<String?> label = const Value.absent(),
    Value<String?> roomName = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? placedAt,
    Value<String?> placedBy = const Value.absent(),
    Value<DateTime?> removedAt = const Value.absent(),
    Value<String?> removedBy = const Value.absent(),
  }) => EquipmentLog(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    jobId: jobId ?? this.jobId,
    kind: kind ?? this.kind,
    label: label.present ? label.value : this.label,
    roomName: roomName.present ? roomName.value : this.roomName,
    notes: notes.present ? notes.value : this.notes,
    placedAt: placedAt ?? this.placedAt,
    placedBy: placedBy.present ? placedBy.value : this.placedBy,
    removedAt: removedAt.present ? removedAt.value : this.removedAt,
    removedBy: removedBy.present ? removedBy.value : this.removedBy,
  );
  EquipmentLog copyWithCompanion(EquipmentLogsCompanion data) {
    return EquipmentLog(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      kind: data.kind.present ? data.kind.value : this.kind,
      label: data.label.present ? data.label.value : this.label,
      roomName: data.roomName.present ? data.roomName.value : this.roomName,
      notes: data.notes.present ? data.notes.value : this.notes,
      placedAt: data.placedAt.present ? data.placedAt.value : this.placedAt,
      placedBy: data.placedBy.present ? data.placedBy.value : this.placedBy,
      removedAt: data.removedAt.present ? data.removedAt.value : this.removedAt,
      removedBy: data.removedBy.present ? data.removedBy.value : this.removedBy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentLog(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('roomName: $roomName, ')
          ..write('notes: $notes, ')
          ..write('placedAt: $placedAt, ')
          ..write('placedBy: $placedBy, ')
          ..write('removedAt: $removedAt, ')
          ..write('removedBy: $removedBy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    kind,
    label,
    roomName,
    notes,
    placedAt,
    placedBy,
    removedAt,
    removedBy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquipmentLog &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.jobId == this.jobId &&
          other.kind == this.kind &&
          other.label == this.label &&
          other.roomName == this.roomName &&
          other.notes == this.notes &&
          other.placedAt == this.placedAt &&
          other.placedBy == this.placedBy &&
          other.removedAt == this.removedAt &&
          other.removedBy == this.removedBy);
}

class EquipmentLogsCompanion extends UpdateCompanion<EquipmentLog> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> jobId;
  final Value<String> kind;
  final Value<String?> label;
  final Value<String?> roomName;
  final Value<String?> notes;
  final Value<DateTime> placedAt;
  final Value<String?> placedBy;
  final Value<DateTime?> removedAt;
  final Value<String?> removedBy;
  final Value<int> rowid;
  const EquipmentLogsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.jobId = const Value.absent(),
    this.kind = const Value.absent(),
    this.label = const Value.absent(),
    this.roomName = const Value.absent(),
    this.notes = const Value.absent(),
    this.placedAt = const Value.absent(),
    this.placedBy = const Value.absent(),
    this.removedAt = const Value.absent(),
    this.removedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EquipmentLogsCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String jobId,
    required String kind,
    this.label = const Value.absent(),
    this.roomName = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime placedAt,
    this.placedBy = const Value.absent(),
    this.removedAt = const Value.absent(),
    this.removedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       jobId = Value(jobId),
       kind = Value(kind),
       placedAt = Value(placedAt);
  static Insertable<EquipmentLog> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? jobId,
    Expression<String>? kind,
    Expression<String>? label,
    Expression<String>? roomName,
    Expression<String>? notes,
    Expression<DateTime>? placedAt,
    Expression<String>? placedBy,
    Expression<DateTime>? removedAt,
    Expression<String>? removedBy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (jobId != null) 'job_id': jobId,
      if (kind != null) 'kind': kind,
      if (label != null) 'label': label,
      if (roomName != null) 'room_name': roomName,
      if (notes != null) 'notes': notes,
      if (placedAt != null) 'placed_at': placedAt,
      if (placedBy != null) 'placed_by': placedBy,
      if (removedAt != null) 'removed_at': removedAt,
      if (removedBy != null) 'removed_by': removedBy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EquipmentLogsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? jobId,
    Value<String>? kind,
    Value<String?>? label,
    Value<String?>? roomName,
    Value<String?>? notes,
    Value<DateTime>? placedAt,
    Value<String?>? placedBy,
    Value<DateTime?>? removedAt,
    Value<String?>? removedBy,
    Value<int>? rowid,
  }) {
    return EquipmentLogsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      jobId: jobId ?? this.jobId,
      kind: kind ?? this.kind,
      label: label ?? this.label,
      roomName: roomName ?? this.roomName,
      notes: notes ?? this.notes,
      placedAt: placedAt ?? this.placedAt,
      placedBy: placedBy ?? this.placedBy,
      removedAt: removedAt ?? this.removedAt,
      removedBy: removedBy ?? this.removedBy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (roomName.present) {
      map['room_name'] = Variable<String>(roomName.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (placedAt.present) {
      map['placed_at'] = Variable<DateTime>(placedAt.value);
    }
    if (placedBy.present) {
      map['placed_by'] = Variable<String>(placedBy.value);
    }
    if (removedAt.present) {
      map['removed_at'] = Variable<DateTime>(removedAt.value);
    }
    if (removedBy.present) {
      map['removed_by'] = Variable<String>(removedBy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentLogsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('roomName: $roomName, ')
          ..write('notes: $notes, ')
          ..write('placedAt: $placedAt, ')
          ..write('placedBy: $placedBy, ')
          ..write('removedAt: $removedAt, ')
          ..write('removedBy: $removedBy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SignaturesTable extends Signatures
    with TableInfo<$SignaturesTable, Signature> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SignaturesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
    'job_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES jobs (id)',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _signerNameMeta = const VerificationMeta(
    'signerName',
  );
  @override
  late final GeneratedColumn<String> signerName = GeneratedColumn<String>(
    'signer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _strokesMeta = const VerificationMeta(
    'strokes',
  );
  @override
  late final GeneratedColumn<String> strokes = GeneratedColumn<String>(
    'strokes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _witnessedByMeta = const VerificationMeta(
    'witnessedBy',
  );
  @override
  late final GeneratedColumn<String> witnessedBy = GeneratedColumn<String>(
    'witnessed_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _signedAtMeta = const VerificationMeta(
    'signedAt',
  );
  @override
  late final GeneratedColumn<DateTime> signedAt = GeneratedColumn<DateTime>(
    'signed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    kind,
    title,
    body,
    signerName,
    strokes,
    witnessedBy,
    signedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'signatures';
  @override
  VerificationContext validateIntegrity(
    Insertable<Signature> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('job_id')) {
      context.handle(
        _jobIdMeta,
        jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta),
      );
    } else if (isInserting) {
      context.missing(_jobIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('signer_name')) {
      context.handle(
        _signerNameMeta,
        signerName.isAcceptableOrUnknown(data['signer_name']!, _signerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_signerNameMeta);
    }
    if (data.containsKey('strokes')) {
      context.handle(
        _strokesMeta,
        strokes.isAcceptableOrUnknown(data['strokes']!, _strokesMeta),
      );
    } else if (isInserting) {
      context.missing(_strokesMeta);
    }
    if (data.containsKey('witnessed_by')) {
      context.handle(
        _witnessedByMeta,
        witnessedBy.isAcceptableOrUnknown(
          data['witnessed_by']!,
          _witnessedByMeta,
        ),
      );
    }
    if (data.containsKey('signed_at')) {
      context.handle(
        _signedAtMeta,
        signedAt.isAcceptableOrUnknown(data['signed_at']!, _signedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_signedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Signature map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Signature(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      jobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      signerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signer_name'],
      )!,
      strokes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}strokes'],
      )!,
      witnessedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}witnessed_by'],
      ),
      signedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}signed_at'],
      )!,
    );
  }

  @override
  $SignaturesTable createAlias(String alias) {
    return $SignaturesTable(attachedDatabase, alias);
  }
}

class Signature extends DataClass implements Insertable<Signature> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String jobId;
  final String kind;
  final String title;
  final String body;
  final String signerName;
  final String strokes;
  final String? witnessedBy;
  final DateTime signedAt;
  const Signature({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.jobId,
    required this.kind,
    required this.title,
    required this.body,
    required this.signerName,
    required this.strokes,
    this.witnessedBy,
    required this.signedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['job_id'] = Variable<String>(jobId);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['signer_name'] = Variable<String>(signerName);
    map['strokes'] = Variable<String>(strokes);
    if (!nullToAbsent || witnessedBy != null) {
      map['witnessed_by'] = Variable<String>(witnessedBy);
    }
    map['signed_at'] = Variable<DateTime>(signedAt);
    return map;
  }

  SignaturesCompanion toCompanion(bool nullToAbsent) {
    return SignaturesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      jobId: Value(jobId),
      kind: Value(kind),
      title: Value(title),
      body: Value(body),
      signerName: Value(signerName),
      strokes: Value(strokes),
      witnessedBy: witnessedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(witnessedBy),
      signedAt: Value(signedAt),
    );
  }

  factory Signature.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Signature(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      jobId: serializer.fromJson<String>(json['jobId']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      signerName: serializer.fromJson<String>(json['signerName']),
      strokes: serializer.fromJson<String>(json['strokes']),
      witnessedBy: serializer.fromJson<String?>(json['witnessedBy']),
      signedAt: serializer.fromJson<DateTime>(json['signedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'jobId': serializer.toJson<String>(jobId),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'signerName': serializer.toJson<String>(signerName),
      'strokes': serializer.toJson<String>(strokes),
      'witnessedBy': serializer.toJson<String?>(witnessedBy),
      'signedAt': serializer.toJson<DateTime>(signedAt),
    };
  }

  Signature copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? jobId,
    String? kind,
    String? title,
    String? body,
    String? signerName,
    String? strokes,
    Value<String?> witnessedBy = const Value.absent(),
    DateTime? signedAt,
  }) => Signature(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    jobId: jobId ?? this.jobId,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    body: body ?? this.body,
    signerName: signerName ?? this.signerName,
    strokes: strokes ?? this.strokes,
    witnessedBy: witnessedBy.present ? witnessedBy.value : this.witnessedBy,
    signedAt: signedAt ?? this.signedAt,
  );
  Signature copyWithCompanion(SignaturesCompanion data) {
    return Signature(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      signerName: data.signerName.present
          ? data.signerName.value
          : this.signerName,
      strokes: data.strokes.present ? data.strokes.value : this.strokes,
      witnessedBy: data.witnessedBy.present
          ? data.witnessedBy.value
          : this.witnessedBy,
      signedAt: data.signedAt.present ? data.signedAt.value : this.signedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Signature(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('signerName: $signerName, ')
          ..write('strokes: $strokes, ')
          ..write('witnessedBy: $witnessedBy, ')
          ..write('signedAt: $signedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    kind,
    title,
    body,
    signerName,
    strokes,
    witnessedBy,
    signedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Signature &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.jobId == this.jobId &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.body == this.body &&
          other.signerName == this.signerName &&
          other.strokes == this.strokes &&
          other.witnessedBy == this.witnessedBy &&
          other.signedAt == this.signedAt);
}

class SignaturesCompanion extends UpdateCompanion<Signature> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> jobId;
  final Value<String> kind;
  final Value<String> title;
  final Value<String> body;
  final Value<String> signerName;
  final Value<String> strokes;
  final Value<String?> witnessedBy;
  final Value<DateTime> signedAt;
  final Value<int> rowid;
  const SignaturesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.jobId = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.signerName = const Value.absent(),
    this.strokes = const Value.absent(),
    this.witnessedBy = const Value.absent(),
    this.signedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SignaturesCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String jobId,
    required String kind,
    required String title,
    required String body,
    required String signerName,
    required String strokes,
    this.witnessedBy = const Value.absent(),
    required DateTime signedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       jobId = Value(jobId),
       kind = Value(kind),
       title = Value(title),
       body = Value(body),
       signerName = Value(signerName),
       strokes = Value(strokes),
       signedAt = Value(signedAt);
  static Insertable<Signature> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? jobId,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? signerName,
    Expression<String>? strokes,
    Expression<String>? witnessedBy,
    Expression<DateTime>? signedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (jobId != null) 'job_id': jobId,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (signerName != null) 'signer_name': signerName,
      if (strokes != null) 'strokes': strokes,
      if (witnessedBy != null) 'witnessed_by': witnessedBy,
      if (signedAt != null) 'signed_at': signedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SignaturesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? jobId,
    Value<String>? kind,
    Value<String>? title,
    Value<String>? body,
    Value<String>? signerName,
    Value<String>? strokes,
    Value<String?>? witnessedBy,
    Value<DateTime>? signedAt,
    Value<int>? rowid,
  }) {
    return SignaturesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      jobId: jobId ?? this.jobId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      body: body ?? this.body,
      signerName: signerName ?? this.signerName,
      strokes: strokes ?? this.strokes,
      witnessedBy: witnessedBy ?? this.witnessedBy,
      signedAt: signedAt ?? this.signedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (signerName.present) {
      map['signer_name'] = Variable<String>(signerName.value);
    }
    if (strokes.present) {
      map['strokes'] = Variable<String>(strokes.value);
    }
    if (witnessedBy.present) {
      map['witnessed_by'] = Variable<String>(witnessedBy.value);
    }
    if (signedAt.present) {
      map['signed_at'] = Variable<DateTime>(signedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SignaturesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('signerName: $signerName, ')
          ..write('strokes: $strokes, ')
          ..write('witnessedBy: $witnessedBy, ')
          ..write('signedAt: $signedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MoistureReadingsTable extends MoistureReadings
    with TableInfo<$MoistureReadingsTable, MoistureReading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoistureReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
    'job_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES jobs (id)',
    ),
  );
  static const VerificationMeta _roomNameMeta = const VerificationMeta(
    'roomName',
  );
  @override
  late final GeneratedColumn<String> roomName = GeneratedColumn<String>(
    'room_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _spotMeta = const VerificationMeta('spot');
  @override
  late final GeneratedColumn<String> spot = GeneratedColumn<String>(
    'spot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _materialMeta = const VerificationMeta(
    'material',
  );
  @override
  late final GeneratedColumn<String> material = GeneratedColumn<String>(
    'material',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('percent'),
  );
  static const VerificationMeta _dryTargetMeta = const VerificationMeta(
    'dryTarget',
  );
  @override
  late final GeneratedColumn<double> dryTarget = GeneratedColumn<double>(
    'dry_target',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _takenByMeta = const VerificationMeta(
    'takenBy',
  );
  @override
  late final GeneratedColumn<String> takenBy = GeneratedColumn<String>(
    'taken_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherTempCMeta = const VerificationMeta(
    'weatherTempC',
  );
  @override
  late final GeneratedColumn<double> weatherTempC = GeneratedColumn<double>(
    'weather_temp_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherHumidityMeta = const VerificationMeta(
    'weatherHumidity',
  );
  @override
  late final GeneratedColumn<double> weatherHumidity = GeneratedColumn<double>(
    'weather_humidity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherDewPointCMeta = const VerificationMeta(
    'weatherDewPointC',
  );
  @override
  late final GeneratedColumn<double> weatherDewPointC = GeneratedColumn<double>(
    'weather_dew_point_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherAtMeta = const VerificationMeta(
    'weatherAt',
  );
  @override
  late final GeneratedColumn<DateTime> weatherAt = GeneratedColumn<DateTime>(
    'weather_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    roomName,
    spot,
    material,
    value,
    unit,
    dryTarget,
    notes,
    takenAt,
    takenBy,
    weatherTempC,
    weatherHumidity,
    weatherDewPointC,
    weatherAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'moisture_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<MoistureReading> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('job_id')) {
      context.handle(
        _jobIdMeta,
        jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta),
      );
    } else if (isInserting) {
      context.missing(_jobIdMeta);
    }
    if (data.containsKey('room_name')) {
      context.handle(
        _roomNameMeta,
        roomName.isAcceptableOrUnknown(data['room_name']!, _roomNameMeta),
      );
    }
    if (data.containsKey('spot')) {
      context.handle(
        _spotMeta,
        spot.isAcceptableOrUnknown(data['spot']!, _spotMeta),
      );
    }
    if (data.containsKey('material')) {
      context.handle(
        _materialMeta,
        material.isAcceptableOrUnknown(data['material']!, _materialMeta),
      );
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('dry_target')) {
      context.handle(
        _dryTargetMeta,
        dryTarget.isAcceptableOrUnknown(data['dry_target']!, _dryTargetMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('taken_by')) {
      context.handle(
        _takenByMeta,
        takenBy.isAcceptableOrUnknown(data['taken_by']!, _takenByMeta),
      );
    }
    if (data.containsKey('weather_temp_c')) {
      context.handle(
        _weatherTempCMeta,
        weatherTempC.isAcceptableOrUnknown(
          data['weather_temp_c']!,
          _weatherTempCMeta,
        ),
      );
    }
    if (data.containsKey('weather_humidity')) {
      context.handle(
        _weatherHumidityMeta,
        weatherHumidity.isAcceptableOrUnknown(
          data['weather_humidity']!,
          _weatherHumidityMeta,
        ),
      );
    }
    if (data.containsKey('weather_dew_point_c')) {
      context.handle(
        _weatherDewPointCMeta,
        weatherDewPointC.isAcceptableOrUnknown(
          data['weather_dew_point_c']!,
          _weatherDewPointCMeta,
        ),
      );
    }
    if (data.containsKey('weather_at')) {
      context.handle(
        _weatherAtMeta,
        weatherAt.isAcceptableOrUnknown(data['weather_at']!, _weatherAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MoistureReading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoistureReading(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      jobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_id'],
      )!,
      roomName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_name'],
      ),
      spot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}spot'],
      ),
      material: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material'],
      ),
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      dryTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dry_target'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      takenBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}taken_by'],
      ),
      weatherTempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weather_temp_c'],
      ),
      weatherHumidity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weather_humidity'],
      ),
      weatherDewPointC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weather_dew_point_c'],
      ),
      weatherAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}weather_at'],
      ),
    );
  }

  @override
  $MoistureReadingsTable createAlias(String alias) {
    return $MoistureReadingsTable(attachedDatabase, alias);
  }
}

class MoistureReading extends DataClass implements Insertable<MoistureReading> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String jobId;
  final String? roomName;
  final String? spot;
  final String? material;
  final double value;
  final String unit;
  final double? dryTarget;
  final String? notes;
  final DateTime takenAt;
  final String? takenBy;
  final double? weatherTempC;
  final double? weatherHumidity;
  final double? weatherDewPointC;
  final DateTime? weatherAt;
  const MoistureReading({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.jobId,
    this.roomName,
    this.spot,
    this.material,
    required this.value,
    required this.unit,
    this.dryTarget,
    this.notes,
    required this.takenAt,
    this.takenBy,
    this.weatherTempC,
    this.weatherHumidity,
    this.weatherDewPointC,
    this.weatherAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['job_id'] = Variable<String>(jobId);
    if (!nullToAbsent || roomName != null) {
      map['room_name'] = Variable<String>(roomName);
    }
    if (!nullToAbsent || spot != null) {
      map['spot'] = Variable<String>(spot);
    }
    if (!nullToAbsent || material != null) {
      map['material'] = Variable<String>(material);
    }
    map['value'] = Variable<double>(value);
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || dryTarget != null) {
      map['dry_target'] = Variable<double>(dryTarget);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['taken_at'] = Variable<DateTime>(takenAt);
    if (!nullToAbsent || takenBy != null) {
      map['taken_by'] = Variable<String>(takenBy);
    }
    if (!nullToAbsent || weatherTempC != null) {
      map['weather_temp_c'] = Variable<double>(weatherTempC);
    }
    if (!nullToAbsent || weatherHumidity != null) {
      map['weather_humidity'] = Variable<double>(weatherHumidity);
    }
    if (!nullToAbsent || weatherDewPointC != null) {
      map['weather_dew_point_c'] = Variable<double>(weatherDewPointC);
    }
    if (!nullToAbsent || weatherAt != null) {
      map['weather_at'] = Variable<DateTime>(weatherAt);
    }
    return map;
  }

  MoistureReadingsCompanion toCompanion(bool nullToAbsent) {
    return MoistureReadingsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      jobId: Value(jobId),
      roomName: roomName == null && nullToAbsent
          ? const Value.absent()
          : Value(roomName),
      spot: spot == null && nullToAbsent ? const Value.absent() : Value(spot),
      material: material == null && nullToAbsent
          ? const Value.absent()
          : Value(material),
      value: Value(value),
      unit: Value(unit),
      dryTarget: dryTarget == null && nullToAbsent
          ? const Value.absent()
          : Value(dryTarget),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      takenAt: Value(takenAt),
      takenBy: takenBy == null && nullToAbsent
          ? const Value.absent()
          : Value(takenBy),
      weatherTempC: weatherTempC == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherTempC),
      weatherHumidity: weatherHumidity == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherHumidity),
      weatherDewPointC: weatherDewPointC == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherDewPointC),
      weatherAt: weatherAt == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherAt),
    );
  }

  factory MoistureReading.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoistureReading(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      jobId: serializer.fromJson<String>(json['jobId']),
      roomName: serializer.fromJson<String?>(json['roomName']),
      spot: serializer.fromJson<String?>(json['spot']),
      material: serializer.fromJson<String?>(json['material']),
      value: serializer.fromJson<double>(json['value']),
      unit: serializer.fromJson<String>(json['unit']),
      dryTarget: serializer.fromJson<double?>(json['dryTarget']),
      notes: serializer.fromJson<String?>(json['notes']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      takenBy: serializer.fromJson<String?>(json['takenBy']),
      weatherTempC: serializer.fromJson<double?>(json['weatherTempC']),
      weatherHumidity: serializer.fromJson<double?>(json['weatherHumidity']),
      weatherDewPointC: serializer.fromJson<double?>(json['weatherDewPointC']),
      weatherAt: serializer.fromJson<DateTime?>(json['weatherAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'jobId': serializer.toJson<String>(jobId),
      'roomName': serializer.toJson<String?>(roomName),
      'spot': serializer.toJson<String?>(spot),
      'material': serializer.toJson<String?>(material),
      'value': serializer.toJson<double>(value),
      'unit': serializer.toJson<String>(unit),
      'dryTarget': serializer.toJson<double?>(dryTarget),
      'notes': serializer.toJson<String?>(notes),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'takenBy': serializer.toJson<String?>(takenBy),
      'weatherTempC': serializer.toJson<double?>(weatherTempC),
      'weatherHumidity': serializer.toJson<double?>(weatherHumidity),
      'weatherDewPointC': serializer.toJson<double?>(weatherDewPointC),
      'weatherAt': serializer.toJson<DateTime?>(weatherAt),
    };
  }

  MoistureReading copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? jobId,
    Value<String?> roomName = const Value.absent(),
    Value<String?> spot = const Value.absent(),
    Value<String?> material = const Value.absent(),
    double? value,
    String? unit,
    Value<double?> dryTarget = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? takenAt,
    Value<String?> takenBy = const Value.absent(),
    Value<double?> weatherTempC = const Value.absent(),
    Value<double?> weatherHumidity = const Value.absent(),
    Value<double?> weatherDewPointC = const Value.absent(),
    Value<DateTime?> weatherAt = const Value.absent(),
  }) => MoistureReading(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    jobId: jobId ?? this.jobId,
    roomName: roomName.present ? roomName.value : this.roomName,
    spot: spot.present ? spot.value : this.spot,
    material: material.present ? material.value : this.material,
    value: value ?? this.value,
    unit: unit ?? this.unit,
    dryTarget: dryTarget.present ? dryTarget.value : this.dryTarget,
    notes: notes.present ? notes.value : this.notes,
    takenAt: takenAt ?? this.takenAt,
    takenBy: takenBy.present ? takenBy.value : this.takenBy,
    weatherTempC: weatherTempC.present ? weatherTempC.value : this.weatherTempC,
    weatherHumidity: weatherHumidity.present
        ? weatherHumidity.value
        : this.weatherHumidity,
    weatherDewPointC: weatherDewPointC.present
        ? weatherDewPointC.value
        : this.weatherDewPointC,
    weatherAt: weatherAt.present ? weatherAt.value : this.weatherAt,
  );
  MoistureReading copyWithCompanion(MoistureReadingsCompanion data) {
    return MoistureReading(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      roomName: data.roomName.present ? data.roomName.value : this.roomName,
      spot: data.spot.present ? data.spot.value : this.spot,
      material: data.material.present ? data.material.value : this.material,
      value: data.value.present ? data.value.value : this.value,
      unit: data.unit.present ? data.unit.value : this.unit,
      dryTarget: data.dryTarget.present ? data.dryTarget.value : this.dryTarget,
      notes: data.notes.present ? data.notes.value : this.notes,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      takenBy: data.takenBy.present ? data.takenBy.value : this.takenBy,
      weatherTempC: data.weatherTempC.present
          ? data.weatherTempC.value
          : this.weatherTempC,
      weatherHumidity: data.weatherHumidity.present
          ? data.weatherHumidity.value
          : this.weatherHumidity,
      weatherDewPointC: data.weatherDewPointC.present
          ? data.weatherDewPointC.value
          : this.weatherDewPointC,
      weatherAt: data.weatherAt.present ? data.weatherAt.value : this.weatherAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoistureReading(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('roomName: $roomName, ')
          ..write('spot: $spot, ')
          ..write('material: $material, ')
          ..write('value: $value, ')
          ..write('unit: $unit, ')
          ..write('dryTarget: $dryTarget, ')
          ..write('notes: $notes, ')
          ..write('takenAt: $takenAt, ')
          ..write('takenBy: $takenBy, ')
          ..write('weatherTempC: $weatherTempC, ')
          ..write('weatherHumidity: $weatherHumidity, ')
          ..write('weatherDewPointC: $weatherDewPointC, ')
          ..write('weatherAt: $weatherAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    jobId,
    roomName,
    spot,
    material,
    value,
    unit,
    dryTarget,
    notes,
    takenAt,
    takenBy,
    weatherTempC,
    weatherHumidity,
    weatherDewPointC,
    weatherAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoistureReading &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.jobId == this.jobId &&
          other.roomName == this.roomName &&
          other.spot == this.spot &&
          other.material == this.material &&
          other.value == this.value &&
          other.unit == this.unit &&
          other.dryTarget == this.dryTarget &&
          other.notes == this.notes &&
          other.takenAt == this.takenAt &&
          other.takenBy == this.takenBy &&
          other.weatherTempC == this.weatherTempC &&
          other.weatherHumidity == this.weatherHumidity &&
          other.weatherDewPointC == this.weatherDewPointC &&
          other.weatherAt == this.weatherAt);
}

class MoistureReadingsCompanion extends UpdateCompanion<MoistureReading> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> jobId;
  final Value<String?> roomName;
  final Value<String?> spot;
  final Value<String?> material;
  final Value<double> value;
  final Value<String> unit;
  final Value<double?> dryTarget;
  final Value<String?> notes;
  final Value<DateTime> takenAt;
  final Value<String?> takenBy;
  final Value<double?> weatherTempC;
  final Value<double?> weatherHumidity;
  final Value<double?> weatherDewPointC;
  final Value<DateTime?> weatherAt;
  final Value<int> rowid;
  const MoistureReadingsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.jobId = const Value.absent(),
    this.roomName = const Value.absent(),
    this.spot = const Value.absent(),
    this.material = const Value.absent(),
    this.value = const Value.absent(),
    this.unit = const Value.absent(),
    this.dryTarget = const Value.absent(),
    this.notes = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.takenBy = const Value.absent(),
    this.weatherTempC = const Value.absent(),
    this.weatherHumidity = const Value.absent(),
    this.weatherDewPointC = const Value.absent(),
    this.weatherAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MoistureReadingsCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String jobId,
    this.roomName = const Value.absent(),
    this.spot = const Value.absent(),
    this.material = const Value.absent(),
    required double value,
    this.unit = const Value.absent(),
    this.dryTarget = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime takenAt,
    this.takenBy = const Value.absent(),
    this.weatherTempC = const Value.absent(),
    this.weatherHumidity = const Value.absent(),
    this.weatherDewPointC = const Value.absent(),
    this.weatherAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       jobId = Value(jobId),
       value = Value(value),
       takenAt = Value(takenAt);
  static Insertable<MoistureReading> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? jobId,
    Expression<String>? roomName,
    Expression<String>? spot,
    Expression<String>? material,
    Expression<double>? value,
    Expression<String>? unit,
    Expression<double>? dryTarget,
    Expression<String>? notes,
    Expression<DateTime>? takenAt,
    Expression<String>? takenBy,
    Expression<double>? weatherTempC,
    Expression<double>? weatherHumidity,
    Expression<double>? weatherDewPointC,
    Expression<DateTime>? weatherAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (jobId != null) 'job_id': jobId,
      if (roomName != null) 'room_name': roomName,
      if (spot != null) 'spot': spot,
      if (material != null) 'material': material,
      if (value != null) 'value': value,
      if (unit != null) 'unit': unit,
      if (dryTarget != null) 'dry_target': dryTarget,
      if (notes != null) 'notes': notes,
      if (takenAt != null) 'taken_at': takenAt,
      if (takenBy != null) 'taken_by': takenBy,
      if (weatherTempC != null) 'weather_temp_c': weatherTempC,
      if (weatherHumidity != null) 'weather_humidity': weatherHumidity,
      if (weatherDewPointC != null) 'weather_dew_point_c': weatherDewPointC,
      if (weatherAt != null) 'weather_at': weatherAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MoistureReadingsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? jobId,
    Value<String?>? roomName,
    Value<String?>? spot,
    Value<String?>? material,
    Value<double>? value,
    Value<String>? unit,
    Value<double?>? dryTarget,
    Value<String?>? notes,
    Value<DateTime>? takenAt,
    Value<String?>? takenBy,
    Value<double?>? weatherTempC,
    Value<double?>? weatherHumidity,
    Value<double?>? weatherDewPointC,
    Value<DateTime?>? weatherAt,
    Value<int>? rowid,
  }) {
    return MoistureReadingsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      jobId: jobId ?? this.jobId,
      roomName: roomName ?? this.roomName,
      spot: spot ?? this.spot,
      material: material ?? this.material,
      value: value ?? this.value,
      unit: unit ?? this.unit,
      dryTarget: dryTarget ?? this.dryTarget,
      notes: notes ?? this.notes,
      takenAt: takenAt ?? this.takenAt,
      takenBy: takenBy ?? this.takenBy,
      weatherTempC: weatherTempC ?? this.weatherTempC,
      weatherHumidity: weatherHumidity ?? this.weatherHumidity,
      weatherDewPointC: weatherDewPointC ?? this.weatherDewPointC,
      weatherAt: weatherAt ?? this.weatherAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (roomName.present) {
      map['room_name'] = Variable<String>(roomName.value);
    }
    if (spot.present) {
      map['spot'] = Variable<String>(spot.value);
    }
    if (material.present) {
      map['material'] = Variable<String>(material.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (dryTarget.present) {
      map['dry_target'] = Variable<double>(dryTarget.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (takenBy.present) {
      map['taken_by'] = Variable<String>(takenBy.value);
    }
    if (weatherTempC.present) {
      map['weather_temp_c'] = Variable<double>(weatherTempC.value);
    }
    if (weatherHumidity.present) {
      map['weather_humidity'] = Variable<double>(weatherHumidity.value);
    }
    if (weatherDewPointC.present) {
      map['weather_dew_point_c'] = Variable<double>(weatherDewPointC.value);
    }
    if (weatherAt.present) {
      map['weather_at'] = Variable<DateTime>(weatherAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoistureReadingsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('jobId: $jobId, ')
          ..write('roomName: $roomName, ')
          ..write('spot: $spot, ')
          ..write('material: $material, ')
          ..write('value: $value, ')
          ..write('unit: $unit, ')
          ..write('dryTarget: $dryTarget, ')
          ..write('notes: $notes, ')
          ..write('takenAt: $takenAt, ')
          ..write('takenBy: $takenBy, ')
          ..write('weatherTempC: $weatherTempC, ')
          ..write('weatherHumidity: $weatherHumidity, ')
          ..write('weatherDewPointC: $weatherDewPointC, ')
          ..write('weatherAt: $weatherAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $JobsTable jobs = $JobsTable(this);
  late final $RoomsTable rooms = $RoomsTable(this);
  late final $PhotosTable photos = $PhotosTable(this);
  late final $ChecklistItemsTable checklistItems = $ChecklistItemsTable(this);
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  late final $JobAssignmentsTable jobAssignments = $JobAssignmentsTable(this);
  late final $AffectedItemsTable affectedItems = $AffectedItemsTable(this);
  late final $CustomerSelectionsTable customerSelections =
      $CustomerSelectionsTable(this);
  late final $TimeEntriesTable timeEntries = $TimeEntriesTable(this);
  late final $EquipmentLogsTable equipmentLogs = $EquipmentLogsTable(this);
  late final $SignaturesTable signatures = $SignaturesTable(this);
  late final $MoistureReadingsTable moistureReadings = $MoistureReadingsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    jobs,
    rooms,
    photos,
    checklistItems,
    syncQueue,
    jobAssignments,
    affectedItems,
    customerSelections,
    timeEntries,
    equipmentLogs,
    signatures,
    moistureReadings,
  ];
}

typedef $$JobsTableCreateCompanionBuilder = JobsCompanion Function({
  required String id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<String?> claimNumber,
  required String clientName,
  Value<String?> clientPhone,
  required String propertyAddress,
  required String lossType,
  Value<String> jobCategory,
  Value<String> priority,
  Value<String> status,
  Value<DateTime?> startAt,
  Value<DateTime?> endAt,
  Value<String?> branch,
  Value<String?> insuranceCarrier,
  Value<String?> adjusterName,
  Value<String?> crewLeadId,
  Value<bool> pinnedOffline,
  Value<String?> notes,
  Value<String?> addressesJson,
  Value<double?> weatherTempC,
  Value<double?> weatherHumidity,
  Value<double?> weatherDewPointC,
  Value<DateTime?> weatherAt,
  Value<String?> weatherPlace,
  Value<String?> consentName,
  Value<String?> consentBy,
  Value<DateTime?> consentAt,
  Value<int> rowid,
});
typedef $$JobsTableUpdateCompanionBuilder = JobsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<String?> claimNumber,
  Value<String> clientName,
  Value<String?> clientPhone,
  Value<String> propertyAddress,
  Value<String> lossType,
  Value<String> jobCategory,
  Value<String> priority,
  Value<String> status,
  Value<DateTime?> startAt,
  Value<DateTime?> endAt,
  Value<String?> branch,
  Value<String?> insuranceCarrier,
  Value<String?> adjusterName,
  Value<String?> crewLeadId,
  Value<bool> pinnedOffline,
  Value<String?> notes,
  Value<String?> addressesJson,
  Value<double?> weatherTempC,
  Value<double?> weatherHumidity,
  Value<double?> weatherDewPointC,
  Value<DateTime?> weatherAt,
  Value<String?> weatherPlace,
  Value<String?> consentName,
  Value<String?> consentBy,
  Value<DateTime?> consentAt,
  Value<int> rowid,
});

final class $$JobsTableReferences
    extends BaseReferences<_$AppDatabase, $JobsTable, Job> {
  $$JobsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RoomsTable, List<Room>> _roomsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.rooms,
    aliasName: 'jobs__id__rooms__job_id',
  );

  $$RoomsTableProcessedTableManager get roomsRefs {
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.jobId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_roomsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PhotosTable, List<Photo>> _photosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.photos,
    aliasName: 'jobs__id__photos__job_id',
  );

  $$PhotosTableProcessedTableManager get photosRefs {
    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.jobId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_photosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChecklistItemsTable, List<ChecklistItem>>
  _checklistItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.checklistItems,
    aliasName: 'jobs__id__checklist_items__job_id',
  );

  $$ChecklistItemsTableProcessedTableManager get checklistItemsRefs {
    final manager = $$ChecklistItemsTableTableManager(
      $_db,
      $_db.checklistItems,
    ).filter((f) => f.jobId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_checklistItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$JobAssignmentsTable, List<JobAssignment>>
  _jobAssignmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.jobAssignments,
    aliasName: 'jobs__id__job_assignments__job_id',
  );

  $$JobAssignmentsTableProcessedTableManager get jobAssignmentsRefs {
    final manager = $$JobAssignmentsTableTableManager(
      $_db,
      $_db.jobAssignments,
    ).filter((f) => f.jobId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_jobAssignmentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AffectedItemsTable, List<AffectedItem>>
  _affectedItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.affectedItems,
    aliasName: 'jobs__id__affected_items__job_id',
  );

  $$AffectedItemsTableProcessedTableManager get affectedItemsRefs {
    final manager = $$AffectedItemsTableTableManager(
      $_db,
      $_db.affectedItems,
    ).filter((f) => f.jobId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_affectedItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CustomerSelectionsTable, List<CustomerSelection>>
  _customerSelectionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.customerSelections,
        aliasName: 'jobs__id__customer_selections__job_id',
      );

  $$CustomerSelectionsTableProcessedTableManager get customerSelectionsRefs {
    final manager = $$CustomerSelectionsTableTableManager(
      $_db,
      $_db.customerSelections,
    ).filter((f) => f.jobId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customerSelectionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EquipmentLogsTable, List<EquipmentLog>>
  _equipmentLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.equipmentLogs,
    aliasName: 'jobs__id__equipment_logs__job_id',
  );

  $$EquipmentLogsTableProcessedTableManager get equipmentLogsRefs {
    final manager = $$EquipmentLogsTableTableManager(
      $_db,
      $_db.equipmentLogs,
    ).filter((f) => f.jobId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_equipmentLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SignaturesTable, List<Signature>>
  _signaturesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.signatures,
    aliasName: 'jobs__id__signatures__job_id',
  );

  $$SignaturesTableProcessedTableManager get signaturesRefs {
    final manager = $$SignaturesTableTableManager(
      $_db,
      $_db.signatures,
    ).filter((f) => f.jobId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_signaturesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MoistureReadingsTable, List<MoistureReading>>
  _moistureReadingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.moistureReadings,
    aliasName: 'jobs__id__moisture_readings__job_id',
  );

  $$MoistureReadingsTableProcessedTableManager get moistureReadingsRefs {
    final manager = $$MoistureReadingsTableTableManager(
      $_db,
      $_db.moistureReadings,
    ).filter((f) => f.jobId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _moistureReadingsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$JobsTableFilterComposer extends Composer<_$AppDatabase, $JobsTable> {
  $$JobsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get claimNumber => $composableBuilder(
    column: $table.claimNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientName => $composableBuilder(
    column: $table.clientName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientPhone => $composableBuilder(
    column: $table.clientPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get propertyAddress => $composableBuilder(
    column: $table.propertyAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lossType => $composableBuilder(
    column: $table.lossType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jobCategory => $composableBuilder(
    column: $table.jobCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get insuranceCarrier => $composableBuilder(
    column: $table.insuranceCarrier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get adjusterName => $composableBuilder(
    column: $table.adjusterName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get crewLeadId => $composableBuilder(
    column: $table.crewLeadId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pinnedOffline => $composableBuilder(
    column: $table.pinnedOffline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressesJson => $composableBuilder(
    column: $table.addressesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weatherTempC => $composableBuilder(
    column: $table.weatherTempC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weatherHumidity => $composableBuilder(
    column: $table.weatherHumidity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weatherDewPointC => $composableBuilder(
    column: $table.weatherDewPointC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get weatherAt => $composableBuilder(
    column: $table.weatherAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weatherPlace => $composableBuilder(
    column: $table.weatherPlace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consentName => $composableBuilder(
    column: $table.consentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consentBy => $composableBuilder(
    column: $table.consentBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get consentAt => $composableBuilder(
    column: $table.consentAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> roomsRefs(
    Expression<bool> Function($$RoomsTableFilterComposer f) f,
  ) {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> photosRefs(
    Expression<bool> Function($$PhotosTableFilterComposer f) f,
  ) {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> checklistItemsRefs(
    Expression<bool> Function($$ChecklistItemsTableFilterComposer f) f,
  ) {
    final $$ChecklistItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.checklistItems,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChecklistItemsTableFilterComposer(
            $db: $db,
            $table: $db.checklistItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> jobAssignmentsRefs(
    Expression<bool> Function($$JobAssignmentsTableFilterComposer f) f,
  ) {
    final $$JobAssignmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.jobAssignments,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobAssignmentsTableFilterComposer(
            $db: $db,
            $table: $db.jobAssignments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> affectedItemsRefs(
    Expression<bool> Function($$AffectedItemsTableFilterComposer f) f,
  ) {
    final $$AffectedItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.affectedItems,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AffectedItemsTableFilterComposer(
            $db: $db,
            $table: $db.affectedItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> customerSelectionsRefs(
    Expression<bool> Function($$CustomerSelectionsTableFilterComposer f) f,
  ) {
    final $$CustomerSelectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customerSelections,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomerSelectionsTableFilterComposer(
            $db: $db,
            $table: $db.customerSelections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> equipmentLogsRefs(
    Expression<bool> Function($$EquipmentLogsTableFilterComposer f) f,
  ) {
    final $$EquipmentLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.equipmentLogs,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquipmentLogsTableFilterComposer(
            $db: $db,
            $table: $db.equipmentLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> signaturesRefs(
    Expression<bool> Function($$SignaturesTableFilterComposer f) f,
  ) {
    final $$SignaturesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.signatures,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SignaturesTableFilterComposer(
            $db: $db,
            $table: $db.signatures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> moistureReadingsRefs(
    Expression<bool> Function($$MoistureReadingsTableFilterComposer f) f,
  ) {
    final $$MoistureReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.moistureReadings,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MoistureReadingsTableFilterComposer(
            $db: $db,
            $table: $db.moistureReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JobsTableOrderingComposer extends Composer<_$AppDatabase, $JobsTable> {
  $$JobsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get claimNumber => $composableBuilder(
    column: $table.claimNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientName => $composableBuilder(
    column: $table.clientName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientPhone => $composableBuilder(
    column: $table.clientPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get propertyAddress => $composableBuilder(
    column: $table.propertyAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lossType => $composableBuilder(
    column: $table.lossType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jobCategory => $composableBuilder(
    column: $table.jobCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get insuranceCarrier => $composableBuilder(
    column: $table.insuranceCarrier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get adjusterName => $composableBuilder(
    column: $table.adjusterName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get crewLeadId => $composableBuilder(
    column: $table.crewLeadId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pinnedOffline => $composableBuilder(
    column: $table.pinnedOffline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressesJson => $composableBuilder(
    column: $table.addressesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weatherTempC => $composableBuilder(
    column: $table.weatherTempC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weatherHumidity => $composableBuilder(
    column: $table.weatherHumidity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weatherDewPointC => $composableBuilder(
    column: $table.weatherDewPointC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get weatherAt => $composableBuilder(
    column: $table.weatherAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weatherPlace => $composableBuilder(
    column: $table.weatherPlace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consentName => $composableBuilder(
    column: $table.consentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consentBy => $composableBuilder(
    column: $table.consentBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get consentAt => $composableBuilder(
    column: $table.consentAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JobsTableAnnotationComposer
    extends Composer<_$AppDatabase, $JobsTable> {
  $$JobsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get claimNumber => $composableBuilder(
    column: $table.claimNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientName => $composableBuilder(
    column: $table.clientName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientPhone => $composableBuilder(
    column: $table.clientPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get propertyAddress => $composableBuilder(
    column: $table.propertyAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lossType =>
      $composableBuilder(column: $table.lossType, builder: (column) => column);

  GeneratedColumn<String> get jobCategory => $composableBuilder(
    column: $table.jobCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<String> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get insuranceCarrier => $composableBuilder(
    column: $table.insuranceCarrier,
    builder: (column) => column,
  );

  GeneratedColumn<String> get adjusterName => $composableBuilder(
    column: $table.adjusterName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get crewLeadId => $composableBuilder(
    column: $table.crewLeadId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pinnedOffline => $composableBuilder(
    column: $table.pinnedOffline,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get addressesJson => $composableBuilder(
    column: $table.addressesJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weatherTempC => $composableBuilder(
    column: $table.weatherTempC,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weatherHumidity => $composableBuilder(
    column: $table.weatherHumidity,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weatherDewPointC => $composableBuilder(
    column: $table.weatherDewPointC,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get weatherAt =>
      $composableBuilder(column: $table.weatherAt, builder: (column) => column);

  GeneratedColumn<String> get weatherPlace => $composableBuilder(
    column: $table.weatherPlace,
    builder: (column) => column,
  );

  GeneratedColumn<String> get consentName => $composableBuilder(
    column: $table.consentName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get consentBy =>
      $composableBuilder(column: $table.consentBy, builder: (column) => column);

  GeneratedColumn<DateTime> get consentAt =>
      $composableBuilder(column: $table.consentAt, builder: (column) => column);

  Expression<T> roomsRefs<T extends Object>(
    Expression<T> Function($$RoomsTableAnnotationComposer a) f,
  ) {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> photosRefs<T extends Object>(
    Expression<T> Function($$PhotosTableAnnotationComposer a) f,
  ) {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> checklistItemsRefs<T extends Object>(
    Expression<T> Function($$ChecklistItemsTableAnnotationComposer a) f,
  ) {
    final $$ChecklistItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.checklistItems,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChecklistItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.checklistItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> jobAssignmentsRefs<T extends Object>(
    Expression<T> Function($$JobAssignmentsTableAnnotationComposer a) f,
  ) {
    final $$JobAssignmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.jobAssignments,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobAssignmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.jobAssignments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> affectedItemsRefs<T extends Object>(
    Expression<T> Function($$AffectedItemsTableAnnotationComposer a) f,
  ) {
    final $$AffectedItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.affectedItems,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AffectedItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.affectedItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> customerSelectionsRefs<T extends Object>(
    Expression<T> Function($$CustomerSelectionsTableAnnotationComposer a) f,
  ) {
    final $$CustomerSelectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customerSelections,
          getReferencedColumn: (t) => t.jobId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerSelectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.customerSelections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> equipmentLogsRefs<T extends Object>(
    Expression<T> Function($$EquipmentLogsTableAnnotationComposer a) f,
  ) {
    final $$EquipmentLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.equipmentLogs,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquipmentLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.equipmentLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> signaturesRefs<T extends Object>(
    Expression<T> Function($$SignaturesTableAnnotationComposer a) f,
  ) {
    final $$SignaturesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.signatures,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SignaturesTableAnnotationComposer(
            $db: $db,
            $table: $db.signatures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> moistureReadingsRefs<T extends Object>(
    Expression<T> Function($$MoistureReadingsTableAnnotationComposer a) f,
  ) {
    final $$MoistureReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.moistureReadings,
      getReferencedColumn: (t) => t.jobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MoistureReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.moistureReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JobsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JobsTable,
          Job,
          $$JobsTableFilterComposer,
          $$JobsTableOrderingComposer,
          $$JobsTableAnnotationComposer,
          $$JobsTableCreateCompanionBuilder,
          $$JobsTableUpdateCompanionBuilder,
          (Job, $$JobsTableReferences),
          Job,
          PrefetchHooks Function({
            bool roomsRefs,
            bool photosRefs,
            bool checklistItemsRefs,
            bool jobAssignmentsRefs,
            bool affectedItemsRefs,
            bool customerSelectionsRefs,
            bool equipmentLogsRefs,
            bool signaturesRefs,
            bool moistureReadingsRefs,
          })
        > {
  $$JobsTableTableManager(_$AppDatabase db, $JobsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JobsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JobsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JobsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String?> claimNumber = const Value.absent(),
                Value<String> clientName = const Value.absent(),
                Value<String?> clientPhone = const Value.absent(),
                Value<String> propertyAddress = const Value.absent(),
                Value<String> lossType = const Value.absent(),
                Value<String> jobCategory = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> startAt = const Value.absent(),
                Value<DateTime?> endAt = const Value.absent(),
                Value<String?> branch = const Value.absent(),
                Value<String?> insuranceCarrier = const Value.absent(),
                Value<String?> adjusterName = const Value.absent(),
                Value<String?> crewLeadId = const Value.absent(),
                Value<bool> pinnedOffline = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> addressesJson = const Value.absent(),
                Value<double?> weatherTempC = const Value.absent(),
                Value<double?> weatherHumidity = const Value.absent(),
                Value<double?> weatherDewPointC = const Value.absent(),
                Value<DateTime?> weatherAt = const Value.absent(),
                Value<String?> weatherPlace = const Value.absent(),
                Value<String?> consentName = const Value.absent(),
                Value<String?> consentBy = const Value.absent(),
                Value<DateTime?> consentAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JobsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                claimNumber: claimNumber,
                clientName: clientName,
                clientPhone: clientPhone,
                propertyAddress: propertyAddress,
                lossType: lossType,
                jobCategory: jobCategory,
                priority: priority,
                status: status,
                startAt: startAt,
                endAt: endAt,
                branch: branch,
                insuranceCarrier: insuranceCarrier,
                adjusterName: adjusterName,
                crewLeadId: crewLeadId,
                pinnedOffline: pinnedOffline,
                notes: notes,
                addressesJson: addressesJson,
                weatherTempC: weatherTempC,
                weatherHumidity: weatherHumidity,
                weatherDewPointC: weatherDewPointC,
                weatherAt: weatherAt,
                weatherPlace: weatherPlace,
                consentName: consentName,
                consentBy: consentBy,
                consentAt: consentAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String?> claimNumber = const Value.absent(),
                required String clientName,
                Value<String?> clientPhone = const Value.absent(),
                required String propertyAddress,
                required String lossType,
                Value<String> jobCategory = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> startAt = const Value.absent(),
                Value<DateTime?> endAt = const Value.absent(),
                Value<String?> branch = const Value.absent(),
                Value<String?> insuranceCarrier = const Value.absent(),
                Value<String?> adjusterName = const Value.absent(),
                Value<String?> crewLeadId = const Value.absent(),
                Value<bool> pinnedOffline = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> addressesJson = const Value.absent(),
                Value<double?> weatherTempC = const Value.absent(),
                Value<double?> weatherHumidity = const Value.absent(),
                Value<double?> weatherDewPointC = const Value.absent(),
                Value<DateTime?> weatherAt = const Value.absent(),
                Value<String?> weatherPlace = const Value.absent(),
                Value<String?> consentName = const Value.absent(),
                Value<String?> consentBy = const Value.absent(),
                Value<DateTime?> consentAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JobsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                claimNumber: claimNumber,
                clientName: clientName,
                clientPhone: clientPhone,
                propertyAddress: propertyAddress,
                lossType: lossType,
                jobCategory: jobCategory,
                priority: priority,
                status: status,
                startAt: startAt,
                endAt: endAt,
                branch: branch,
                insuranceCarrier: insuranceCarrier,
                adjusterName: adjusterName,
                crewLeadId: crewLeadId,
                pinnedOffline: pinnedOffline,
                notes: notes,
                addressesJson: addressesJson,
                weatherTempC: weatherTempC,
                weatherHumidity: weatherHumidity,
                weatherDewPointC: weatherDewPointC,
                weatherAt: weatherAt,
                weatherPlace: weatherPlace,
                consentName: consentName,
                consentBy: consentBy,
                consentAt: consentAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JobsTable, Job>(table),
                  $$JobsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                roomsRefs = false,
                photosRefs = false,
                checklistItemsRefs = false,
                jobAssignmentsRefs = false,
                affectedItemsRefs = false,
                customerSelectionsRefs = false,
                equipmentLogsRefs = false,
                signaturesRefs = false,
                moistureReadingsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (roomsRefs) db.rooms,
                    if (photosRefs) db.photos,
                    if (checklistItemsRefs) db.checklistItems,
                    if (jobAssignmentsRefs) db.jobAssignments,
                    if (affectedItemsRefs) db.affectedItems,
                    if (customerSelectionsRefs) db.customerSelections,
                    if (equipmentLogsRefs) db.equipmentLogs,
                    if (signaturesRefs) db.signatures,
                    if (moistureReadingsRefs) db.moistureReadings,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (roomsRefs)
                        await $_getPrefetchedDataByColumns<
                          Job,
                          $JobsTable,
                          Room,
                          $RoomsTable
                        >(
                          currentTable: table,
                          referencedTable: $$JobsTableReferences
                              ._roomsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$JobsTableReferences(db, table, p0).roomsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'job_id',
                          typedResults: items,
                        ),
                      if (photosRefs)
                        await $_getPrefetchedDataByColumns<
                          Job,
                          $JobsTable,
                          Photo,
                          $PhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$JobsTableReferences
                              ._photosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$JobsTableReferences(db, table, p0).photosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'job_id',
                          typedResults: items,
                        ),
                      if (checklistItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Job,
                          $JobsTable,
                          ChecklistItem,
                          $ChecklistItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$JobsTableReferences
                              ._checklistItemsRefsTable(db),
                          managerFromTypedResult: (p0) => $$JobsTableReferences(
                            db,
                            table,
                            p0,
                          ).checklistItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'job_id',
                          typedResults: items,
                        ),
                      if (jobAssignmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Job,
                          $JobsTable,
                          JobAssignment,
                          $JobAssignmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$JobsTableReferences
                              ._jobAssignmentsRefsTable(db),
                          managerFromTypedResult: (p0) => $$JobsTableReferences(
                            db,
                            table,
                            p0,
                          ).jobAssignmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'job_id',
                          typedResults: items,
                        ),
                      if (affectedItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Job,
                          $JobsTable,
                          AffectedItem,
                          $AffectedItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$JobsTableReferences
                              ._affectedItemsRefsTable(db),
                          managerFromTypedResult: (p0) => $$JobsTableReferences(
                            db,
                            table,
                            p0,
                          ).affectedItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'job_id',
                          typedResults: items,
                        ),
                      if (customerSelectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Job,
                          $JobsTable,
                          CustomerSelection,
                          $CustomerSelectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$JobsTableReferences
                              ._customerSelectionsRefsTable(db),
                          managerFromTypedResult: (p0) => $$JobsTableReferences(
                            db,
                            table,
                            p0,
                          ).customerSelectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'job_id',
                          typedResults: items,
                        ),
                      if (equipmentLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          Job,
                          $JobsTable,
                          EquipmentLog,
                          $EquipmentLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$JobsTableReferences
                              ._equipmentLogsRefsTable(db),
                          managerFromTypedResult: (p0) => $$JobsTableReferences(
                            db,
                            table,
                            p0,
                          ).equipmentLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'job_id',
                          typedResults: items,
                        ),
                      if (signaturesRefs)
                        await $_getPrefetchedDataByColumns<
                          Job,
                          $JobsTable,
                          Signature,
                          $SignaturesTable
                        >(
                          currentTable: table,
                          referencedTable: $$JobsTableReferences
                              ._signaturesRefsTable(db),
                          managerFromTypedResult: (p0) => $$JobsTableReferences(
                            db,
                            table,
                            p0,
                          ).signaturesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'job_id',
                          typedResults: items,
                        ),
                      if (moistureReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          Job,
                          $JobsTable,
                          MoistureReading,
                          $MoistureReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$JobsTableReferences
                              ._moistureReadingsRefsTable(db),
                          managerFromTypedResult: (p0) => $$JobsTableReferences(
                            db,
                            table,
                            p0,
                          ).moistureReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'job_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$JobsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JobsTable,
      Job,
      $$JobsTableFilterComposer,
      $$JobsTableOrderingComposer,
      $$JobsTableAnnotationComposer,
      $$JobsTableCreateCompanionBuilder,
      $$JobsTableUpdateCompanionBuilder,
      (Job, $$JobsTableReferences),
      Job,
      PrefetchHooks Function({
        bool roomsRefs,
        bool photosRefs,
        bool checklistItemsRefs,
        bool jobAssignmentsRefs,
        bool affectedItemsRefs,
        bool customerSelectionsRefs,
        bool equipmentLogsRefs,
        bool signaturesRefs,
        bool moistureReadingsRefs,
      })
    >;
typedef $$RoomsTableCreateCompanionBuilder = RoomsCompanion Function({
  required String id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  required String jobId,
  required String name,
  Value<double?> lengthFt,
  Value<double?> widthFt,
  Value<double> heightFt,
  Value<int> doorCount,
  Value<int> windowCount,
  Value<double?> cutHeightFt,
  Value<String> scanSource,
  Value<String?> scanDataPath,
  Value<String?> usdzPath,
  Value<double?> floorAreaSqFt,
  Value<double?> wallAreaSqFt,
  Value<double?> perimeterFt,
  Value<String?> planJson,
  Value<String?> notes,
  Value<int> rowid,
});
typedef $$RoomsTableUpdateCompanionBuilder = RoomsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<String> jobId,
  Value<String> name,
  Value<double?> lengthFt,
  Value<double?> widthFt,
  Value<double> heightFt,
  Value<int> doorCount,
  Value<int> windowCount,
  Value<double?> cutHeightFt,
  Value<String> scanSource,
  Value<String?> scanDataPath,
  Value<String?> usdzPath,
  Value<double?> floorAreaSqFt,
  Value<double?> wallAreaSqFt,
  Value<double?> perimeterFt,
  Value<String?> planJson,
  Value<String?> notes,
  Value<int> rowid,
});

final class $$RoomsTableReferences
    extends BaseReferences<_$AppDatabase, $RoomsTable, Room> {
  $$RoomsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $JobsTable _jobIdTable(_$AppDatabase db) =>
      db.jobs.createAlias('rooms__job_id__jobs__id');

  $$JobsTableProcessedTableManager get jobId {
    final $_column = $_itemColumn<String>('job_id')!;

    final manager = $$JobsTableTableManager(
      $_db,
      $_db.jobs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_jobIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PhotosTable, List<Photo>> _photosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.photos,
    aliasName: 'rooms__id__photos__room_id',
  );

  $$PhotosTableProcessedTableManager get photosRefs {
    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_photosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RoomsTableFilterComposer extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lengthFt => $composableBuilder(
    column: $table.lengthFt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get widthFt => $composableBuilder(
    column: $table.widthFt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightFt => $composableBuilder(
    column: $table.heightFt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get doorCount => $composableBuilder(
    column: $table.doorCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get windowCount => $composableBuilder(
    column: $table.windowCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cutHeightFt => $composableBuilder(
    column: $table.cutHeightFt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scanSource => $composableBuilder(
    column: $table.scanSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scanDataPath => $composableBuilder(
    column: $table.scanDataPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get usdzPath => $composableBuilder(
    column: $table.usdzPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get floorAreaSqFt => $composableBuilder(
    column: $table.floorAreaSqFt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get wallAreaSqFt => $composableBuilder(
    column: $table.wallAreaSqFt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get perimeterFt => $composableBuilder(
    column: $table.perimeterFt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planJson => $composableBuilder(
    column: $table.planJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableFilterComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> photosRefs(
    Expression<bool> Function($$PhotosTableFilterComposer f) f,
  ) {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoomsTableOrderingComposer
    extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lengthFt => $composableBuilder(
    column: $table.lengthFt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get widthFt => $composableBuilder(
    column: $table.widthFt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightFt => $composableBuilder(
    column: $table.heightFt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get doorCount => $composableBuilder(
    column: $table.doorCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get windowCount => $composableBuilder(
    column: $table.windowCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cutHeightFt => $composableBuilder(
    column: $table.cutHeightFt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scanSource => $composableBuilder(
    column: $table.scanSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scanDataPath => $composableBuilder(
    column: $table.scanDataPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get usdzPath => $composableBuilder(
    column: $table.usdzPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get floorAreaSqFt => $composableBuilder(
    column: $table.floorAreaSqFt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get wallAreaSqFt => $composableBuilder(
    column: $table.wallAreaSqFt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get perimeterFt => $composableBuilder(
    column: $table.perimeterFt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planJson => $composableBuilder(
    column: $table.planJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableOrderingComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoomsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get lengthFt =>
      $composableBuilder(column: $table.lengthFt, builder: (column) => column);

  GeneratedColumn<double> get widthFt =>
      $composableBuilder(column: $table.widthFt, builder: (column) => column);

  GeneratedColumn<double> get heightFt =>
      $composableBuilder(column: $table.heightFt, builder: (column) => column);

  GeneratedColumn<int> get doorCount =>
      $composableBuilder(column: $table.doorCount, builder: (column) => column);

  GeneratedColumn<int> get windowCount => $composableBuilder(
    column: $table.windowCount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cutHeightFt => $composableBuilder(
    column: $table.cutHeightFt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scanSource => $composableBuilder(
    column: $table.scanSource,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scanDataPath => $composableBuilder(
    column: $table.scanDataPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get usdzPath =>
      $composableBuilder(column: $table.usdzPath, builder: (column) => column);

  GeneratedColumn<double> get floorAreaSqFt => $composableBuilder(
    column: $table.floorAreaSqFt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get wallAreaSqFt => $composableBuilder(
    column: $table.wallAreaSqFt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get perimeterFt => $composableBuilder(
    column: $table.perimeterFt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get planJson =>
      $composableBuilder(column: $table.planJson, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$JobsTableAnnotationComposer get jobId {
    final $$JobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableAnnotationComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> photosRefs<T extends Object>(
    Expression<T> Function($$PhotosTableAnnotationComposer a) f,
  ) {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoomsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoomsTable,
          Room,
          $$RoomsTableFilterComposer,
          $$RoomsTableOrderingComposer,
          $$RoomsTableAnnotationComposer,
          $$RoomsTableCreateCompanionBuilder,
          $$RoomsTableUpdateCompanionBuilder,
          (Room, $$RoomsTableReferences),
          Room,
          PrefetchHooks Function({bool jobId, bool photosRefs})
        > {
  $$RoomsTableTableManager(_$AppDatabase db, $RoomsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> jobId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double?> lengthFt = const Value.absent(),
                Value<double?> widthFt = const Value.absent(),
                Value<double> heightFt = const Value.absent(),
                Value<int> doorCount = const Value.absent(),
                Value<int> windowCount = const Value.absent(),
                Value<double?> cutHeightFt = const Value.absent(),
                Value<String> scanSource = const Value.absent(),
                Value<String?> scanDataPath = const Value.absent(),
                Value<String?> usdzPath = const Value.absent(),
                Value<double?> floorAreaSqFt = const Value.absent(),
                Value<double?> wallAreaSqFt = const Value.absent(),
                Value<double?> perimeterFt = const Value.absent(),
                Value<String?> planJson = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                name: name,
                lengthFt: lengthFt,
                widthFt: widthFt,
                heightFt: heightFt,
                doorCount: doorCount,
                windowCount: windowCount,
                cutHeightFt: cutHeightFt,
                scanSource: scanSource,
                scanDataPath: scanDataPath,
                usdzPath: usdzPath,
                floorAreaSqFt: floorAreaSqFt,
                wallAreaSqFt: wallAreaSqFt,
                perimeterFt: perimeterFt,
                planJson: planJson,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String jobId,
                required String name,
                Value<double?> lengthFt = const Value.absent(),
                Value<double?> widthFt = const Value.absent(),
                Value<double> heightFt = const Value.absent(),
                Value<int> doorCount = const Value.absent(),
                Value<int> windowCount = const Value.absent(),
                Value<double?> cutHeightFt = const Value.absent(),
                Value<String> scanSource = const Value.absent(),
                Value<String?> scanDataPath = const Value.absent(),
                Value<String?> usdzPath = const Value.absent(),
                Value<double?> floorAreaSqFt = const Value.absent(),
                Value<double?> wallAreaSqFt = const Value.absent(),
                Value<double?> perimeterFt = const Value.absent(),
                Value<String?> planJson = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                name: name,
                lengthFt: lengthFt,
                widthFt: widthFt,
                heightFt: heightFt,
                doorCount: doorCount,
                windowCount: windowCount,
                cutHeightFt: cutHeightFt,
                scanSource: scanSource,
                scanDataPath: scanDataPath,
                usdzPath: usdzPath,
                floorAreaSqFt: floorAreaSqFt,
                wallAreaSqFt: wallAreaSqFt,
                perimeterFt: perimeterFt,
                planJson: planJson,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoomsTable, Room>(table),
                  $$RoomsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({jobId = false, photosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (photosRefs) db.photos],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (jobId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.jobId,
                        referencedTable: $$RoomsTableReferences._jobIdTable(db),
                        referencedColumn: $$RoomsTableReferences
                            ._jobIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (photosRefs)
                    await $_getPrefetchedDataByColumns<
                      Room,
                      $RoomsTable,
                      Photo,
                      $PhotosTable
                    >(
                      currentTable: table,
                      referencedTable: $$RoomsTableReferences._photosRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$RoomsTableReferences(db, table, p0).photosRefs,
                      currentColumn: 'id',
                      referencedColumn: 'room_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RoomsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoomsTable,
      Room,
      $$RoomsTableFilterComposer,
      $$RoomsTableOrderingComposer,
      $$RoomsTableAnnotationComposer,
      $$RoomsTableCreateCompanionBuilder,
      $$RoomsTableUpdateCompanionBuilder,
      (Room, $$RoomsTableReferences),
      Room,
      PrefetchHooks Function({bool jobId, bool photosRefs})
    >;
typedef $$PhotosTableCreateCompanionBuilder = PhotosCompanion Function({
  required String id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  required String jobId,
  Value<String?> roomId,
  required String category,
  Value<String?> caption,
  required String localPath,
  Value<String?> remotePath,
  required DateTime takenAt,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String> uploadStatus,
  Value<String?> takenBy,
  Value<String?> roomName,
  Value<String?> itemId,
  Value<int> rowid,
});
typedef $$PhotosTableUpdateCompanionBuilder = PhotosCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<String> jobId,
  Value<String?> roomId,
  Value<String> category,
  Value<String?> caption,
  Value<String> localPath,
  Value<String?> remotePath,
  Value<DateTime> takenAt,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String> uploadStatus,
  Value<String?> takenBy,
  Value<String?> roomName,
  Value<String?> itemId,
  Value<int> rowid,
});

final class $$PhotosTableReferences
    extends BaseReferences<_$AppDatabase, $PhotosTable, Photo> {
  $$PhotosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $JobsTable _jobIdTable(_$AppDatabase db) =>
      db.jobs.createAlias('photos__job_id__jobs__id');

  $$JobsTableProcessedTableManager get jobId {
    final $_column = $_itemColumn<String>('job_id')!;

    final manager = $$JobsTableTableManager(
      $_db,
      $_db.jobs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_jobIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RoomsTable _roomIdTable(_$AppDatabase db) =>
      db.rooms.createAlias('photos__room_id__rooms__id');

  $$RoomsTableProcessedTableManager? get roomId {
    final $_column = $_itemColumn<String>('room_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ChecklistItemsTable, List<ChecklistItem>>
  _checklistItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.checklistItems,
    aliasName: 'photos__id__checklist_items__proof_photo_id',
  );

  $$ChecklistItemsTableProcessedTableManager get checklistItemsRefs {
    final manager = $$ChecklistItemsTableTableManager(
      $_db,
      $_db.checklistItems,
    ).filter((f) => f.proofPhotoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_checklistItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PhotosTableFilterComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get takenBy => $composableBuilder(
    column: $table.takenBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomName => $composableBuilder(
    column: $table.roomName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableFilterComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> checklistItemsRefs(
    Expression<bool> Function($$ChecklistItemsTableFilterComposer f) f,
  ) {
    final $$ChecklistItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.checklistItems,
      getReferencedColumn: (t) => t.proofPhotoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChecklistItemsTableFilterComposer(
            $db: $db,
            $table: $db.checklistItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get takenBy => $composableBuilder(
    column: $table.takenBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomName => $composableBuilder(
    column: $table.roomName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableOrderingComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get takenBy =>
      $composableBuilder(column: $table.takenBy, builder: (column) => column);

  GeneratedColumn<String> get roomName =>
      $composableBuilder(column: $table.roomName, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  $$JobsTableAnnotationComposer get jobId {
    final $$JobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableAnnotationComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> checklistItemsRefs<T extends Object>(
    Expression<T> Function($$ChecklistItemsTableAnnotationComposer a) f,
  ) {
    final $$ChecklistItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.checklistItems,
      getReferencedColumn: (t) => t.proofPhotoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChecklistItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.checklistItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhotosTable,
          Photo,
          $$PhotosTableFilterComposer,
          $$PhotosTableOrderingComposer,
          $$PhotosTableAnnotationComposer,
          $$PhotosTableCreateCompanionBuilder,
          $$PhotosTableUpdateCompanionBuilder,
          (Photo, $$PhotosTableReferences),
          Photo,
          PrefetchHooks Function({
            bool jobId,
            bool roomId,
            bool checklistItemsRefs,
          })
        > {
  $$PhotosTableTableManager(_$AppDatabase db, $PhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> jobId = const Value.absent(),
                Value<String?> roomId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> caption = const Value.absent(),
                Value<String> localPath = const Value.absent(),
                Value<String?> remotePath = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> uploadStatus = const Value.absent(),
                Value<String?> takenBy = const Value.absent(),
                Value<String?> roomName = const Value.absent(),
                Value<String?> itemId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                roomId: roomId,
                category: category,
                caption: caption,
                localPath: localPath,
                remotePath: remotePath,
                takenAt: takenAt,
                latitude: latitude,
                longitude: longitude,
                uploadStatus: uploadStatus,
                takenBy: takenBy,
                roomName: roomName,
                itemId: itemId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String jobId,
                Value<String?> roomId = const Value.absent(),
                required String category,
                Value<String?> caption = const Value.absent(),
                required String localPath,
                Value<String?> remotePath = const Value.absent(),
                required DateTime takenAt,
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> uploadStatus = const Value.absent(),
                Value<String?> takenBy = const Value.absent(),
                Value<String?> roomName = const Value.absent(),
                Value<String?> itemId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                roomId: roomId,
                category: category,
                caption: caption,
                localPath: localPath,
                remotePath: remotePath,
                takenAt: takenAt,
                latitude: latitude,
                longitude: longitude,
                uploadStatus: uploadStatus,
                takenBy: takenBy,
                roomName: roomName,
                itemId: itemId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PhotosTable, Photo>(table),
                  $$PhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({jobId = false, roomId = false, checklistItemsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (checklistItemsRefs) db.checklistItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (jobId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.jobId,
                            referencedTable: $$PhotosTableReferences
                                ._jobIdTable(db),
                            referencedColumn: $$PhotosTableReferences
                                ._jobIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (roomId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.roomId,
                            referencedTable: $$PhotosTableReferences
                                ._roomIdTable(db),
                            referencedColumn: $$PhotosTableReferences
                                ._roomIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (checklistItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Photo,
                          $PhotosTable,
                          ChecklistItem,
                          $ChecklistItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PhotosTableReferences
                              ._checklistItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PhotosTableReferences(
                                db,
                                table,
                                p0,
                              ).checklistItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'proof_photo_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhotosTable,
      Photo,
      $$PhotosTableFilterComposer,
      $$PhotosTableOrderingComposer,
      $$PhotosTableAnnotationComposer,
      $$PhotosTableCreateCompanionBuilder,
      $$PhotosTableUpdateCompanionBuilder,
      (Photo, $$PhotosTableReferences),
      Photo,
      PrefetchHooks Function({bool jobId, bool roomId, bool checklistItemsRefs})
    >;
typedef $$ChecklistItemsTableCreateCompanionBuilder =
    ChecklistItemsCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String jobId,
      required String templateKey,
      required String title,
      Value<String> section,
      Value<String> proof,
      Value<String?> note,
      Value<int> sortOrder,
      Value<bool> isCritical,
      Value<bool> requiresPhoto,
      Value<DateTime?> completedAt,
      Value<String?> completedBy,
      Value<String?> proofPhotoId,
      Value<int> rowid,
    });
typedef $$ChecklistItemsTableUpdateCompanionBuilder =
    ChecklistItemsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> jobId,
      Value<String> templateKey,
      Value<String> title,
      Value<String> section,
      Value<String> proof,
      Value<String?> note,
      Value<int> sortOrder,
      Value<bool> isCritical,
      Value<bool> requiresPhoto,
      Value<DateTime?> completedAt,
      Value<String?> completedBy,
      Value<String?> proofPhotoId,
      Value<int> rowid,
    });

final class $$ChecklistItemsTableReferences
    extends BaseReferences<_$AppDatabase, $ChecklistItemsTable, ChecklistItem> {
  $$ChecklistItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JobsTable _jobIdTable(_$AppDatabase db) =>
      db.jobs.createAlias('checklist_items__job_id__jobs__id');

  $$JobsTableProcessedTableManager get jobId {
    final $_column = $_itemColumn<String>('job_id')!;

    final manager = $$JobsTableTableManager(
      $_db,
      $_db.jobs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_jobIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PhotosTable _proofPhotoIdTable(_$AppDatabase db) =>
      db.photos.createAlias('checklist_items__proof_photo_id__photos__id');

  $$PhotosTableProcessedTableManager? get proofPhotoId {
    final $_column = $_itemColumn<String>('proof_photo_id');
    if ($_column == null) return null;
    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_proofPhotoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChecklistItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ChecklistItemsTable> {
  $$ChecklistItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get proof => $composableBuilder(
    column: $table.proof,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCritical => $composableBuilder(
    column: $table.isCritical,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requiresPhoto => $composableBuilder(
    column: $table.requiresPhoto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completedBy => $composableBuilder(
    column: $table.completedBy,
    builder: (column) => ColumnFilters(column),
  );

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableFilterComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PhotosTableFilterComposer get proofPhotoId {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.proofPhotoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChecklistItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChecklistItemsTable> {
  $$ChecklistItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proof => $composableBuilder(
    column: $table.proof,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCritical => $composableBuilder(
    column: $table.isCritical,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requiresPhoto => $composableBuilder(
    column: $table.requiresPhoto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completedBy => $composableBuilder(
    column: $table.completedBy,
    builder: (column) => ColumnOrderings(column),
  );

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableOrderingComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PhotosTableOrderingComposer get proofPhotoId {
    final $$PhotosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.proofPhotoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableOrderingComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChecklistItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChecklistItemsTable> {
  $$ChecklistItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get section =>
      $composableBuilder(column: $table.section, builder: (column) => column);

  GeneratedColumn<String> get proof =>
      $composableBuilder(column: $table.proof, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isCritical => $composableBuilder(
    column: $table.isCritical,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get requiresPhoto => $composableBuilder(
    column: $table.requiresPhoto,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get completedBy => $composableBuilder(
    column: $table.completedBy,
    builder: (column) => column,
  );

  $$JobsTableAnnotationComposer get jobId {
    final $$JobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableAnnotationComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PhotosTableAnnotationComposer get proofPhotoId {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.proofPhotoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChecklistItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChecklistItemsTable,
          ChecklistItem,
          $$ChecklistItemsTableFilterComposer,
          $$ChecklistItemsTableOrderingComposer,
          $$ChecklistItemsTableAnnotationComposer,
          $$ChecklistItemsTableCreateCompanionBuilder,
          $$ChecklistItemsTableUpdateCompanionBuilder,
          (ChecklistItem, $$ChecklistItemsTableReferences),
          ChecklistItem,
          PrefetchHooks Function({bool jobId, bool proofPhotoId})
        > {
  $$ChecklistItemsTableTableManager(
    _$AppDatabase db,
    $ChecklistItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChecklistItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChecklistItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChecklistItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> jobId = const Value.absent(),
                Value<String> templateKey = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> section = const Value.absent(),
                Value<String> proof = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isCritical = const Value.absent(),
                Value<bool> requiresPhoto = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> completedBy = const Value.absent(),
                Value<String?> proofPhotoId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChecklistItemsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                templateKey: templateKey,
                title: title,
                section: section,
                proof: proof,
                note: note,
                sortOrder: sortOrder,
                isCritical: isCritical,
                requiresPhoto: requiresPhoto,
                completedAt: completedAt,
                completedBy: completedBy,
                proofPhotoId: proofPhotoId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String jobId,
                required String templateKey,
                required String title,
                Value<String> section = const Value.absent(),
                Value<String> proof = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isCritical = const Value.absent(),
                Value<bool> requiresPhoto = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> completedBy = const Value.absent(),
                Value<String?> proofPhotoId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChecklistItemsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                templateKey: templateKey,
                title: title,
                section: section,
                proof: proof,
                note: note,
                sortOrder: sortOrder,
                isCritical: isCritical,
                requiresPhoto: requiresPhoto,
                completedAt: completedAt,
                completedBy: completedBy,
                proofPhotoId: proofPhotoId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChecklistItemsTable, ChecklistItem>(table),
                  $$ChecklistItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({jobId = false, proofPhotoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (jobId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.jobId,
                        referencedTable: $$ChecklistItemsTableReferences
                            ._jobIdTable(db),
                        referencedColumn: $$ChecklistItemsTableReferences
                            ._jobIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (proofPhotoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.proofPhotoId,
                        referencedTable: $$ChecklistItemsTableReferences
                            ._proofPhotoIdTable(db),
                        referencedColumn: $$ChecklistItemsTableReferences
                            ._proofPhotoIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ChecklistItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChecklistItemsTable,
      ChecklistItem,
      $$ChecklistItemsTableFilterComposer,
      $$ChecklistItemsTableOrderingComposer,
      $$ChecklistItemsTableAnnotationComposer,
      $$ChecklistItemsTableCreateCompanionBuilder,
      $$ChecklistItemsTableUpdateCompanionBuilder,
      (ChecklistItem, $$ChecklistItemsTableReferences),
      ChecklistItem,
      PrefetchHooks Function({bool jobId, bool proofPhotoId})
    >;
typedef $$SyncQueueTableCreateCompanionBuilder = SyncQueueCompanion Function({
  Value<int> id,
  required String entityTable,
  required String entityId,
  required String operation,
  required String payload,
  Value<DateTime> queuedAt,
  Value<int> attempts,
  Value<String?> lastError,
});
typedef $$SyncQueueTableUpdateCompanionBuilder = SyncQueueCompanion Function({
  Value<int> id,
  Value<String> entityTable,
  Value<String> entityId,
  Value<String> operation,
  Value<String> payload,
  Value<DateTime> queuedAt,
  Value<int> attempts,
  Value<String?> lastError,
});

class $$SyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityTable => $composableBuilder(
    column: $table.entityTable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityTable => $composableBuilder(
    column: $table.entityTable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityTable => $composableBuilder(
    column: $table.entityTable,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<DateTime> get queuedAt =>
      $composableBuilder(column: $table.queuedAt, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);
}

class $$SyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueueTable,
          SyncQueueData,
          $$SyncQueueTableFilterComposer,
          $$SyncQueueTableOrderingComposer,
          $$SyncQueueTableAnnotationComposer,
          $$SyncQueueTableCreateCompanionBuilder,
          $$SyncQueueTableUpdateCompanionBuilder,
          (
            SyncQueueData,
            BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
          ),
          SyncQueueData,
          PrefetchHooks Function()
        > {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> entityTable = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<DateTime> queuedAt = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
              }) => SyncQueueCompanion(
                id: id,
                entityTable: entityTable,
                entityId: entityId,
                operation: operation,
                payload: payload,
                queuedAt: queuedAt,
                attempts: attempts,
                lastError: lastError,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String entityTable,
                required String entityId,
                required String operation,
                required String payload,
                Value<DateTime> queuedAt = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
              }) => SyncQueueCompanion.insert(
                id: id,
                entityTable: entityTable,
                entityId: entityId,
                operation: operation,
                payload: payload,
                queuedAt: queuedAt,
                attempts: attempts,
                lastError: lastError,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncQueueTable, SyncQueueData>(table),
                  BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueueTable,
      SyncQueueData,
      $$SyncQueueTableFilterComposer,
      $$SyncQueueTableOrderingComposer,
      $$SyncQueueTableAnnotationComposer,
      $$SyncQueueTableCreateCompanionBuilder,
      $$SyncQueueTableUpdateCompanionBuilder,
      (
        SyncQueueData,
        BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
      ),
      SyncQueueData,
      PrefetchHooks Function()
    >;
typedef $$JobAssignmentsTableCreateCompanionBuilder =
    JobAssignmentsCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String jobId,
      required String userId,
      required String displayName,
      Value<int> rowid,
    });
typedef $$JobAssignmentsTableUpdateCompanionBuilder =
    JobAssignmentsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> jobId,
      Value<String> userId,
      Value<String> displayName,
      Value<int> rowid,
    });

final class $$JobAssignmentsTableReferences
    extends BaseReferences<_$AppDatabase, $JobAssignmentsTable, JobAssignment> {
  $$JobAssignmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JobsTable _jobIdTable(_$AppDatabase db) =>
      db.jobs.createAlias('job_assignments__job_id__jobs__id');

  $$JobsTableProcessedTableManager get jobId {
    final $_column = $_itemColumn<String>('job_id')!;

    final manager = $$JobsTableTableManager(
      $_db,
      $_db.jobs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_jobIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$JobAssignmentsTableFilterComposer
    extends Composer<_$AppDatabase, $JobAssignmentsTable> {
  $$JobAssignmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableFilterComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JobAssignmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $JobAssignmentsTable> {
  $$JobAssignmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableOrderingComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JobAssignmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $JobAssignmentsTable> {
  $$JobAssignmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  $$JobsTableAnnotationComposer get jobId {
    final $$JobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableAnnotationComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JobAssignmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JobAssignmentsTable,
          JobAssignment,
          $$JobAssignmentsTableFilterComposer,
          $$JobAssignmentsTableOrderingComposer,
          $$JobAssignmentsTableAnnotationComposer,
          $$JobAssignmentsTableCreateCompanionBuilder,
          $$JobAssignmentsTableUpdateCompanionBuilder,
          (JobAssignment, $$JobAssignmentsTableReferences),
          JobAssignment,
          PrefetchHooks Function({bool jobId})
        > {
  $$JobAssignmentsTableTableManager(
    _$AppDatabase db,
    $JobAssignmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JobAssignmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JobAssignmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JobAssignmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> jobId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JobAssignmentsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                userId: userId,
                displayName: displayName,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String jobId,
                required String userId,
                required String displayName,
                Value<int> rowid = const Value.absent(),
              }) => JobAssignmentsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                userId: userId,
                displayName: displayName,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JobAssignmentsTable, JobAssignment>(table),
                  $$JobAssignmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({jobId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (jobId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.jobId,
                        referencedTable: $$JobAssignmentsTableReferences
                            ._jobIdTable(db),
                        referencedColumn: $$JobAssignmentsTableReferences
                            ._jobIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$JobAssignmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JobAssignmentsTable,
      JobAssignment,
      $$JobAssignmentsTableFilterComposer,
      $$JobAssignmentsTableOrderingComposer,
      $$JobAssignmentsTableAnnotationComposer,
      $$JobAssignmentsTableCreateCompanionBuilder,
      $$JobAssignmentsTableUpdateCompanionBuilder,
      (JobAssignment, $$JobAssignmentsTableReferences),
      JobAssignment,
      PrefetchHooks Function({bool jobId})
    >;
typedef $$AffectedItemsTableCreateCompanionBuilder =
    AffectedItemsCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String jobId,
      required String name,
      required String category,
      required String condition,
      Value<int> quantity,
      Value<String?> roomName,
      Value<String?> notes,
      Value<String?> recordedBy,
      Value<int> rowid,
    });
typedef $$AffectedItemsTableUpdateCompanionBuilder =
    AffectedItemsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> jobId,
      Value<String> name,
      Value<String> category,
      Value<String> condition,
      Value<int> quantity,
      Value<String?> roomName,
      Value<String?> notes,
      Value<String?> recordedBy,
      Value<int> rowid,
    });

final class $$AffectedItemsTableReferences
    extends BaseReferences<_$AppDatabase, $AffectedItemsTable, AffectedItem> {
  $$AffectedItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JobsTable _jobIdTable(_$AppDatabase db) =>
      db.jobs.createAlias('affected_items__job_id__jobs__id');

  $$JobsTableProcessedTableManager get jobId {
    final $_column = $_itemColumn<String>('job_id')!;

    final manager = $$JobsTableTableManager(
      $_db,
      $_db.jobs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_jobIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AffectedItemsTableFilterComposer
    extends Composer<_$AppDatabase, $AffectedItemsTable> {
  $$AffectedItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomName => $composableBuilder(
    column: $table.roomName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnFilters(column),
  );

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableFilterComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AffectedItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $AffectedItemsTable> {
  $$AffectedItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomName => $composableBuilder(
    column: $table.roomName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnOrderings(column),
  );

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableOrderingComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AffectedItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AffectedItemsTable> {
  $$AffectedItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get roomName =>
      $composableBuilder(column: $table.roomName, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => column,
  );

  $$JobsTableAnnotationComposer get jobId {
    final $$JobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableAnnotationComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AffectedItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AffectedItemsTable,
          AffectedItem,
          $$AffectedItemsTableFilterComposer,
          $$AffectedItemsTableOrderingComposer,
          $$AffectedItemsTableAnnotationComposer,
          $$AffectedItemsTableCreateCompanionBuilder,
          $$AffectedItemsTableUpdateCompanionBuilder,
          (AffectedItem, $$AffectedItemsTableReferences),
          AffectedItem,
          PrefetchHooks Function({bool jobId})
        > {
  $$AffectedItemsTableTableManager(_$AppDatabase db, $AffectedItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AffectedItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AffectedItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AffectedItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> jobId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<String?> roomName = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> recordedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AffectedItemsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                name: name,
                category: category,
                condition: condition,
                quantity: quantity,
                roomName: roomName,
                notes: notes,
                recordedBy: recordedBy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String jobId,
                required String name,
                required String category,
                required String condition,
                Value<int> quantity = const Value.absent(),
                Value<String?> roomName = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> recordedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AffectedItemsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                name: name,
                category: category,
                condition: condition,
                quantity: quantity,
                roomName: roomName,
                notes: notes,
                recordedBy: recordedBy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AffectedItemsTable, AffectedItem>(table),
                  $$AffectedItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({jobId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (jobId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.jobId,
                        referencedTable: $$AffectedItemsTableReferences
                            ._jobIdTable(db),
                        referencedColumn: $$AffectedItemsTableReferences
                            ._jobIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AffectedItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AffectedItemsTable,
      AffectedItem,
      $$AffectedItemsTableFilterComposer,
      $$AffectedItemsTableOrderingComposer,
      $$AffectedItemsTableAnnotationComposer,
      $$AffectedItemsTableCreateCompanionBuilder,
      $$AffectedItemsTableUpdateCompanionBuilder,
      (AffectedItem, $$AffectedItemsTableReferences),
      AffectedItem,
      PrefetchHooks Function({bool jobId})
    >;
typedef $$CustomerSelectionsTableCreateCompanionBuilder =
    CustomerSelectionsCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String jobId,
      required String kind,
      Value<String?> roomName,
      Value<String?> product,
      Value<String?> brand,
      Value<String?> colorName,
      Value<String?> colorCode,
      Value<String?> finish,
      Value<String?> quantity,
      Value<String?> notes,
      Value<String?> recordedBy,
      Value<int> rowid,
    });
typedef $$CustomerSelectionsTableUpdateCompanionBuilder =
    CustomerSelectionsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> jobId,
      Value<String> kind,
      Value<String?> roomName,
      Value<String?> product,
      Value<String?> brand,
      Value<String?> colorName,
      Value<String?> colorCode,
      Value<String?> finish,
      Value<String?> quantity,
      Value<String?> notes,
      Value<String?> recordedBy,
      Value<int> rowid,
    });

final class $$CustomerSelectionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CustomerSelectionsTable,
          CustomerSelection
        > {
  $$CustomerSelectionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JobsTable _jobIdTable(_$AppDatabase db) =>
      db.jobs.createAlias('customer_selections__job_id__jobs__id');

  $$JobsTableProcessedTableManager get jobId {
    final $_column = $_itemColumn<String>('job_id')!;

    final manager = $$JobsTableTableManager(
      $_db,
      $_db.jobs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_jobIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CustomerSelectionsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomerSelectionsTable> {
  $$CustomerSelectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomName => $composableBuilder(
    column: $table.roomName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get product => $composableBuilder(
    column: $table.product,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorName => $composableBuilder(
    column: $table.colorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorCode => $composableBuilder(
    column: $table.colorCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get finish => $composableBuilder(
    column: $table.finish,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnFilters(column),
  );

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableFilterComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerSelectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomerSelectionsTable> {
  $$CustomerSelectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomName => $composableBuilder(
    column: $table.roomName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get product => $composableBuilder(
    column: $table.product,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorName => $composableBuilder(
    column: $table.colorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorCode => $composableBuilder(
    column: $table.colorCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get finish => $composableBuilder(
    column: $table.finish,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnOrderings(column),
  );

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableOrderingComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerSelectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomerSelectionsTable> {
  $$CustomerSelectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get roomName =>
      $composableBuilder(column: $table.roomName, builder: (column) => column);

  GeneratedColumn<String> get product =>
      $composableBuilder(column: $table.product, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get colorName =>
      $composableBuilder(column: $table.colorName, builder: (column) => column);

  GeneratedColumn<String> get colorCode =>
      $composableBuilder(column: $table.colorCode, builder: (column) => column);

  GeneratedColumn<String> get finish =>
      $composableBuilder(column: $table.finish, builder: (column) => column);

  GeneratedColumn<String> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => column,
  );

  $$JobsTableAnnotationComposer get jobId {
    final $$JobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableAnnotationComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerSelectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomerSelectionsTable,
          CustomerSelection,
          $$CustomerSelectionsTableFilterComposer,
          $$CustomerSelectionsTableOrderingComposer,
          $$CustomerSelectionsTableAnnotationComposer,
          $$CustomerSelectionsTableCreateCompanionBuilder,
          $$CustomerSelectionsTableUpdateCompanionBuilder,
          (CustomerSelection, $$CustomerSelectionsTableReferences),
          CustomerSelection,
          PrefetchHooks Function({bool jobId})
        > {
  $$CustomerSelectionsTableTableManager(
    _$AppDatabase db,
    $CustomerSelectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomerSelectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomerSelectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomerSelectionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> jobId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> roomName = const Value.absent(),
                Value<String?> product = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String?> colorName = const Value.absent(),
                Value<String?> colorCode = const Value.absent(),
                Value<String?> finish = const Value.absent(),
                Value<String?> quantity = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> recordedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomerSelectionsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                kind: kind,
                roomName: roomName,
                product: product,
                brand: brand,
                colorName: colorName,
                colorCode: colorCode,
                finish: finish,
                quantity: quantity,
                notes: notes,
                recordedBy: recordedBy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String jobId,
                required String kind,
                Value<String?> roomName = const Value.absent(),
                Value<String?> product = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String?> colorName = const Value.absent(),
                Value<String?> colorCode = const Value.absent(),
                Value<String?> finish = const Value.absent(),
                Value<String?> quantity = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> recordedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomerSelectionsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                kind: kind,
                roomName: roomName,
                product: product,
                brand: brand,
                colorName: colorName,
                colorCode: colorCode,
                finish: finish,
                quantity: quantity,
                notes: notes,
                recordedBy: recordedBy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomerSelectionsTable, CustomerSelection>(
                    table,
                  ),
                  $$CustomerSelectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({jobId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (jobId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.jobId,
                        referencedTable: $$CustomerSelectionsTableReferences
                            ._jobIdTable(db),
                        referencedColumn: $$CustomerSelectionsTableReferences
                            ._jobIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CustomerSelectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomerSelectionsTable,
      CustomerSelection,
      $$CustomerSelectionsTableFilterComposer,
      $$CustomerSelectionsTableOrderingComposer,
      $$CustomerSelectionsTableAnnotationComposer,
      $$CustomerSelectionsTableCreateCompanionBuilder,
      $$CustomerSelectionsTableUpdateCompanionBuilder,
      (CustomerSelection, $$CustomerSelectionsTableReferences),
      CustomerSelection,
      PrefetchHooks Function({bool jobId})
    >;
typedef $$TimeEntriesTableCreateCompanionBuilder =
    TimeEntriesCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String userId,
      required DateTime clockInAt,
      Value<DateTime?> clockOutAt,
      Value<String?> jobId,
      Value<bool> outTyped,
      Value<int> rowid,
    });
typedef $$TimeEntriesTableUpdateCompanionBuilder =
    TimeEntriesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> userId,
      Value<DateTime> clockInAt,
      Value<DateTime?> clockOutAt,
      Value<String?> jobId,
      Value<bool> outTyped,
      Value<int> rowid,
    });

class $$TimeEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $TimeEntriesTable> {
  $$TimeEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get clockInAt => $composableBuilder(
    column: $table.clockInAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get clockOutAt => $composableBuilder(
    column: $table.clockOutAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jobId => $composableBuilder(
    column: $table.jobId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get outTyped => $composableBuilder(
    column: $table.outTyped,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TimeEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $TimeEntriesTable> {
  $$TimeEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get clockInAt => $composableBuilder(
    column: $table.clockInAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get clockOutAt => $composableBuilder(
    column: $table.clockOutAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jobId => $composableBuilder(
    column: $table.jobId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get outTyped => $composableBuilder(
    column: $table.outTyped,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TimeEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TimeEntriesTable> {
  $$TimeEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get clockInAt =>
      $composableBuilder(column: $table.clockInAt, builder: (column) => column);

  GeneratedColumn<DateTime> get clockOutAt => $composableBuilder(
    column: $table.clockOutAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get jobId =>
      $composableBuilder(column: $table.jobId, builder: (column) => column);

  GeneratedColumn<bool> get outTyped =>
      $composableBuilder(column: $table.outTyped, builder: (column) => column);
}

class $$TimeEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TimeEntriesTable,
          TimeEntry,
          $$TimeEntriesTableFilterComposer,
          $$TimeEntriesTableOrderingComposer,
          $$TimeEntriesTableAnnotationComposer,
          $$TimeEntriesTableCreateCompanionBuilder,
          $$TimeEntriesTableUpdateCompanionBuilder,
          (
            TimeEntry,
            BaseReferences<_$AppDatabase, $TimeEntriesTable, TimeEntry>,
          ),
          TimeEntry,
          PrefetchHooks Function()
        > {
  $$TimeEntriesTableTableManager(_$AppDatabase db, $TimeEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TimeEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TimeEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TimeEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<DateTime> clockInAt = const Value.absent(),
                Value<DateTime?> clockOutAt = const Value.absent(),
                Value<String?> jobId = const Value.absent(),
                Value<bool> outTyped = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimeEntriesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                userId: userId,
                clockInAt: clockInAt,
                clockOutAt: clockOutAt,
                jobId: jobId,
                outTyped: outTyped,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String userId,
                required DateTime clockInAt,
                Value<DateTime?> clockOutAt = const Value.absent(),
                Value<String?> jobId = const Value.absent(),
                Value<bool> outTyped = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimeEntriesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                userId: userId,
                clockInAt: clockInAt,
                clockOutAt: clockOutAt,
                jobId: jobId,
                outTyped: outTyped,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TimeEntriesTable, TimeEntry>(table),
                  BaseReferences<_$AppDatabase, $TimeEntriesTable, TimeEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TimeEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TimeEntriesTable,
      TimeEntry,
      $$TimeEntriesTableFilterComposer,
      $$TimeEntriesTableOrderingComposer,
      $$TimeEntriesTableAnnotationComposer,
      $$TimeEntriesTableCreateCompanionBuilder,
      $$TimeEntriesTableUpdateCompanionBuilder,
      (TimeEntry, BaseReferences<_$AppDatabase, $TimeEntriesTable, TimeEntry>),
      TimeEntry,
      PrefetchHooks Function()
    >;
typedef $$EquipmentLogsTableCreateCompanionBuilder =
    EquipmentLogsCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String jobId,
      required String kind,
      Value<String?> label,
      Value<String?> roomName,
      Value<String?> notes,
      required DateTime placedAt,
      Value<String?> placedBy,
      Value<DateTime?> removedAt,
      Value<String?> removedBy,
      Value<int> rowid,
    });
typedef $$EquipmentLogsTableUpdateCompanionBuilder =
    EquipmentLogsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> jobId,
      Value<String> kind,
      Value<String?> label,
      Value<String?> roomName,
      Value<String?> notes,
      Value<DateTime> placedAt,
      Value<String?> placedBy,
      Value<DateTime?> removedAt,
      Value<String?> removedBy,
      Value<int> rowid,
    });

final class $$EquipmentLogsTableReferences
    extends BaseReferences<_$AppDatabase, $EquipmentLogsTable, EquipmentLog> {
  $$EquipmentLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JobsTable _jobIdTable(_$AppDatabase db) =>
      db.jobs.createAlias('equipment_logs__job_id__jobs__id');

  $$JobsTableProcessedTableManager get jobId {
    final $_column = $_itemColumn<String>('job_id')!;

    final manager = $$JobsTableTableManager(
      $_db,
      $_db.jobs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_jobIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EquipmentLogsTableFilterComposer
    extends Composer<_$AppDatabase, $EquipmentLogsTable> {
  $$EquipmentLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomName => $composableBuilder(
    column: $table.roomName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get placedAt => $composableBuilder(
    column: $table.placedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get placedBy => $composableBuilder(
    column: $table.placedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get removedAt => $composableBuilder(
    column: $table.removedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get removedBy => $composableBuilder(
    column: $table.removedBy,
    builder: (column) => ColumnFilters(column),
  );

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableFilterComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EquipmentLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $EquipmentLogsTable> {
  $$EquipmentLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomName => $composableBuilder(
    column: $table.roomName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get placedAt => $composableBuilder(
    column: $table.placedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get placedBy => $composableBuilder(
    column: $table.placedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get removedAt => $composableBuilder(
    column: $table.removedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get removedBy => $composableBuilder(
    column: $table.removedBy,
    builder: (column) => ColumnOrderings(column),
  );

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableOrderingComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EquipmentLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EquipmentLogsTable> {
  $$EquipmentLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get roomName =>
      $composableBuilder(column: $table.roomName, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get placedAt =>
      $composableBuilder(column: $table.placedAt, builder: (column) => column);

  GeneratedColumn<String> get placedBy =>
      $composableBuilder(column: $table.placedBy, builder: (column) => column);

  GeneratedColumn<DateTime> get removedAt =>
      $composableBuilder(column: $table.removedAt, builder: (column) => column);

  GeneratedColumn<String> get removedBy =>
      $composableBuilder(column: $table.removedBy, builder: (column) => column);

  $$JobsTableAnnotationComposer get jobId {
    final $$JobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableAnnotationComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EquipmentLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EquipmentLogsTable,
          EquipmentLog,
          $$EquipmentLogsTableFilterComposer,
          $$EquipmentLogsTableOrderingComposer,
          $$EquipmentLogsTableAnnotationComposer,
          $$EquipmentLogsTableCreateCompanionBuilder,
          $$EquipmentLogsTableUpdateCompanionBuilder,
          (EquipmentLog, $$EquipmentLogsTableReferences),
          EquipmentLog,
          PrefetchHooks Function({bool jobId})
        > {
  $$EquipmentLogsTableTableManager(_$AppDatabase db, $EquipmentLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquipmentLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquipmentLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EquipmentLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> jobId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> label = const Value.absent(),
                Value<String?> roomName = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> placedAt = const Value.absent(),
                Value<String?> placedBy = const Value.absent(),
                Value<DateTime?> removedAt = const Value.absent(),
                Value<String?> removedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EquipmentLogsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                kind: kind,
                label: label,
                roomName: roomName,
                notes: notes,
                placedAt: placedAt,
                placedBy: placedBy,
                removedAt: removedAt,
                removedBy: removedBy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String jobId,
                required String kind,
                Value<String?> label = const Value.absent(),
                Value<String?> roomName = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime placedAt,
                Value<String?> placedBy = const Value.absent(),
                Value<DateTime?> removedAt = const Value.absent(),
                Value<String?> removedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EquipmentLogsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                kind: kind,
                label: label,
                roomName: roomName,
                notes: notes,
                placedAt: placedAt,
                placedBy: placedBy,
                removedAt: removedAt,
                removedBy: removedBy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EquipmentLogsTable, EquipmentLog>(table),
                  $$EquipmentLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({jobId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (jobId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.jobId,
                        referencedTable: $$EquipmentLogsTableReferences
                            ._jobIdTable(db),
                        referencedColumn: $$EquipmentLogsTableReferences
                            ._jobIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EquipmentLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EquipmentLogsTable,
      EquipmentLog,
      $$EquipmentLogsTableFilterComposer,
      $$EquipmentLogsTableOrderingComposer,
      $$EquipmentLogsTableAnnotationComposer,
      $$EquipmentLogsTableCreateCompanionBuilder,
      $$EquipmentLogsTableUpdateCompanionBuilder,
      (EquipmentLog, $$EquipmentLogsTableReferences),
      EquipmentLog,
      PrefetchHooks Function({bool jobId})
    >;
typedef $$SignaturesTableCreateCompanionBuilder = SignaturesCompanion Function({
  required String id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  required String jobId,
  required String kind,
  required String title,
  required String body,
  required String signerName,
  required String strokes,
  Value<String?> witnessedBy,
  required DateTime signedAt,
  Value<int> rowid,
});
typedef $$SignaturesTableUpdateCompanionBuilder = SignaturesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<String> jobId,
  Value<String> kind,
  Value<String> title,
  Value<String> body,
  Value<String> signerName,
  Value<String> strokes,
  Value<String?> witnessedBy,
  Value<DateTime> signedAt,
  Value<int> rowid,
});

final class $$SignaturesTableReferences
    extends BaseReferences<_$AppDatabase, $SignaturesTable, Signature> {
  $$SignaturesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $JobsTable _jobIdTable(_$AppDatabase db) =>
      db.jobs.createAlias('signatures__job_id__jobs__id');

  $$JobsTableProcessedTableManager get jobId {
    final $_column = $_itemColumn<String>('job_id')!;

    final manager = $$JobsTableTableManager(
      $_db,
      $_db.jobs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_jobIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SignaturesTableFilterComposer
    extends Composer<_$AppDatabase, $SignaturesTable> {
  $$SignaturesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signerName => $composableBuilder(
    column: $table.signerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get strokes => $composableBuilder(
    column: $table.strokes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get witnessedBy => $composableBuilder(
    column: $table.witnessedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get signedAt => $composableBuilder(
    column: $table.signedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableFilterComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SignaturesTableOrderingComposer
    extends Composer<_$AppDatabase, $SignaturesTable> {
  $$SignaturesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signerName => $composableBuilder(
    column: $table.signerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get strokes => $composableBuilder(
    column: $table.strokes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get witnessedBy => $composableBuilder(
    column: $table.witnessedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get signedAt => $composableBuilder(
    column: $table.signedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableOrderingComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SignaturesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SignaturesTable> {
  $$SignaturesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get signerName => $composableBuilder(
    column: $table.signerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get strokes =>
      $composableBuilder(column: $table.strokes, builder: (column) => column);

  GeneratedColumn<String> get witnessedBy => $composableBuilder(
    column: $table.witnessedBy,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get signedAt =>
      $composableBuilder(column: $table.signedAt, builder: (column) => column);

  $$JobsTableAnnotationComposer get jobId {
    final $$JobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableAnnotationComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SignaturesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SignaturesTable,
          Signature,
          $$SignaturesTableFilterComposer,
          $$SignaturesTableOrderingComposer,
          $$SignaturesTableAnnotationComposer,
          $$SignaturesTableCreateCompanionBuilder,
          $$SignaturesTableUpdateCompanionBuilder,
          (Signature, $$SignaturesTableReferences),
          Signature,
          PrefetchHooks Function({bool jobId})
        > {
  $$SignaturesTableTableManager(_$AppDatabase db, $SignaturesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SignaturesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SignaturesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SignaturesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> jobId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> signerName = const Value.absent(),
                Value<String> strokes = const Value.absent(),
                Value<String?> witnessedBy = const Value.absent(),
                Value<DateTime> signedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SignaturesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                kind: kind,
                title: title,
                body: body,
                signerName: signerName,
                strokes: strokes,
                witnessedBy: witnessedBy,
                signedAt: signedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String jobId,
                required String kind,
                required String title,
                required String body,
                required String signerName,
                required String strokes,
                Value<String?> witnessedBy = const Value.absent(),
                required DateTime signedAt,
                Value<int> rowid = const Value.absent(),
              }) => SignaturesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                kind: kind,
                title: title,
                body: body,
                signerName: signerName,
                strokes: strokes,
                witnessedBy: witnessedBy,
                signedAt: signedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SignaturesTable, Signature>(table),
                  $$SignaturesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({jobId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (jobId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.jobId,
                        referencedTable: $$SignaturesTableReferences
                            ._jobIdTable(db),
                        referencedColumn: $$SignaturesTableReferences
                            ._jobIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SignaturesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SignaturesTable,
      Signature,
      $$SignaturesTableFilterComposer,
      $$SignaturesTableOrderingComposer,
      $$SignaturesTableAnnotationComposer,
      $$SignaturesTableCreateCompanionBuilder,
      $$SignaturesTableUpdateCompanionBuilder,
      (Signature, $$SignaturesTableReferences),
      Signature,
      PrefetchHooks Function({bool jobId})
    >;
typedef $$MoistureReadingsTableCreateCompanionBuilder =
    MoistureReadingsCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String jobId,
      Value<String?> roomName,
      Value<String?> spot,
      Value<String?> material,
      required double value,
      Value<String> unit,
      Value<double?> dryTarget,
      Value<String?> notes,
      required DateTime takenAt,
      Value<String?> takenBy,
      Value<double?> weatherTempC,
      Value<double?> weatherHumidity,
      Value<double?> weatherDewPointC,
      Value<DateTime?> weatherAt,
      Value<int> rowid,
    });
typedef $$MoistureReadingsTableUpdateCompanionBuilder =
    MoistureReadingsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> jobId,
      Value<String?> roomName,
      Value<String?> spot,
      Value<String?> material,
      Value<double> value,
      Value<String> unit,
      Value<double?> dryTarget,
      Value<String?> notes,
      Value<DateTime> takenAt,
      Value<String?> takenBy,
      Value<double?> weatherTempC,
      Value<double?> weatherHumidity,
      Value<double?> weatherDewPointC,
      Value<DateTime?> weatherAt,
      Value<int> rowid,
    });

final class $$MoistureReadingsTableReferences
    extends
        BaseReferences<_$AppDatabase, $MoistureReadingsTable, MoistureReading> {
  $$MoistureReadingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JobsTable _jobIdTable(_$AppDatabase db) =>
      db.jobs.createAlias('moisture_readings__job_id__jobs__id');

  $$JobsTableProcessedTableManager get jobId {
    final $_column = $_itemColumn<String>('job_id')!;

    final manager = $$JobsTableTableManager(
      $_db,
      $_db.jobs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_jobIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MoistureReadingsTableFilterComposer
    extends Composer<_$AppDatabase, $MoistureReadingsTable> {
  $$MoistureReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomName => $composableBuilder(
    column: $table.roomName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get spot => $composableBuilder(
    column: $table.spot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get material => $composableBuilder(
    column: $table.material,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dryTarget => $composableBuilder(
    column: $table.dryTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get takenBy => $composableBuilder(
    column: $table.takenBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weatherTempC => $composableBuilder(
    column: $table.weatherTempC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weatherHumidity => $composableBuilder(
    column: $table.weatherHumidity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weatherDewPointC => $composableBuilder(
    column: $table.weatherDewPointC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get weatherAt => $composableBuilder(
    column: $table.weatherAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableFilterComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MoistureReadingsTableOrderingComposer
    extends Composer<_$AppDatabase, $MoistureReadingsTable> {
  $$MoistureReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomName => $composableBuilder(
    column: $table.roomName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spot => $composableBuilder(
    column: $table.spot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get material => $composableBuilder(
    column: $table.material,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dryTarget => $composableBuilder(
    column: $table.dryTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get takenBy => $composableBuilder(
    column: $table.takenBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weatherTempC => $composableBuilder(
    column: $table.weatherTempC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weatherHumidity => $composableBuilder(
    column: $table.weatherHumidity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weatherDewPointC => $composableBuilder(
    column: $table.weatherDewPointC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get weatherAt => $composableBuilder(
    column: $table.weatherAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableOrderingComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MoistureReadingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoistureReadingsTable> {
  $$MoistureReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get roomName =>
      $composableBuilder(column: $table.roomName, builder: (column) => column);

  GeneratedColumn<String> get spot =>
      $composableBuilder(column: $table.spot, builder: (column) => column);

  GeneratedColumn<String> get material =>
      $composableBuilder(column: $table.material, builder: (column) => column);

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get dryTarget =>
      $composableBuilder(column: $table.dryTarget, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get takenBy =>
      $composableBuilder(column: $table.takenBy, builder: (column) => column);

  GeneratedColumn<double> get weatherTempC => $composableBuilder(
    column: $table.weatherTempC,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weatherHumidity => $composableBuilder(
    column: $table.weatherHumidity,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weatherDewPointC => $composableBuilder(
    column: $table.weatherDewPointC,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get weatherAt =>
      $composableBuilder(column: $table.weatherAt, builder: (column) => column);

  $$JobsTableAnnotationComposer get jobId {
    final $$JobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jobId,
      referencedTable: $db.jobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JobsTableAnnotationComposer(
            $db: $db,
            $table: $db.jobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MoistureReadingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MoistureReadingsTable,
          MoistureReading,
          $$MoistureReadingsTableFilterComposer,
          $$MoistureReadingsTableOrderingComposer,
          $$MoistureReadingsTableAnnotationComposer,
          $$MoistureReadingsTableCreateCompanionBuilder,
          $$MoistureReadingsTableUpdateCompanionBuilder,
          (MoistureReading, $$MoistureReadingsTableReferences),
          MoistureReading,
          PrefetchHooks Function({bool jobId})
        > {
  $$MoistureReadingsTableTableManager(
    _$AppDatabase db,
    $MoistureReadingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoistureReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoistureReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoistureReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> jobId = const Value.absent(),
                Value<String?> roomName = const Value.absent(),
                Value<String?> spot = const Value.absent(),
                Value<String?> material = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double?> dryTarget = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<String?> takenBy = const Value.absent(),
                Value<double?> weatherTempC = const Value.absent(),
                Value<double?> weatherHumidity = const Value.absent(),
                Value<double?> weatherDewPointC = const Value.absent(),
                Value<DateTime?> weatherAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MoistureReadingsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                roomName: roomName,
                spot: spot,
                material: material,
                value: value,
                unit: unit,
                dryTarget: dryTarget,
                notes: notes,
                takenAt: takenAt,
                takenBy: takenBy,
                weatherTempC: weatherTempC,
                weatherHumidity: weatherHumidity,
                weatherDewPointC: weatherDewPointC,
                weatherAt: weatherAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String jobId,
                Value<String?> roomName = const Value.absent(),
                Value<String?> spot = const Value.absent(),
                Value<String?> material = const Value.absent(),
                required double value,
                Value<String> unit = const Value.absent(),
                Value<double?> dryTarget = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime takenAt,
                Value<String?> takenBy = const Value.absent(),
                Value<double?> weatherTempC = const Value.absent(),
                Value<double?> weatherHumidity = const Value.absent(),
                Value<double?> weatherDewPointC = const Value.absent(),
                Value<DateTime?> weatherAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MoistureReadingsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                jobId: jobId,
                roomName: roomName,
                spot: spot,
                material: material,
                value: value,
                unit: unit,
                dryTarget: dryTarget,
                notes: notes,
                takenAt: takenAt,
                takenBy: takenBy,
                weatherTempC: weatherTempC,
                weatherHumidity: weatherHumidity,
                weatherDewPointC: weatherDewPointC,
                weatherAt: weatherAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MoistureReadingsTable, MoistureReading>(table),
                  $$MoistureReadingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({jobId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (jobId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.jobId,
                        referencedTable: $$MoistureReadingsTableReferences
                            ._jobIdTable(db),
                        referencedColumn: $$MoistureReadingsTableReferences
                            ._jobIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MoistureReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MoistureReadingsTable,
      MoistureReading,
      $$MoistureReadingsTableFilterComposer,
      $$MoistureReadingsTableOrderingComposer,
      $$MoistureReadingsTableAnnotationComposer,
      $$MoistureReadingsTableCreateCompanionBuilder,
      $$MoistureReadingsTableUpdateCompanionBuilder,
      (MoistureReading, $$MoistureReadingsTableReferences),
      MoistureReading,
      PrefetchHooks Function({bool jobId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$JobsTableTableManager get jobs => $$JobsTableTableManager(_db, _db.jobs);
  $$RoomsTableTableManager get rooms =>
      $$RoomsTableTableManager(_db, _db.rooms);
  $$PhotosTableTableManager get photos =>
      $$PhotosTableTableManager(_db, _db.photos);
  $$ChecklistItemsTableTableManager get checklistItems =>
      $$ChecklistItemsTableTableManager(_db, _db.checklistItems);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
  $$JobAssignmentsTableTableManager get jobAssignments =>
      $$JobAssignmentsTableTableManager(_db, _db.jobAssignments);
  $$AffectedItemsTableTableManager get affectedItems =>
      $$AffectedItemsTableTableManager(_db, _db.affectedItems);
  $$CustomerSelectionsTableTableManager get customerSelections =>
      $$CustomerSelectionsTableTableManager(_db, _db.customerSelections);
  $$TimeEntriesTableTableManager get timeEntries =>
      $$TimeEntriesTableTableManager(_db, _db.timeEntries);
  $$EquipmentLogsTableTableManager get equipmentLogs =>
      $$EquipmentLogsTableTableManager(_db, _db.equipmentLogs);
  $$SignaturesTableTableManager get signatures =>
      $$SignaturesTableTableManager(_db, _db.signatures);
  $$MoistureReadingsTableTableManager get moistureReadings =>
      $$MoistureReadingsTableTableManager(_db, _db.moistureReadings);
}

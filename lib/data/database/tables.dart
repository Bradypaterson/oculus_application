import 'package:drift/drift.dart';

/// Columns every synced table shares.
/// - String UUID ids: created on-device, so no server round-trip is needed offline.
/// - updatedAt: used for last-write-wins conflict handling.
/// - deletedAt: soft delete, so deletions can sync instead of just vanishing.
/// - syncStatus: 'pending' | 'synced' | 'conflict'
mixin SyncColumns on Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt =>
      dateTime().clientDefault(() => DateTime.now().toUtc())();
  DateTimeColumn get updatedAt =>
      dateTime().clientDefault(() => DateTime.now().toUtc())();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {id};
}

class Jobs extends Table with SyncColumns {
  TextColumn get claimNumber => text().nullable()();
  TextColumn get clientName => text()();
  TextColumn get clientPhone => text().nullable()();
  TextColumn get propertyAddress => text()();
  // The WORK TYPE id (demo, restoration, build, emergency, or an owner-made one).
  // The column keeps its old name so existing data still works.
  TextColumn get lossType => text()();
  // Job type id: residential, industrial, or an owner-made one.
  TextColumn get jobCategory =>
      text().withDefault(const Constant('residential'))();
  // low | normal | urgent
  TextColumn get priority => text().withDefault(const Constant('normal'))();
  // not_started | pending | completed
  TextColumn get status =>
      text().withDefault(const Constant('not_started'))();
  // Scheduled window. Drawn as a block on the calendar.
  DateTimeColumn get startAt => dateTime().nullable()();
  DateTimeColumn get endAt => dateTime().nullable()();
  TextColumn get branch => text().nullable()();
  TextColumn get insuranceCarrier => text().nullable()();
  TextColumn get adjusterName => text().nullable()();
  TextColumn get crewLeadId => text().nullable()();
  BoolColumn get pinnedOffline =>
      boolean().withDefault(const Constant(false))();
  // Free-text notes about the job (added in schema v4).
  TextColumn get notes => text().nullable()();
  // Every labeled address as JSON (added in schema v8). propertyAddress always
  // holds the main one (the risk location). See features/jobs/job_address.dart.
  TextColumn get addressesJson => text().nullable()();
  // Outdoor weather when the job was created (added in schema v8). Written
  // once and never updated.
  RealColumn get weatherTempC => real().nullable()();
  RealColumn get weatherHumidity => real().nullable()();
  RealColumn get weatherDewPointC => real().nullable()();
  DateTimeColumn get weatherAt => dateTime().nullable()();
  TextColumn get weatherPlace => text().nullable()();
  // The homeowner agreed to photos, scans and voice notes (added in schema v9):
  // who agreed, who recorded it, and when. All null = not recorded.
  TextColumn get consentName => text().nullable()();
  TextColumn get consentBy => text().nullable()();
  DateTimeColumn get consentAt => dateTime().nullable()();
}

class Rooms extends Table with SyncColumns {
  TextColumn get jobId => text().references(Jobs, #id)();
  TextColumn get name => text()();
  RealColumn get lengthFt => real().nullable()();
  RealColumn get widthFt => real().nullable()();
  RealColumn get heightFt => real().withDefault(const Constant(8.0))();
  IntColumn get doorCount => integer().withDefault(const Constant(0))();
  IntColumn get windowCount => integer().withDefault(const Constant(0))();
  // Flood cut height, e.g. 2 or 4 ft
  RealColumn get cutHeightFt => real().nullable()();
  // manual | lidar
  TextColumn get scanSource => text().withDefault(const Constant('manual'))();
  // Raw RoomPlan export (JSON/USDZ) stored on device until uploaded
  TextColumn get scanDataPath => text().nullable()();
  // Added in schema v7. Areas are in square feet, lengths in feet.
  TextColumn get usdzPath => text().nullable()();
  RealColumn get floorAreaSqFt => real().nullable()();
  RealColumn get wallAreaSqFt => real().nullable()();
  RealColumn get perimeterFt => real().nullable()();
  // The 2D plan as JSON (see features/rooms/room_geometry.dart).
  TextColumn get planJson => text().nullable()();
  // Spoken or typed notes about the room (added in schema v9).
  TextColumn get notes => text().nullable()();
}

/// Which people are working a job. The name is stored too so it can be
/// shown offline without looking the person up.
class JobAssignments extends Table with SyncColumns {
  TextColumn get jobId => text().references(Jobs, #id)();
  TextColumn get userId => text()();
  TextColumn get displayName => text()();
}

class Photos extends Table with SyncColumns {
  TextColumn get jobId => text().references(Jobs, #id)();
  TextColumn get roomId => text().nullable().references(Rooms, #id)();
  // before | during | after | damage | equipment
  TextColumn get category => text()();
  TextColumn get caption => text().nullable()();
  TextColumn get localPath => text()();
  TextColumn get remotePath => text().nullable()();
  DateTimeColumn get takenAt => dateTime()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  // pending | uploading | uploaded | failed
  TextColumn get uploadStatus =>
      text().withDefault(const Constant('pending'))();
  // Display name of who took it (added in schema v4).
  TextColumn get takenBy => text().nullable()();
  // Optional room label, e.g. "Kitchen" (added in schema v6).
  TextColumn get roomName => text().nullable()();
  // Set when the photo belongs to an affected item (added in schema v8).
  TextColumn get itemId => text().nullable()();
}

/// Damaged or non-salvageable contents on a job (added in schema v8).
/// Their pictures are rows in Photos with itemId set.
class AffectedItems extends Table with SyncColumns {
  TextColumn get jobId => text().references(Jobs, #id)();
  TextColumn get name => text()();
  // furniture, electronics, ... (see features/items/affected_item_repository.dart)
  TextColumn get category => text()();
  // damaged | non_salvageable
  TextColumn get condition => text()();
  IntColumn get quantity => integer().withDefault(const Constant(1))();
  TextColumn get roomName => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get recordedBy => text().nullable()();
}

/// Materials the customer picked: flooring, tile, paint... (schema v8).
class CustomerSelections extends Table with SyncColumns {
  TextColumn get jobId => text().references(Jobs, #id)();
  // flooring, tile, baseboard, paint, ...
  TextColumn get kind => text()();
  TextColumn get roomName => text().nullable()();
  TextColumn get product => text().nullable()();
  TextColumn get brand => text().nullable()();
  TextColumn get colorName => text().nullable()();
  TextColumn get colorCode => text().nullable()();
  TextColumn get finish => text().nullable()();
  TextColumn get quantity => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get recordedBy => text().nullable()();
}

class ChecklistItems extends Table with SyncColumns {
  TextColumn get jobId => text().references(Jobs, #id)();
  // Which SOP template this came from, e.g. 'water_loss_v1'
  TextColumn get templateKey => text()();
  TextColumn get title => text()();
  // Group heading shown in the checklist, e.g. "Mitigation".
  TextColumn get section => text().withDefault(const Constant(''))();
  // none | note | photo
  TextColumn get proof => text().withDefault(const Constant('none'))();
  TextColumn get note => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isCritical => boolean().withDefault(const Constant(false))();
  BoolColumn get requiresPhoto =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get completedAt => dateTime().nullable()();
  TextColumn get completedBy => text().nullable()();
  TextColumn get proofPhotoId => text().nullable().references(Photos, #id)();
}

/// The signed-in person's own check-ins (added in schema v10). Other people's
/// hours and all pay stay on the server.
@DataClassName('TimeEntry')
class TimeEntries extends Table with SyncColumns {
  TextColumn get userId => text()();
  DateTimeColumn get clockInAt => dateTime()();
  // Null while still checked in.
  DateTimeColumn get clockOutAt => dateTime().nullable()();
  // The job they were on, or null (added in schema v11). Not a foreign key, so
  // hours never depend on the job being on this phone.
  TextColumn get jobId => text().nullable()();
  // Forgot to check out and typed the time later.
  BoolColumn get outTyped => boolean().withDefault(const Constant(false))();
}

/// Drying equipment at a job, one row per unit (added in schema v11).
class EquipmentLogs extends Table with SyncColumns {
  TextColumn get jobId => text().references(Jobs, #id)();
  // air_mover, dehumidifier, ... (see features/equipment)
  TextColumn get kind => text()();
  // Serial or unit number
  TextColumn get label => text().nullable()();
  TextColumn get roomName => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get placedAt => dateTime()();
  TextColumn get placedBy => text().nullable()();
  // Null while still on site.
  DateTimeColumn get removedAt => dateTime().nullable()();
  TextColumn get removedBy => text().nullable()();
}

/// Forms signed on the phone (added in schema v11). Never edited after signing.
class Signatures extends Table with SyncColumns {
  TextColumn get jobId => text().references(Jobs, #id)();
  // consent | work_authorization
  TextColumn get kind => text()();
  TextColumn get title => text()();
  // The exact wording that was signed
  TextColumn get body => text()();
  TextColumn get signerName => text()();
  // The drawn signature (see features/signatures/signature_strokes.dart)
  TextColumn get strokes => text()();
  TextColumn get witnessedBy => text().nullable()();
  DateTimeColumn get signedAt => dateTime()();
}

/// One moisture meter reading (added in schema v12). Readings with the same
/// room, spot and material are followed over time.
class MoistureReadings extends Table with SyncColumns {
  TextColumn get jobId => text().references(Jobs, #id)();
  TextColumn get roomName => text().nullable()();
  // "North wall, 6 in up"
  TextColumn get spot => text().nullable()();
  TextColumn get material => text().nullable()();
  RealColumn get value => real()();
  // percent | scale (the meter's own numbers)
  TextColumn get unit => text().withDefault(const Constant('percent'))();
  RealColumn get dryTarget => real().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get takenAt => dateTime()();
  TextColumn get takenBy => text().nullable()();
  // Outdoors at the job when it was taken. Empty if there was no signal.
  RealColumn get weatherTempC => real().nullable()();
  RealColumn get weatherHumidity => real().nullable()();
  RealColumn get weatherDewPointC => real().nullable()();
  DateTimeColumn get weatherAt => dateTime().nullable()();
}

/// Outbound changes waiting to be pushed to the cloud, in order.
class SyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get entityTable => text()();
  TextColumn get entityId => text()();
  // insert | update | delete
  TextColumn get operation => text()();
  TextColumn get payload => text()(); // JSON snapshot of the row
  DateTimeColumn get queuedAt =>
      dateTime().clientDefault(() => DateTime.now().toUtc())();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
}

/// The three roles every company uses. A person's role is picked when their
/// account is created. Check permissions in the UI with e.g.
/// `user.role.canManageJobs`. (The database enforces the important ones too.)
enum UserRole {
  // Order matters: lowest to highest. Code compares `.index` to decide who
  // outranks whom.
  employee('employee', 'Employee'),
  manager('manager', 'Manager'),
  owner('owner', 'Owner');

  const UserRole(this.dbValue, this.label);

  /// What is stored in the database.
  final String dbValue;
  final String label;

  /// Unknown values fall back to the least-privileged role.
  static UserRole fromDb(String? value) => UserRole.values.firstWhere(
        (r) => r.dbValue == value,
        orElse: () => UserRole.employee,
      );

  /// Employees only see jobs assigned to them; everyone else sees all.
  bool get canViewAllJobs => this != UserRole.employee;

  /// Creating, editing and deleting jobs.
  bool get canManageJobs => this != UserRole.employee;

  /// The "New job" button in the bottom bar on Home.
  bool get canQuickCreateJobs => this == UserRole.owner;

  /// Adding rooms to a job, by LiDAR scan or typed measurements.
  bool get canAddRooms => this == UserRole.owner;

  /// Checking in and out of work.
  bool get canClockIn => this != UserRole.owner;

  /// Everyone's hours, hourly rates and pay.
  bool get canSeeHours => this == UserRole.owner;

  /// Rate presets and estimate exports.
  bool get canEditRates => this != UserRole.employee;
  bool get canExportEstimates => this != UserRole.employee;

  /// Changing the lists (job types, work types, checklist templates): owners only.
  bool get canEditSettings => this == UserRole.owner;

  /// Opening the Manage Users screen.
  bool get canManageUsers => this != UserRole.employee;

  /// Roles this role may give to a new account in its own company.
  List<UserRole> get assignableRoles => switch (this) {
        UserRole.owner => [UserRole.manager, UserRole.employee],
        UserRole.manager => [UserRole.employee],
        UserRole.employee => const [],
      };
}

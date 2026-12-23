import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../checklists/checklist_repository.dart';
import '../checklists/job_checklist_screen.dart';
import '../consent/homeowner_consent.dart';
import '../equipment/equipment_repository.dart';
import '../equipment/job_equipment_screen.dart';
import '../items/affected_item_repository.dart';
import '../moisture/job_moisture_screen.dart';
import '../moisture/moisture_repository.dart';
import '../photos/job_photos_screen.dart';
import '../photos/job_photos_section.dart';
import '../report/job_report_screen.dart';
import '../selections/job_selections_screen.dart';
import '../selections/selection_repository.dart';
import '../settings/preferences.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import '../signatures/signed_forms_card.dart';
import '../time/job_labour_card.dart';
import '../rooms/job_rooms_screen.dart';
import '../rooms/room_repository.dart';
import 'job_address.dart';
import 'job_contact_card.dart';
import 'job_crew_section.dart';
import 'job_form_screen.dart';
import 'job_repository.dart';
import 'job_status.dart';

/// Everything about one job.
/// Owners and managers can edit details (all at once from the top, or one part
/// by tapping it), change status and delete.
/// Employees can view, add photos and check checklist steps off.
class JobDetailScreen extends ConsumerWidget {
  const JobDetailScreen({super.key, required this.jobId});

  final String jobId;

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete job?'),
        content: const Text('This removes the job from the schedule.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(jobRepositoryProvider).softDelete(jobId);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobAsync = ref.watch(jobProvider(jobId));
    final role = ref.watch(authControllerProvider).user?.role;
    final canManage = role?.canManageJobs ?? false;
    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();

    if (jobAsync.isLoading && !jobAsync.hasValue) {
      return Scaffold(
        appBar: AppBar(title: const Text('Job')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final job = jobAsync.value;
    if (job == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Job')),
        body: const Center(child: Text('This job no longer exists.')),
      );
    }

    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final urgent = settings.isUrgent(job.lossType);
    final progress = ref.watch(checklistProgressProvider).value?[job.id];
    final status = job.jobStatus;

    final editIcon = Icon(Icons.edit_outlined,
        size: 18, color: theme.colorScheme.onSurfaceVariant);

    Widget notSet() => Text('Not set',
        style: TextStyle(color: theme.disabledColor, fontStyle: FontStyle.italic));

    /// Opens the form for one part of the job, or all of it. Null for
    /// employees, who can't change details.
    VoidCallback? edit([JobSection? part]) => canManage
        ? () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => JobFormScreen(job: job, section: part),
              ),
            )
        : null;

    /// One label/value row. Employees do not see empty rows. [part] is what
    /// tapping it edits; press and hold still selects the text to copy.
    Widget? row(IconData icon, String label, String? value,
        [JobSection? part]) {
      final empty = value == null || value.trim().isEmpty;
      if (empty && !canManage) return null;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.bodySmall),
                  empty ? notSet() : SelectableText(value,
                          onTap: part == null ? null : edit(part)),
                ],
              ),
            ),
          ],
        ),
      );
    }

    /// A card of rows. With [part], owners and managers can tap it to edit.
    Widget section(String title, List<Widget?> rows, [JobSection? part]) {
      final shown = rows.whereType<Widget>().toList();
      if (shown.isEmpty) return const SizedBox.shrink();
      final onTap = part == null ? null : edit(part);
      return Card(
        margin: const EdgeInsets.only(bottom: 12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(title, style: theme.textTheme.titleMedium),
                    ),
                    if (onTap != null) editIcon,
                  ],
                ),
                const SizedBox(height: 4),
                ...shown,
              ],
            ),
          ),
        ),
      );
    }

    final duration = (job.startAt != null && job.endAt != null)
        ? job.endAt!.difference(job.startAt!)
        : null;
    String? durationText;
    if (duration != null && !duration.isNegative) {
      final days = duration.inDays;
      final hours = duration.inHours % 24;
      durationText = [
        if (days > 0) '$days day${days == 1 ? '' : 's'}',
        if (hours > 0) '$hours hr',
        if (days == 0 && hours == 0) '${duration.inMinutes} min',
      ].join(' ');
    }

    final statusChip = Chip(
      avatar: CircleAvatar(backgroundColor: status.color, radius: 6),
      label: Text(status.label),
      visualDensity: VisualDensity.compact,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Job details'),
        actions: [
          if (canManage) ...[
            TextButton.icon(
              onPressed: edit(),
              icon: const Icon(Icons.edit_outlined, size: 20),
              label: const Text('Edit all'),
              // Readable on the bar whatever color it is.
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.onSurface,
              ),
            ),
            IconButton(
              tooltip: 'Job report',
              icon: const Icon(Icons.picture_as_pdf_outlined),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => JobReportScreen(jobId: job.id),
                ),
              ),
            ),
            IconButton(
              tooltip: 'Delete job',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _delete(context, ref),
            ),
          ],
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (urgent)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: emergencyColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    'EMERGENCY JOB',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ],
              ),
            ),
          // Header
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            clipBehavior: Clip.antiAlias,
            shape: urgent
                ? RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: emergencyColor, width: 2),
                  )
                : null,
            child: InkWell(
              onTap: edit(JobSection.overview),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(job.clientName,
                              style: theme.textTheme.headlineSmall),
                        ),
                        if (canManage) editIcon,
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(job.propertyAddress),
                    const SizedBox(height: 4),
                    Text(
                      '${settings.categoryLabel(job.jobCategory)} • '
                      '${settings.workTypeLabel(job.lossType)}',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    if (canManage)
                      PopupMenuButton<JobStatus>(
                        tooltip: 'Change status',
                        onSelected: (s) => ref
                            .read(jobRepositoryProvider)
                            .setStatus(job.id, s),
                        itemBuilder: (_) => [
                          for (final s in JobStatus.values)
                            PopupMenuItem(
                              value: s,
                              child: Row(
                                children: [
                                  CircleAvatar(backgroundColor: s.color, radius: 6),
                                  const SizedBox(width: 8),
                                  Text(s.label),
                                ],
                              ),
                            ),
                        ],
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            statusChip,
                            const Icon(Icons.arrow_drop_down),
                          ],
                        ),
                      )
                    else
                      statusChip,
                  ],
                ),
              ),
            ),
          ),
          JobContactCard(job: job, canManage: canManage),
          JobCrewSection(jobId: job.id),
          HomeownerConsentCard(job: job, canManage: canManage),
          if (canManage) SignedFormsCard(job: job),
          if (role?.canSeeHours ?? false) JobLabourCard(jobId: job.id),
          // Checklist
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.checklist),
              title: const Text('Checklist'),
              subtitle: progress == null || progress.total == 0
                  ? const Text('No steps yet')
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        LinearProgressIndicator(
                          value: progress.done / progress.total,
                          minHeight: 6,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        const SizedBox(height: 4),
                        Text('${progress.done} of ${progress.total} done'),
                      ],
                    ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => JobChecklistScreen(job: job),
                ),
              ),
            ),
          ),
          // Everyone can look. Only the owner adds rooms; managers can edit them.
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.view_in_ar),
              title: const Text('Rooms'),
              subtitle: Text(() {
                final n = ref.watch(roomCountsProvider).value?[job.id] ?? 0;
                if (n == 0) {
                  final canAdd = ref
                          .watch(authControllerProvider)
                          .user
                          ?.role
                          .canAddRooms ??
                      false;
                  return canAdd ? 'Scan or measure rooms' : 'No rooms yet';
                }
                return '$n room${n == 1 ? '' : 's'}';
              }()),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => JobRoomsScreen(jobId: job.id),
                ),
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.air),
              title: const Text('Equipment'),
              subtitle: Text(() {
                final all = ref.watch(jobEquipmentProvider(job.id)).value ??
                    const <EquipmentLog>[];
                if (all.isEmpty) return 'Air movers, dehumidifiers';
                final out = all.where((e) => e.removedAt == null).length;
                return out == 0 ? 'All picked up' : '$out on site';
              }()),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => JobEquipmentScreen(jobId: job.id),
                ),
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.water_drop_outlined),
              title: const Text('Moisture readings'),
              subtitle: Text(() {
                final spots = moistureSpots(
                  ref.watch(jobMoistureProvider(job.id)).value ??
                      const <MoistureReading>[],
                );
                if (spots.isEmpty) return 'No readings yet';
                final known = spots.where((s) => s.dry != null).length;
                final dry = spots.where((s) => s.dry ?? false).length;
                return [
                  '${spots.length} spot${spots.length == 1 ? '' : 's'}',
                  if (known > 0) '$dry of $known dry',
                ].join(' • ');
              }()),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => JobMoistureScreen(jobId: job.id),
                ),
              ),
            ),
          ),
          // Photos
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: JobPhotosSection(jobId: job.id),
          ),
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.chair_outlined),
              title: const Text('Affected items'),
              subtitle: Text(() {
                final items = ref.watch(jobItemsProvider(job.id)).value ??
                    const <AffectedItem>[];
                if (items.isEmpty) return 'Damaged or non-salvageable contents';
                final lost =
                    items.where((i) => i.condition == 'non_salvageable').length;
                return '${items.length - lost} damaged, $lost non-salvageable';
              }()),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => JobPhotosScreen(jobId: job.id, initialTab: 1),
                ),
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.format_paint_outlined),
              title: const Text('Customer selections'),
              subtitle: Text(() {
                final n = ref.watch(selectionCountsProvider).value?[job.id] ?? 0;
                return n == 0
                    ? 'Flooring, tile, baseboards, paint'
                    : '$n selection${n == 1 ? '' : 's'}';
              }()),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => JobSelectionsScreen(jobId: job.id),
                ),
              ),
            ),
          ),
          section('Schedule', [
            row(Icons.play_arrow_outlined, 'Starts',
                job.startAt == null
                    ? null
                    : DateFormat('EEE, MMM d, y • h:mm a').format(job.startAt!), JobSection.schedule),
            row(Icons.stop_outlined, 'Ends',
                job.endAt == null
                    ? null
                    : DateFormat('EEE, MMM d, y • h:mm a').format(job.endAt!), JobSection.schedule),
            row(Icons.timelapse, 'Length', durationText, JobSection.schedule),
          ], JobSection.schedule),
          section('Property & claim', [
            for (final a in job.addresses)
              row(
                a.label == riskLocationLabel
                    ? Icons.location_on_outlined
                    : Icons.home_outlined,
                a.label,
                a.address, JobSection.property),
            row(Icons.confirmation_number_outlined, 'Claim number',
                job.claimNumber, JobSection.property),
            row(Icons.business_outlined, 'Branch', job.branch, JobSection.property),
          ], JobSection.property),
          section('Weather when the job was created', [
            if (job.weatherAt == null)
              row(Icons.cloud_outlined, 'Outdoor conditions', 'Not recorded')
            else ...[
              row(Icons.thermostat, 'Outdoor temperature',
                  job.weatherTempC == null ? null : units.temp(job.weatherTempC!)),
              row(Icons.water_drop_outlined, 'Relative humidity',
                  job.weatherHumidity == null
                      ? null
                      : '${job.weatherHumidity!.round()}%'),
              row(Icons.dew_point, 'Dew point',
                  job.weatherDewPointC == null
                      ? null
                      : units.temp(job.weatherDewPointC!)),
              row(Icons.schedule, 'Conditions at',
                  DateFormat('MMM d, y • h:mm a').format(job.weatherAt!)),
              row(Icons.place_outlined, 'Area', job.weatherPlace),
              row(Icons.info_outline, 'Source', 'MET Norway (CC BY 4.0)'),
            ],
          ]),
          section('Client & insurance', [
            row(Icons.person_outline, 'Client', job.clientName, JobSection.client),
            row(Icons.phone_outlined, 'Phone', job.clientPhone, JobSection.client),
            row(Icons.shield_outlined, 'Insurance carrier',
                job.insuranceCarrier, JobSection.client),
            row(Icons.badge_outlined, 'Adjuster', job.adjusterName, JobSection.client),
          ], JobSection.client),
          section(
            'Notes',
            [row(Icons.notes, 'Job notes', job.notes, JobSection.notes)],
            JobSection.notes,
          ),
          section('Record', [
            row(Icons.add_circle_outline, 'Created',
                DateFormat('MMM d, y • h:mm a').format(job.createdAt)),
            row(Icons.update, 'Last updated',
                DateFormat('MMM d, y • h:mm a').format(job.updatedAt)),
            row(Icons.cloud_off_outlined, 'Sync',
                job.syncStatus == 'synced' ? 'Synced' : 'Saved on this device'),
          ]),
        ],
      ),
    );
  }
}

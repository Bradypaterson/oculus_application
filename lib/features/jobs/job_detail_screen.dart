import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../checklists/checklist_repository.dart';
import '../checklists/job_checklist_screen.dart';
import '../photos/job_photos_section.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import '../rooms/job_rooms_screen.dart';
import '../rooms/room_repository.dart';
import 'job_crew_section.dart';
import 'job_form_screen.dart';
import 'job_repository.dart';
import 'job_status.dart';

/// Everything about one job.
/// Owners and managers can edit details, change status and delete.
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
    final canManage =
        ref.watch(authControllerProvider).user?.role.canManageJobs ?? false;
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
    final urgent = settings.isUrgent(job.lossType);
    final progress = ref.watch(checklistProgressProvider).value?[job.id];
    final status = job.jobStatus;

    Widget notSet() => Text('Not set',
        style: TextStyle(color: theme.disabledColor, fontStyle: FontStyle.italic));

    /// One label/value row. Employees do not see empty rows.
    Widget? row(IconData icon, String label, String? value) {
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
                  empty ? notSet() : SelectableText(value!),
                ],
              ),
            ),
          ],
        ),
      );
    }

    Widget section(String title, List<Widget?> rows) {
      final shown = rows.whereType<Widget>().toList();
      if (shown.isEmpty) return const SizedBox.shrink();
      return Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              ...shown,
            ],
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
            IconButton(
              tooltip: 'Edit job',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => JobFormScreen(job: job)),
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
            shape: urgent
                ? RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: emergencyColor, width: 2),
                  )
                : null,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(job.clientName, style: theme.textTheme.headlineSmall),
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
          JobCrewSection(jobId: job.id),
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
          if (canManage)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const Icon(Icons.view_in_ar),
                title: const Text('Rooms'),
                subtitle: Text(() {
                  final n = ref.watch(roomCountsProvider).value?[job.id] ?? 0;
                  return n == 0
                      ? 'Scan or measure rooms'
                      : '$n room${n == 1 ? '' : 's'}';
                }()),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => JobRoomsScreen(jobId: job.id),
                  ),
                ),
              ),
            ),
          // Photos
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: JobPhotosSection(jobId: job.id),
          ),
          section('Schedule', [
            row(Icons.play_arrow_outlined, 'Starts',
                job.startAt == null
                    ? null
                    : DateFormat('EEE, MMM d, y • h:mm a').format(job.startAt!)),
            row(Icons.stop_outlined, 'Ends',
                job.endAt == null
                    ? null
                    : DateFormat('EEE, MMM d, y • h:mm a').format(job.endAt!)),
            row(Icons.timelapse, 'Length', durationText),
          ]),
          section('Property & claim', [
            row(Icons.home_outlined, 'Address', job.propertyAddress),
            row(Icons.confirmation_number_outlined, 'Claim number',
                job.claimNumber),
            row(Icons.business_outlined, 'Branch', job.branch),
          ]),
          section('Client & insurance', [
            row(Icons.person_outline, 'Client', job.clientName),
            row(Icons.phone_outlined, 'Phone', job.clientPhone),
            row(Icons.shield_outlined, 'Insurance carrier',
                job.insuranceCarrier),
            row(Icons.badge_outlined, 'Adjuster', job.adjusterName),
          ]),
          section('Notes', [row(Icons.notes, 'Job notes', job.notes)]),
          section('Record', [
            row(Icons.add_circle_outline, 'Created',
                DateFormat('MMM d, y • h:mm a').format(job.createdAt)),
            row(Icons.update, 'Last updated',
                DateFormat('MMM d, y • h:mm a').format(job.updatedAt)),
            row(Icons.cloud_off_outlined, 'Sync',
                job.syncStatus == 'synced' ? 'Synced' : 'Saved on this device'),
          ]),
          if (!canManage)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'You can add photos and check off checklist steps. '
                'Ask a manager or owner to change job details.',
                style: theme.textTheme.bodySmall,
              ),
            ),
        ],
      ),
    );
  }
}

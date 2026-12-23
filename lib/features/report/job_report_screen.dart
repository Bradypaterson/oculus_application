import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../equipment/equipment_repository.dart';
import '../items/affected_item_repository.dart';
import '../jobs/job_repository.dart';
import '../moisture/moisture_repository.dart';
import '../photos/photo_repository.dart';
import '../rooms/room_repository.dart';
import '../selections/selection_repository.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import '../signatures/signature_repository.dart';
import 'job_report.dart';

enum _Part {
  rooms('Rooms and measurements'),
  items('Affected items'),
  equipment('Equipment and days'),
  moisture('Moisture readings'),
  photos('Photos'),
  forms('Signed forms'),
  selections('Customer selections'),
  notes('Job notes');

  const _Part(this.label);
  final String label;
}

/// Owners and managers: choose what goes in, then make one PDF of the job.
class JobReportScreen extends ConsumerStatefulWidget {
  const JobReportScreen({super.key, required this.jobId});

  final String jobId;

  @override
  ConsumerState<JobReportScreen> createState() => _JobReportScreenState();
}

class _JobReportScreenState extends ConsumerState<JobReportScreen> {
  // Selections and notes are often internal, so they start off.
  final _on = {
    _Part.rooms,
    _Part.items,
    _Part.equipment,
    _Part.moisture,
    _Part.photos,
    _Part.forms,
  };
  bool _busy = false;
  String _progress = '';

  Future<void> _create(Job job, Map<_Part, List<Object?>> data) async {
    setState(() {
      _busy = true;
      _progress = 'Making the report...';
    });
    List<T> part<T>(_Part p) =>
        _on.contains(p) ? data[p]!.cast<T>() : <T>[];

    final messenger = ScaffoldMessenger.of(context);
    final settings =
        ref.read(settingsProvider).value ?? CompanySettings.defaults();
    final photos = part<Photo>(_Part.photos);
    final files = ref.read(photoRepositoryProvider);
    try {
      final result = await buildJobReport(
        ReportContent(
          job: job,
          companyName: ref.read(authControllerProvider).user?.companyName ?? '',
          jobType: '${settings.categoryLabel(job.jobCategory)}, '
              '${settings.workTypeLabel(job.lossType)}',
          rooms: part<Room>(_Part.rooms),
          items: part<AffectedItem>(_Part.items),
          equipment: part<EquipmentLog>(_Part.equipment),
          moisture: part<MoistureReading>(_Part.moisture),
          selections: part<CustomerSelection>(_Part.selections),
          photos: photos,
          signatures: part<Signature>(_Part.forms),
          includeNotes: _on.contains(_Part.notes),
        ),
        loadPhoto: files.localFileFor,
        onPhoto: (n) {
          if (mounted) {
            setState(() => _progress = 'Photo $n of ${photos.length}');
          }
        },
      );
      if (!mounted) return;

      final gone = result.missingPhotos;
      if (gone > 0) {
        final goOn = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text('$gone photo${gone == 1 ? '' : 's'} missing'),
            content: const Text(
              "They couldn't be downloaded, so they aren't in the report. "
              'Check your connection and try again, or share it without them.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Share anyway'),
              ),
            ],
          ),
        );
        if (goOn != true) return;
      }

      final name =
          job.clientName.replaceAll(RegExp(r'[^A-Za-z0-9 ]'), '').trim();
      await Printing.sharePdf(
        bytes: result.bytes,
        filename: 'Job report ${name.isEmpty ? 'job' : name}.pdf',
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text('Could not make the report: $e')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.jobId;
    final job = ref.watch(jobProvider(id)).value;
    final photos = ref.watch(jobPhotosProvider(id)).value ?? const <Photo>[];
    final data = <_Part, List<Object?>>{
      _Part.rooms: ref.watch(jobRoomsProvider(id)).value ?? const [],
      _Part.items: ref.watch(jobItemsProvider(id)).value ?? const [],
      _Part.equipment: ref.watch(jobEquipmentProvider(id)).value ?? const [],
      _Part.moisture: ref.watch(jobMoistureProvider(id)).value ?? const [],
      _Part.photos: photos.reversed.toList(), // oldest first
      _Part.forms:
          (ref.watch(jobSignaturesProvider(id)).value ?? const <Signature>[])
              .reversed
              .toList(),
      _Part.selections:
          ref.watch(jobSelectionsProvider(id)).value ?? const [],
      _Part.notes: [if (job?.notes?.trim().isNotEmpty ?? false) job!.notes],
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Job report')),
      body: job == null
          ? const Center(child: Text('This job no longer exists.'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(job.clientName,
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 4),
                const Text('Choose what goes in. Room notes are never included.'),
                const SizedBox(height: 12),
                Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      for (final p in _Part.values)
                        SwitchListTile(
                          title: Text(p.label),
                          subtitle: Text(data[p]!.isEmpty
                              ? 'Nothing on this job yet'
                              : p == _Part.notes
                                  ? 'Check them before sending'
                                  : '${data[p]!.length}'),
                          value: _on.contains(p) && data[p]!.isNotEmpty,
                          onChanged: _busy || data[p]!.isEmpty
                              ? null
                              : (v) => setState(
                                  () => v ? _on.add(p) : _on.remove(p)),
                        ),
                    ],
                  ),
                ),
              ],
            ),
      bottomNavigationBar: job == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton.icon(
                  onPressed: _busy ? null : () => _create(job, data),
                  icon: _busy
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.picture_as_pdf_outlined),
                  label: Text(_busy ? _progress : 'Create PDF'),
                ),
              ),
            ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_controller.dart';
import 'hours_repository.dart';
import 'pay_period.dart';
import 'time_widgets.dart';

/// Everyone's hours on one job, all time. Owners only (the server checks).
final jobHoursProvider = FutureProvider.autoDispose
    .family<List<PersonHours>, String>((ref, jobId) {
  final companyId =
      ref.watch(authControllerProvider.select((s) => s.user?.companyId)) ?? '';
  return ref.watch(hoursRepositoryProvider).loadJob(companyId, jobId);
});

/// Owners: hours and labour cost so far on this job.
class JobLabourCard extends ConsumerWidget {
  const JobLabourCard({super.key, required this.jobId});

  final String jobId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hours = ref.watch(jobHoursProvider(jobId));
    final people = hours.value;

    final String detail;
    if (people == null) {
      detail = hours.hasError ? '${hours.error}' : 'Loading...';
    } else if (people.isEmpty) {
      detail = 'No hours on this job yet';
    } else {
      final minutes = people.fold(0, (sum, p) => sum + p.minutes);
      final cost = people.fold(0.0, (sum, p) => sum + p.pay.amount);
      detail = '${formatMinutes(minutes)} • ${formatMoney(cost)}'
          '${people.any((p) => p.pay.missingRate) ? ' (some have no rate)' : ''}';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        leading: const Icon(Icons.schedule),
        title: const Text('Labour'),
        subtitle: Text(detail),
        shape: const Border(),
        children: [
          for (final p in people ?? const <PersonHours>[])
            ListTile(
              dense: true,
              title: Text(p.name),
              subtitle: p.checkedIn ? const Text('Here now') : null,
              trailing: Text(
                '${formatMinutes(p.minutes)}   '
                '${p.pay.missingRate ? 'No rate' : formatMoney(p.pay.amount)}',
              ),
            ),
        ],
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../jobs/job_repository.dart';

bool hasHomeownerConsent(Job job) => job.consentAt != null;

/// True if the homeowner's consent is on record. If it isn't, asks for it now.
Future<bool> ensureHomeownerConsent(
  BuildContext context,
  WidgetRef ref,
  Job job,
) async {
  if (hasHomeownerConsent(job)) return true;
  final repo = ref.read(jobRepositoryProvider);
  final user = ref.read(authControllerProvider).user;
  if (user == null) return false;

  final name = await showDialog<String>(
    context: context,
    builder: (_) => _ConsentDialog(clientName: job.clientName),
  );
  if (name == null) return false;
  await repo.setConsent(job.id, agreedBy: name, recordedBy: user.displayName);
  return true;
}

class _ConsentDialog extends StatefulWidget {
  const _ConsentDialog({required this.clientName});
  final String clientName;

  @override
  State<_ConsentDialog> createState() => _ConsentDialogState();
}

class _ConsentDialogState extends State<_ConsentDialog> {
  late final _name = TextEditingController(text: widget.clientName);
  bool _agreed = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canSave = _agreed && _name.text.trim().isNotEmpty;
    return AlertDialog(
      title: const Text('Homeowner consent'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Before scanning or recording, tell the homeowner that your '
              'company will do the following in their home:\n\n'
              '•  Take photos\n'
              '•  Scan rooms with the phone\n'
              '•  Record spoken notes, which are turned into text on this '
              'phone. The recording is not kept.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Who agreed?',
                border: OutlineInputBorder(),
              ),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _agreed,
              onChanged: (v) => setState(() => _agreed = v ?? false),
              title: const Text('They were told and they agreed'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed:
              canSave ? () => Navigator.pop(context, _name.text.trim()) : null,
          child: const Text('Save'),
        ),
      ],
    );
  }
}

/// Shows on the job whether the homeowner agreed, who recorded it and when.
class HomeownerConsentCard extends ConsumerWidget {
  const HomeownerConsentCard({
    super.key,
    required this.job,
    required this.canManage,
  });

  final Job job;
  final bool canManage;

  Future<void> _remove(BuildContext context, WidgetRef ref) async {
    final repo = ref.read(jobRepositoryProvider);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove consent?'),
        content: const Text(
          'Use this if the homeowner changed their mind or it was recorded by '
          'mistake. New scans and voice notes will be blocked until consent is '
          'recorded again. Existing ones stay.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (ok == true) await repo.clearConsent(job.id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final at = job.consentAt;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(at == null ? Icons.gpp_maybe_outlined : Icons.verified_user,
            color: at == null ? null : const Color(0xFF3FB27F)),
        title: const Text('Homeowner consent'),
        subtitle: Text(
          at == null
              ? 'Not recorded. Needed before scans and voice notes.'
              : '${job.consentName ?? 'Homeowner'} agreed\n'
                  'Recorded by ${job.consentBy ?? 'unknown'}, '
                  '${DateFormat('MMM d, y • h:mm a').format(at)}',
        ),
        trailing: !canManage
            ? null
            : at == null
                ? const Icon(Icons.chevron_right)
                : IconButton(
                    tooltip: 'Remove consent',
                    icon: const Icon(Icons.close),
                    onPressed: () => _remove(context, ref),
                  ),
        onTap: canManage && at == null
            ? () => ensureHomeownerConsent(context, ref, job)
            : null,
      ),
    );
  }
}

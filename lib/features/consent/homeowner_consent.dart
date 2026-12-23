import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../jobs/job_repository.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import '../signatures/sign_screen.dart';
import '../signatures/signature_repository.dart';

bool hasHomeownerConsent(Job job) => job.consentAt != null;

/// True if the homeowner's consent is on record. If it isn't, asks them to sign
/// now, or records that they agreed some other way.
Future<bool> ensureHomeownerConsent(
  BuildContext context,
  WidgetRef ref,
  Job job,
) async {
  if (hasHomeownerConsent(job)) return true;
  final repo = ref.read(jobRepositoryProvider);
  final user = ref.read(authControllerProvider).user;
  if (user == null) return false;

  final signatures = ref.read(signatureRepositoryProvider);
  final body = ref.read(settingsProvider).value?.forms.consent ??
      const FormTexts().consent;

  final result = await Navigator.of(context, rootNavigator: true).push<SignResult>(
    MaterialPageRoute<SignResult>(
      builder: (_) => SignScreen(
        title: 'Homeowner consent',
        body: body,
        name: job.clientName,
        allowUnsigned: true,
      ),
    ),
  );
  if (result == null) return false;
  final strokes = result.strokes;
  if (strokes != null) {
    await signatures.add(
      jobId: job.id,
      kind: consentKind,
      title: 'Homeowner consent',
      body: body,
      signerName: result.name,
      strokes: strokes.toJson(),
      witnessedBy: user.displayName,
    );
  }
  await repo.setConsent(
    job.id,
    agreedBy: result.name,
    recordedBy: user.displayName,
  );
  return true;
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

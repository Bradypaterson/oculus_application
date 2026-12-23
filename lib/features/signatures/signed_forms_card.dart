import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../settings/settings_repository.dart';
import 'sign_screen.dart';
import 'signature_pad.dart';
import 'signature_repository.dart';
import 'signature_strokes.dart';

/// Owners and managers: get the work authorization signed, and see every form
/// signed for this job.
class SignedFormsCard extends ConsumerWidget {
  const SignedFormsCard({super.key, required this.job});

  final Job job;

  Future<void> _signWork(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final body =
        ref.read(settingsProvider).value?.forms.workAuthorization.trim() ?? '';
    if (body.isEmpty) {
      messenger.showSnackBar(const SnackBar(
        content: Text('Add your work authorization wording in Settings first.'),
      ));
      return;
    }
    final repo = ref.read(signatureRepositoryProvider);
    final user = ref.read(authControllerProvider).user;
    final result = await Navigator.of(context, rootNavigator: true).push<SignResult>(
      MaterialPageRoute<SignResult>(
        builder: (_) => SignScreen(
          title: 'Work authorization',
          body: body,
          name: job.clientName,
        ),
      ),
    );
    final strokes = result?.strokes;
    if (result == null || strokes == null) return;
    await repo.add(
      jobId: job.id,
      kind: workAuthorizationKind,
      title: 'Work authorization',
      body: body,
      signerName: result.name,
      strokes: strokes.toJson(),
      witnessedBy: user?.displayName,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signed = ref.watch(jobSignaturesProvider(job.id)).value ??
        const <Signature>[];
    final hasWork = signed.any((s) => s.kind == workAuthorizationKind);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.draw_outlined),
            title: const Text('Signed forms'),
            subtitle: signed.isEmpty ? const Text('Nothing signed yet') : null,
            trailing: TextButton(
              onPressed: () => _signWork(context, ref),
              child: Text(hasWork ? 'Sign again' : 'Work authorization'),
            ),
          ),
          for (final s in signed)
            ListTile(
              dense: true,
              title: Text(s.title),
              subtitle: Text('${s.signerName}, '
                  '${DateFormat('MMM d, y • h:mm a').format(s.signedAt.toLocal())}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SignedFormScreen(signature: s),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// One signed form, exactly as it was signed.
class SignedFormScreen extends ConsumerWidget {
  const SignedFormScreen({super.key, required this.signature});

  final Signature signature;

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final repo = ref.read(signatureRepositoryProvider);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove this signed form?'),
        content: const Text('It will no longer show on the job or in reports.'),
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
    if (ok != true) return;
    await repo.softDelete(signature.id);
    if (context.mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = signature;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(s.title),
        actions: [
          IconButton(
            tooltip: 'Remove',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _delete(context, ref),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(s.body, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          SignatureView(
            strokes: SignatureStrokes.fromJson(s.strokes),
            height: 160,
          ),
          const SizedBox(height: 8),
          Text(s.signerName, style: theme.textTheme.titleMedium),
          Text('Signed '
              '${DateFormat('MMM d, y • h:mm a').format(s.signedAt.toLocal())}'),
          if (s.witnessedBy != null) Text('On ${s.witnessedBy}\'s phone'),
        ],
      ),
    );
  }
}

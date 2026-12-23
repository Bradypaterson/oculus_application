import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_controller.dart';
import '../users/user_admin_repository.dart';
import 'announcements.dart';

/// Everyone: past announcements. The platform admin also writes them here.
class AnnouncementsScreen extends ConsumerStatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  ConsumerState<AnnouncementsScreen> createState() =>
      _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends ConsumerState<AnnouncementsScreen> {
  bool _loading = true;
  bool _failed = false;

  /// Company names, for the platform admin only.
  Map<String, String> _companies = const {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    // Never change another provider while this screen is being built.
    await Future<void>.value();
    if (!mounted) return;
    final admin =
        ref.read(authControllerProvider).user?.isPlatformAdmin ?? false;
    final users = ref.read(userAdminRepositoryProvider);
    var failed = false;
    try {
      await ref.read(announcementsProvider.notifier).refresh();
      if (admin) {
        final list = await users.listCompanies();
        _companies = {for (final c in list) c.id: c.name};
      }
    } catch (_) {
      failed = true;
    }
    if (mounted) {
      setState(() {
        _loading = false;
        _failed = failed;
      });
    }
  }

  Future<void> _takeDown(Announcement a) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Take this down?'),
        content: Text('"${a.title}" disappears from the app for everyone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Take down'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await ref.read(announcementsProvider.notifier).takeDown(a.id);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text('Could not take it down: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final admin =
        ref.watch(authControllerProvider).user?.isPlatformAdmin ?? false;
    final all = ref.watch(announcementsProvider).all;

    return Scaffold(
      appBar: AppBar(title: const Text('Announcements')),
      floatingActionButton: admin
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => _WriteScreen(companies: _companies),
                ),
              ),
              label: const Text('New announcement'),
            )
          : null,
      body: all.isEmpty
          ? Center(
              child: _loading
                  ? const CircularProgressIndicator()
                  : Text(_failed
                      ? "Couldn't load announcements. Check your connection."
                      : 'No announcements yet.'),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              children: [
                for (final a in all)
                  Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(a.title, style: theme.textTheme.titleMedium),
                          if (a.body.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(a.body),
                          ],
                          const SizedBox(height: 8),
                          Text(
                            [
                              DateFormat('MMM d, y').format(a.createdAt),
                              if (admin) ...[
                                announcementAudiences[a.audience] ?? a.audience,
                                a.companyId == null
                                    ? 'All companies'
                                    : _companies[a.companyId] ?? 'One company',
                              ],
                            ].join(' • '),
                            style: theme.textTheme.bodySmall,
                          ),
                          if (admin)
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () => _takeDown(a),
                                child: const Text('Take down'),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

/// Platform admin: write one and pick who gets it.
class _WriteScreen extends ConsumerStatefulWidget {
  const _WriteScreen({required this.companies});

  final Map<String, String> companies;

  @override
  ConsumerState<_WriteScreen> createState() => _WriteScreenState();
}

class _WriteScreenState extends ConsumerState<_WriteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _body = TextEditingController();
  String _audience = 'everyone';
  String? _companyId;
  bool _sending = false;

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_sending || !_formKey.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final who = announcementAudiences[_audience]!;
    final where = _companyId == null
        ? 'every company'
        : widget.companies[_companyId] ?? 'one company';
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Send this?'),
        content: Text('$who in $where will see it. '
            "You can take it down later, but you can't edit it."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Send'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _sending = true);
    try {
      await ref.read(announcementsProvider.notifier).send(
            title: _title.text.trim(),
            body: _body.text.trim(),
            audience: _audience,
            companyId: _companyId,
          );
      if (mounted) Navigator.of(context).pop();
      messenger.showSnackBar(const SnackBar(content: Text('Sent')));
    } catch (e) {
      if (mounted) setState(() => _sending = false);
      messenger.showSnackBar(SnackBar(content: Text('Could not send: $e')));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('New announcement')),
        body: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _title,
                  maxLength: 80,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    hintText: 'New: moisture logs',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v ?? '').trim().isEmpty ? 'Enter a title' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _body,
                  maxLength: 600,
                  minLines: 4,
                  maxLines: 10,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Message',
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _audience,
                  decoration: const InputDecoration(
                    labelText: 'Who sees it',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final a in announcementAudiences.entries)
                      DropdownMenuItem(value: a.key, child: Text(a.value)),
                  ],
                  onChanged: (v) => setState(() => _audience = v ?? _audience),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String?>(
                  initialValue: _companyId,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Company',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    const DropdownMenuItem<String?>(
                      child: Text('All companies'),
                    ),
                    for (final c in widget.companies.entries)
                      DropdownMenuItem<String?>(
                        value: c.key,
                        child: Text(c.value, overflow: TextOverflow.ellipsis),
                      ),
                  ],
                  onChanged: (v) => setState(() => _companyId = v),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _sending ? null : _send,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Text(_sending ? 'Sending...' : 'Send'),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}

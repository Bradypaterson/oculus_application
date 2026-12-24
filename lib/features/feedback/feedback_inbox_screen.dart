import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../auth/auth_controller.dart';
import 'feedback_repository.dart';

/// The platform admin sees what everyone reported. Everyone else sees their own
/// reports, and whether they are resolved.
class FeedbackInboxScreen extends ConsumerStatefulWidget {
  const FeedbackInboxScreen({super.key});

  @override
  ConsumerState<FeedbackInboxScreen> createState() =>
      _FeedbackInboxScreenState();
}

class _FeedbackInboxScreenState extends ConsumerState<FeedbackInboxScreen> {
  bool _done = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    // Never change another provider while this screen is being built.
    await Future<void>.value();
    if (!mounted) return;
    var failed = false;
    try {
      await ref.read(feedbackInboxProvider.notifier).refresh();
    } catch (_) {
      failed = true;
    }
    if (mounted) setState(() => _failed = failed);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final admin =
        ref.watch(authControllerProvider).user?.isPlatformAdmin ?? false;
    final all = ref.watch(feedbackInboxProvider);
    final open = all?.where((r) => !r.isDone).length ?? 0;
    final shown = [
      for (final r in all ?? const <FeedbackReport>[])
        if (r.isDone == _done) r,
    ];

    return Scaffold(
      appBar: AppBar(title: Text(admin ? 'Feedback' : 'My reports')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: SizedBox(
              width: double.infinity,
              child: SegmentedButton<bool>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: false, label: Text('Open ($open)')),
                  const ButtonSegment(value: true, label: Text('Resolved')),
                ],
                selected: {_done},
                onSelectionChanged: (v) => setState(() => _done = v.first),
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                children: [
                  if (_failed)
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        "Couldn't load reports. Pull down to try again.",
                        textAlign: TextAlign.center,
                      ),
                    )
                  else if (all == null)
                    const Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (shown.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        _done ? 'Nothing resolved yet.' : 'No open reports.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  for (final r in shown)
                    Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        title: Text(
                          r.note,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          [
                            // The other side wrote last.
                            if (r.messages.isNotEmpty &&
                                r.messages.last.fromAdmin != admin)
                              admin ? 'They replied' : 'Mendstead replied',
                            r.isIdea ? 'Idea' : 'Problem',
                            if (r.area.isNotEmpty) r.area,
                            if (admin) ...[r.personName, r.companyName],
                            DateFormat('MMM d, h:mm a').format(r.createdAt),
                            if (r.screenshotPath != null) 'Has a picture',
                          ].join(' • '),
                          style: theme.textTheme.bodySmall,
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => _ReportScreen(id: r.id),
                          ),
                        ),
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

class _ReportScreen extends ConsumerStatefulWidget {
  const _ReportScreen({required this.id});

  final String id;

  @override
  ConsumerState<_ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends ConsumerState<_ReportScreen> {
  final _reply = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  Future<void> _sendReply() async {
    final text = _reply.text.trim();
    if (_busy || text.isEmpty) return;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(feedbackInboxProvider.notifier).reply(widget.id, text);
      if (mounted) _reply.clear();
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text("Couldn't send. Check your connection and try again."),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Does it, then goes back to the list.
  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await action();
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) setState(() => _busy = false);
      messenger.showSnackBar(SnackBar(content: Text("Didn't work: $e")));
    }
  }

  Future<void> _delete(FeedbackReport r) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this report?'),
        content: const Text("Its picture and messages go too, also for them. "
            "This can't be undone."),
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
    if (ok != true || !mounted) return;
    await _run(() => ref.read(feedbackInboxProvider.notifier).delete(r));
  }

  static final _when = DateFormat('EEE, MMM d, y, h:mm a');

  List<(String, String)> _facts(FeedbackReport r, {required bool admin}) => [
        (
          'Status',
          r.isDone ? 'Resolved ${_when.format(r.doneAt!)}' : 'Open',
        ),
        ('Where', r.area),
        if (admin) ...[
          ('From', '${r.personName} (${r.personRole})'),
          ('Company', r.companyName),
        ],
        ('Sent', _when.format(r.createdAt)),
        if (admin) ...[
          ('App version', r.appVersion),
          ('Phone', r.phone),
        ],
      ];

  Future<void> _copy(FeedbackReport r) async {
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(
      ClipboardData(
        text: [
          '${r.isIdea ? 'Idea' : 'Problem'}: ${r.note}',
          for (final (label, value) in _facts(r, admin: true)) '$label: $value',
          for (final m in r.messages)
            '${m.fromAdmin ? 'Mendstead' : r.personName}: ${m.body}',
        ].join('\n'),
      ),
    );
    messenger.showSnackBar(const SnackBar(content: Text('Copied')));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final admin =
        ref.watch(authControllerProvider).user?.isPlatformAdmin ?? false;
    final r = ref
        .watch(feedbackInboxProvider)
        ?.where((x) => x.id == widget.id)
        .firstOrNull;
    if (r == null) return Scaffold(appBar: AppBar()); // Just deleted.
    final path = r.screenshotPath;

    return Scaffold(
      appBar: AppBar(
        title: Text(r.isIdea ? 'Idea' : 'Problem'),
        actions: [
          if (admin)
            TextButton(onPressed: () => _copy(r), child: const Text('Copy')),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SelectableText(r.note, style: theme.textTheme.bodyLarge),
                const SizedBox(height: 16),
                for (final (label, value) in _facts(r, admin: admin))
                  if (value.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 100,
                            child: Text(
                              label,
                              style: TextStyle(color: colors.textMuted),
                            ),
                          ),
                          Expanded(child: Text(value)),
                        ],
                      ),
                    ),
                if (path != null) ...[
                  const SizedBox(height: 8),
                  ref.watch(feedbackScreenshotProvider(path)).when(
                        loading: () => const Padding(
                          padding: EdgeInsets.all(32),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                        error: (_, _) => const Text("Couldn't load the picture."),
                        data: (bytes) => InteractiveViewer(
                          maxScale: 6,
                          child: Image.memory(
                            bytes,
                            errorBuilder: (_, _, _) =>
                                const Text("This phone can't show the picture."),
                          ),
                        ),
                      ),
                ],
                if (r.messages.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  for (final m in r.messages)
                    Align(
                      alignment: m.fromAdmin == admin
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.sizeOf(context).width * 0.8,
                        ),
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: m.fromAdmin == admin
                              ? colors.panelHigh
                              : colors.panel,
                          border: Border.all(color: colors.border),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${m.fromAdmin == admin ? 'You' : m.fromAdmin ? 'Mendstead' : r.personName}'
                              ' • ${DateFormat('MMM d, h:mm a').format(m.createdAt)}',
                              style: theme.textTheme.bodySmall
                                  ?.copyWith(color: colors.textMuted),
                            ),
                            const SizedBox(height: 4),
                            SelectableText(m.body),
                          ],
                        ),
                      ),
                    ),
                ],
                if (admin) ...[
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _busy
                        ? null
                        : () => _run(
                              () => ref
                                  .read(feedbackInboxProvider.notifier)
                                  .setDone(r, done: !r.isDone),
                            ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Text(r.isDone ? 'Open again' : 'Mark as resolved'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: _busy ? null : () => _delete(r),
                    child: Text('Delete', style: TextStyle(color: colors.alert)),
                  ),
                ],
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _reply,
                      minLines: 1,
                      maxLines: 5,
                      maxLength: 2000,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        hintText: r.isDone && !admin
                            ? 'Still happening? Write here'
                            : 'Write a message',
                        counterText: '',
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _busy ? null : _sendReply,
                    child: const Text('Send'),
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

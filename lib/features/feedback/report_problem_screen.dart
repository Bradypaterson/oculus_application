import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import '../auth/auth_controller.dart';
import '../photos/photo_capture.dart';
import 'feedback_inbox_screen.dart';
import 'feedback_repository.dart';

/// Where in the app it happened.
const _areas = [
  'Home',
  'Jobs',
  'Photos',
  'Checklists',
  'Room Scanner',
  'Equipment',
  'Moisture logs',
  'Selections',
  'Affected items',
  'Signatures and forms',
  'Job report',
  'Hours and check-in',
  'Signing in or profile',
  'Settings',
  'Something else',
];

/// Everyone: tell the people who make Mendstead what went wrong, or an idea.
class ReportProblemScreen extends ConsumerStatefulWidget {
  const ReportProblemScreen({super.key});

  @override
  ConsumerState<ReportProblemScreen> createState() =>
      _ReportProblemScreenState();
}

class _ReportProblemScreenState extends ConsumerState<ReportProblemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _note = TextEditingController();
  bool _isIdea = false;
  String? _area;
  String? _picture;

  /// Set once the picture is uploaded, so trying again doesn't upload it twice.
  String? _uploaded;
  bool _sending = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final path = await pickPhotoPath(context);
    if (path == null || !mounted) return;
    setState(() {
      _picture = path;
      _uploaded = null;
    });
  }

  Future<void> _send() async {
    if (_sending || !_formKey.currentState!.validate()) return;
    final user = ref.read(authControllerProvider).user;
    if (user == null) return;
    final messenger = ScaffoldMessenger.of(context);
    final repo = ref.read(feedbackRepositoryProvider);
    final inbox = ref.read(feedbackInboxProvider.notifier);
    setState(() => _sending = true);
    try {
      final picture = _picture;
      if (picture != null) {
        _uploaded ??= await repo.uploadScreenshot(user, picture);
      }
      await repo.send(
        isIdea: _isIdea,
        area: _area ?? '',
        note: _note.text.trim(),
        screenshotPath: _uploaded,
      );
      // So it's already under My reports.
      unawaited(inbox.afterSync());
      if (mounted) Navigator.of(context).pop();
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Sent. Any reply shows under My reports.'),
        ),
      );
    } catch (e) {
      if (mounted) setState(() => _sending = false);
      final why = switch (e) {
        sb.StorageException(:final message) => message,
        sb.PostgrestException(:final message) => message,
        _ => 'Check your connection and try again.',
      };
      messenger.showSnackBar(SnackBar(content: Text("Couldn't send. $why")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final picture = _picture;
    final admin =
        ref.watch(authControllerProvider).user?.isPlatformAdmin ?? false;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report a problem'),
        actions: [
          // The platform admin has the whole inbox instead.
          if (!admin)
            TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const FeedbackInboxScreen(),
                ),
              ),
              child: const Text('My reports'),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<bool>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: false, label: Text('Problem')),
                  ButtonSegment(value: true, label: Text('Idea')),
                ],
                selected: {_isIdea},
                onSelectionChanged: (v) => setState(() => _isIdea = v.first),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _area,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Where in the app',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final a in _areas)
                    DropdownMenuItem(value: a, child: Text(a)),
                ],
                onChanged: (v) => setState(() => _area = v),
                validator: (v) => v == null ? 'Pick one' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _note,
                maxLength: 2000,
                minLines: 5,
                maxLines: 12,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: _isIdea ? 'Your idea' : 'What happened',
                  hintText: _isIdea
                      ? 'What would make this easier?'
                      : 'What did you tap, and what went wrong?',
                  alignLabelWithHint: true,
                  border: const OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Write a few words' : null,
              ),
              const SizedBox(height: 8),
              if (picture == null)
                OutlinedButton(
                  onPressed: _sending ? null : _pick,
                  child: const Text('Add a screenshot'),
                )
              else ...[
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 280),
                  child: Image.file(File(picture), fit: BoxFit.contain),
                ),
                TextButton(
                  onPressed: _sending
                      ? null
                      : () => setState(() {
                            _picture = null;
                            _uploaded = null;
                          }),
                  child: const Text('Remove picture'),
                ),
              ],
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _sending ? null : _send,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Text(_sending ? 'Sending...' : 'Send'),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'This goes to the Mendstead team with your name, company, app '
                'version and phone software version.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

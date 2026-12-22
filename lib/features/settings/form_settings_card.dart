import 'package:material_ui/material_ui.dart';

import 'company_settings.dart';

/// Owners: the wording customers sign. Saved with the Save button.
class FormSettingsCard extends StatelessWidget {
  const FormSettingsCard({
    super.key,
    required this.forms,
    required this.onChanged,
  });

  final FormTexts forms;
  final ValueChanged<FormTexts> onChanged;

  Future<String?> _edit(BuildContext context, String title, String text) =>
      Navigator.of(context).push<String>(
        MaterialPageRoute<String>(
          builder: (_) => _WordingScreen(title: title, text: text),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text('Forms customers sign',
                style: theme.textTheme.titleMedium),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            child: Text(
              'Have a lawyer check the wording. Changes apply to new '
              'signatures only.',
              style: theme.textTheme.bodySmall,
            ),
          ),
          ListTile(
            title: const Text('Work authorization'),
            subtitle: Text(
              forms.workAuthorization.trim().isEmpty
                  ? 'Not set. Paste in your own wording.'
                  : forms.workAuthorization.trim(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              final t = await _edit(
                  context, 'Work authorization', forms.workAuthorization);
              if (t != null) onChanged(forms.copyWith(workAuthorization: t));
            },
          ),
          ListTile(
            title: const Text('Homeowner consent'),
            subtitle: Text(
              forms.consent.trim(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              final t =
                  await _edit(context, 'Homeowner consent', forms.consent);
              // Consent always needs wording, so blank goes back to ours.
              if (t != null) {
                onChanged(forms.copyWith(
                    consent: t.trim().isEmpty ? defaultConsentText : t));
              }
            },
          ),
        ],
      ),
    );
  }
}

class _WordingScreen extends StatefulWidget {
  const _WordingScreen({required this.title, required this.text});
  final String title;
  final String text;

  @override
  State<_WordingScreen> createState() => _WordingScreenState();
}

class _WordingScreenState extends State<_WordingScreen> {
  late final _text = TextEditingController(text: widget.text);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, _text.text),
              child: const Text('Done'),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _text,
            expands: true,
            maxLines: null,
            textAlignVertical: TextAlignVertical.top,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              hintText: 'Paste your wording here',
              border: OutlineInputBorder(),
            ),
          ),
        ),
      );
}

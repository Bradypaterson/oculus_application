import 'package:material_ui/material_ui.dart';

import 'signature_pad.dart';
import 'signature_strokes.dart';

class SignResult {
  const SignResult(this.name, this.strokes);
  final String name;

  /// Null when they agreed but couldn't sign (only with `allowUnsigned`).
  final SignatureStrokes? strokes;
}

/// Hand the phone over: the wording, a name and a box to sign in.
class SignScreen extends StatefulWidget {
  const SignScreen({
    super.key,
    required this.title,
    required this.body,
    this.name = '',
    this.allowUnsigned = false,
  });

  final String title;
  final String body;
  final String name;

  /// Offers "they agreed but can't sign now".
  final bool allowUnsigned;

  @override
  State<SignScreen> createState() => _SignScreenState();
}

class _SignScreenState extends State<SignScreen> {
  late final _name = TextEditingController(text: widget.name);
  final _pad = GlobalKey<SignaturePadState>();
  SignatureStrokes? _strokes;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _unsigned() async {
    final name = _name.text.trim();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Save without a signature?'),
        content: Text('Only do this if $name was told all of this and agreed, '
            'for example by phone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('They agreed'),
          ),
        ],
      ),
    );
    if (ok == true && mounted) Navigator.pop(context, SignResult(name, null));
  }

  @override
  Widget build(BuildContext context) {
    // Not enough room for the signature box above the keyboard.
    final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
    final hasName = _name.text.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Text(widget.body,
                      style: Theme.of(context).textTheme.bodyLarge),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Full name',
                  border: OutlineInputBorder(),
                ),
              ),
              // Kept alive while hidden, so typing never erases a signature.
              Offstage(
                offstage: typing,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),
                    SignaturePad(
                      key: _pad,
                      onChanged: (s) => setState(() => _strokes = s),
                    ),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () => _pad.currentState?.clear(),
                          child: const Text('Clear'),
                        ),
                        const Spacer(),
                        if (widget.allowUnsigned)
                          TextButton(
                            onPressed: hasName ? _unsigned : null,
                            child: const Text("Can't sign now"),
                          ),
                      ],
                    ),
                    FilledButton(
                      onPressed: hasName && _strokes != null
                          ? () => Navigator.pop(context,
                              SignResult(_name.text.trim(), _strokes))
                          : null,
                      child: const Text('I agree and sign'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

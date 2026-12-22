import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Shows what someone signs in with and their password, exactly once.
Future<void> showCredentialsDialog(
  BuildContext context, {
  required String title,
  required String name,
  required String signInName,
  required String password,
  bool generated = true,
}) {
  final label = generated ? 'Temporary password' : 'Password';
  final text = '${signInName.contains('@') ? 'Email' : 'Username'}: '
      '$signInName\n$label: $password';
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (name.isNotEmpty) Text(name),
          const SizedBox(height: 12),
          SelectableText(
            text,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 15),
          ),
          const SizedBox(height: 12),
          const Text(
            'Copy or write this down now. The password is not shown again.',
          ),
        ],
      ),
      actions: [
        TextButton.icon(
          icon: const Icon(Icons.copy),
          label: const Text('Copy'),
          onPressed: () {
            Clipboard.setData(ClipboardData(text: text));
            ScaffoldMessenger.of(ctx).showSnackBar(
              const SnackBar(content: Text('Copied')),
            );
          },
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Done'),
        ),
      ],
    ),
  );
}

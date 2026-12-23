import 'package:flutter/services.dart' show FilteringTextInputFormatter;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'auth_controller.dart';
import 'auth_repository.dart';

/// Forgot password: emails a code, then takes the code and a new password.
/// Closes with the email and new password, so the sign-in screen can sign in.
class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key, this.email = ''});

  /// What was already typed on the sign-in screen.
  final String email;

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  // A username from an older account is no use here, so start blank for those.
  late final _email = TextEditingController(
    text: widget.email.contains('@') ? widget.email.trim() : '',
  );
  final _code = TextEditingController();
  final _next = TextEditingController();
  final _again = TextEditingController();

  /// Where the code went. Null until it is sent.
  String? _sentTo;
  bool _hide = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _code.dispose();
    _next.dispose();
    _again.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _send() {
    if (!_formKey.currentState!.validate()) return;
    final email = _email.text.trim().toLowerCase();
    _run(() async {
      await ref.read(authRepositoryProvider).sendResetCode(email);
      if (mounted) setState(() => _sentTo = email);
    });
  }

  void _resend() {
    final messenger = ScaffoldMessenger.of(context);
    _run(() async {
      await ref.read(authRepositoryProvider).sendResetCode(_sentTo!);
      _code.clear();
      messenger.showSnackBar(
        const SnackBar(content: Text('New code sent. The old one stops working.')),
      );
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final email = _sentTo!;
    final password = _next.text;
    _run(() async {
      await ref.read(authRepositoryProvider).resetPassword(
            email: email,
            code: _code.text.trim(),
            next: password,
          );
      if (mounted) {
        Navigator.pop(context, (email: email, password: password));
      }
    });
  }

  Widget _passwordField(
    TextEditingController controller,
    String label,
    String? Function(String value) check,
  ) =>
      Padding(
        padding: const EdgeInsets.only(top: 16),
        child: TextFormField(
          controller: controller,
          enabled: !_busy,
          obscureText: _hide,
          autocorrect: false,
          enableSuggestions: false,
          autofillHints: const [AutofillHints.newPassword],
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
          ),
          validator: (v) => check(v ?? ''),
        ),
      );

  Widget _button(String label, VoidCallback onPressed) => Padding(
        padding: const EdgeInsets.only(top: 20),
        child: FilledButton(
          onPressed: _busy ? null : onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: _busy
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(label),
          ),
        ),
      );

  List<Widget> _askEmail() => [
        const Text("Enter your email and we'll send you a code."),
        const SizedBox(height: 16),
        TextFormField(
          key: const ValueKey('email'),
          controller: _email,
          enabled: !_busy,
          autocorrect: false,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.send,
          autofillHints: const [AutofillHints.email],
          onFieldSubmitted: (_) => _send(),
          decoration: const InputDecoration(
            labelText: 'Email',
            border: OutlineInputBorder(),
          ),
          validator: (v) => (v ?? '').trim().contains('@')
              ? null
              : 'Enter your email address',
        ),
        _error == null ? const SizedBox.shrink() : _errorText(),
        _button('Send code', _send),
      ];

  List<Widget> _askCode() => [
        // Worded this way so nobody can use it to find out who has an account.
        Text('If $_sentTo has an account, a code is on its way. '
            'It can take a minute. Check your junk folder too.'),
        const SizedBox(height: 16),
        TextFormField(
          key: const ValueKey('code'),
          controller: _code,
          enabled: !_busy,
          autocorrect: false,
          keyboardType: TextInputType.number,
          autofillHints: const [AutofillHints.oneTimeCode],
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(
            labelText: 'Code from the email',
            border: OutlineInputBorder(),
          ),
          validator: (v) =>
              (v ?? '').trim().length < 6 ? 'Enter the code' : null,
        ),
        _passwordField(_next, 'New password',
            (v) => v.length < 8 ? 'At least 8 characters' : null),
        _passwordField(_again, 'New password again',
            (v) => v != _next.text ? "The passwords don't match" : null),
        CheckboxListTile(
          value: !_hide,
          onChanged: (v) => setState(() => _hide = !(v ?? false)),
          title: const Text('Show passwords'),
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
          dense: true,
        ),
        _error == null ? const SizedBox.shrink() : _errorText(),
        _button('Save and sign in', _save),
        const SizedBox(height: 8),
        TextButton(
          onPressed: _busy ? null : _resend,
          child: const Text('Send a new code'),
        ),
        TextButton(
          onPressed: _busy
              ? null
              : () => setState(() {
                    _sentTo = null;
                    _error = null;
                    _code.clear();
                  }),
          child: const Text('Use a different email'),
        ),
        const SizedBox(height: 8),
        Text(
          'No code? Your owner or manager can also reset your password under '
          'Manage employees.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ];

  Widget _errorText() => Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Text(
          _error!,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Reset password')),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: _sentTo == null ? _askEmail() : _askCode(),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}

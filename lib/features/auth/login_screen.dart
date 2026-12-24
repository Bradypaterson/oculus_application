import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../core/backend_config.dart';
import '../../core/mendstead_mark.dart';
import 'auth_controller.dart';
import 'reset_password_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _username;
  final _password = TextEditingController();
  bool _hidePassword = true;
  bool _keepSignedIn = true;

  @override
  void initState() {
    super.initState();
    _username = TextEditingController(
      text: ref.read(authControllerProvider).savedUsername ?? '',
    );
  }

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    ref.read(authControllerProvider.notifier).signIn(
          _username.text,
          _password.text,
          keepSignedIn: _keepSignedIn,
        );
  }

  /// Resets the password by email, then signs straight in with the new one.
  Future<void> _forgot() async {
    final result = await Navigator.of(context)
        .push<({String email, String password})>(
      MaterialPageRoute<({String email, String password})>(
        builder: (_) => ResetPasswordScreen(email: _username.text),
      ),
    );
    if (!mounted) return;
    if (result == null) {
      // Backed out. If their code was already accepted, don't stay signed in.
      await ref.read(authRepositoryProvider).signOut();
      return;
    }
    _username.text = result.email;
    _password.text = result.password;
    ref.read(authControllerProvider.notifier).signIn(
          result.email,
          result.password,
          keepSignedIn: _keepSignedIn,
        );
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authControllerProvider);
    final theme = Theme.of(context);

    return Scaffold(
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
                  children: [
                    const Center(child: MendsteadMark(width: 88)),
                    const SizedBox(height: 12),
                    Text(
                      'Mendstead',
                      textAlign: TextAlign.center,
                      style: mendsteadNameStyle.copyWith(
                        fontSize: 44,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      'Restoration field operations',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 32),
                    TextFormField(
                      controller: _username,
                      enabled: !auth.busy,
                      autocorrect: false,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [
                        AutofillHints.email,
                        AutofillHints.username,
                      ],
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.mail_outline),
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Enter your email'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _password,
                      enabled: !auth.busy,
                      obscureText: _hidePassword,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      onFieldSubmitted: (_) => _submit(),
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock_outline),
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(_hidePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined),
                          onPressed: () =>
                              setState(() => _hidePassword = !_hidePassword),
                        ),
                      ),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Enter your password' : null,
                    ),
                    const SizedBox(height: 8),
                    CheckboxListTile(
                      value: _keepSignedIn,
                      onChanged: auth.busy
                          ? null
                          : (v) => setState(() => _keepSignedIn = v ?? false),
                      title: const Text('Keep me signed in'),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                    ),
                    if (auth.error != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        auth.error!,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                    ],
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: auth.busy ? null : _submit,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: auth.busy
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Text('Sign in'),
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextButton(
                      onPressed: auth.busy ? null : _forgot,
                      child: const Text('Forgot password?'),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      backendConfigured
                          ? 'Server: $supabaseUrl'
                          : 'DEV MODE: no Supabase keys loaded',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall,
                    ),
                    if (kDebugMode && !backendConfigured) ...[
                      const SizedBox(height: 24),
                      Text(
                        'Dev accounts (debug only)\n'
                        'boss / boss123  •  estimator / est123\n'
                        'lead / lead123  •  tech / tech123',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../photos/photo_capture.dart';
import 'auth_controller.dart';
import 'auth_repository.dart';
import 'change_password_dialog.dart';
import 'user_avatar.dart';

/// The signed-in person's own account: photo, name, username, phone, email and
/// password. Only owners can change their email.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _username = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();

  bool _saving = false;
  bool _photoBusy = false;
  String? _error;

  bool get _busy => _saving || _photoBusy;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authControllerProvider).user;
    if (user != null) _fill(user);
  }

  void _fill(AppUser user) {
    _name.text = user.displayName;
    _username.text = user.username;
    _phone.text = user.phone;
    _email.text = user.email;
  }

  @override
  void dispose() {
    _name.dispose();
    _username.dispose();
    _phone.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _save(AppUser user) async {
    if (!_formKey.currentState!.validate()) return;
    // Send only what is different.
    String? changed(TextEditingController c, String old) =>
        c.text.trim() == old ? null : c.text.trim();
    final changes = ProfileChanges(
      displayName: changed(_name, user.displayName),
      username: changed(_username, user.username),
      phone: changed(_phone, user.phone),
      // Saving the email also switches an older account to email sign-in.
      email: !user.canEditEmail
          ? null
          : !user.emailLogin && _email.text.trim().isNotEmpty
              ? _email.text.trim()
              : changed(_email, user.email),
    );
    final messenger = ScaffoldMessenger.of(context);
    if (changes.displayName == null &&
        changes.username == null &&
        changes.phone == null &&
        changes.email == null) {
      messenger
          .showSnackBar(const SnackBar(content: Text('Nothing to save')));
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref.read(authControllerProvider.notifier).updateProfile(changes);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            changes.email == null && changes.username == null
                ? 'Profile saved'
                : 'Profile saved. Sign in with '
                    '${changes.email ?? changes.username} from now on.',
          ),
        ),
      );
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _changePhoto() async {
    final path = await pickPhotoPath(context, selfie: true);
    if (path != null && mounted) await _setPhoto(path);
  }

  Future<void> _setPhoto(String? path) async {
    setState(() {
      _photoBusy = true;
      _error = null;
    });
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(authControllerProvider.notifier).setProfilePhoto(path);
      messenger.showSnackBar(
        SnackBar(
          content: Text(path == null ? 'Photo removed' : 'Photo updated'),
        ),
      );
    } on AuthException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _photoBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const Scaffold();
    final theme = Theme.of(context);
    const gap = SizedBox(height: 16);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  InkWell(
                    customBorder: const CircleBorder(),
                    onTap: _busy ? null : _changePhoto,
                    child: UserAvatar(user: user, radius: 56),
                  ),
                  if (_photoBusy) const CircularProgressIndicator(),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                TextButton.icon(
                  onPressed: _busy ? null : _changePhoto,
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: Text(
                    user.avatarPath == null ? 'Add photo' : 'Change photo',
                  ),
                ),
                if (user.avatarPath != null)
                  TextButton.icon(
                    onPressed: _busy ? null : () => _setPhoto(null),
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Remove'),
                  ),
              ],
            ),
            Text(
              [
                // The platform admin sits above Owner, so only that shows.
                user.isPlatformAdmin ? 'Platform admin' : user.role.label,
                if (user.companyName.isNotEmpty) user.companyName,
              ].join(' • '),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _name,
              enabled: !_busy,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Name',
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v ?? '').trim().isEmpty ? 'Enter your name' : null,
            ),
            gap,
            // Older accounts only. Everyone else signs in with their email.
            if (!user.emailLogin) ...[
              TextFormField(
                controller: _username,
                enabled: !_busy,
                autocorrect: false,
                enableSuggestions: false,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9]')),
                  TextInputFormatter.withFunction(
                    (_, v) => v.copyWith(text: v.text.toLowerCase()),
                  ),
                ],
                decoration: const InputDecoration(
                  labelText: 'Username',
                  helperText: 'You sign in with this',
                  prefixIcon: Icon(Icons.alternate_email),
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  final name = (v ?? '').trim();
                  // An existing shorter one may stay as it is.
                  if (name == user.username) return null;
                  return name.length < 3 || name.length > 30
                      ? 'Use 3 to 30 letters and numbers'
                      : null;
                },
              ),
              gap,
            ],
            TextFormField(
              controller: _phone,
              enabled: !_busy,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone (optional)',
                prefixIcon: Icon(Icons.phone_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            gap,
            TextFormField(
              controller: _email,
              enabled: !_busy && user.canEditEmail,
              keyboardType: TextInputType.emailAddress,
              autocorrect: false,
              decoration: InputDecoration(
                labelText: 'Email',
                helperText: !user.canEditEmail
                    ? 'Ask an owner or manager to change this'
                    : user.emailLogin
                        ? 'You sign in with this'
                        : 'Saving switches your sign-in to this email',
                prefixIcon: const Icon(Icons.mail_outline),
                border: const OutlineInputBorder(),
              ),
              validator: (v) {
                final email = (v ?? '').trim();
                if (!user.canEditEmail || (email.isEmpty && user.email.isEmpty)) {
                  return null;
                }
                return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)
                    ? null
                    : 'Enter a valid email address';
              },
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  _error!,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _busy ? null : () => _save(user),
              child: Text(_saving ? 'Saving...' : 'Save changes'),
            ),
            const SizedBox(height: 24),
            Card(
              margin: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: const Icon(Icons.key_outlined),
                title: const Text('Change password'),
                trailing: const Icon(Icons.chevron_right),
                onTap: _busy
                    ? null
                    : () => showDialog<void>(
                          context: context,
                          builder: (_) => const ChangePasswordDialog(),
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_controller.dart';
import '../auth/auth_repository.dart';
import '../auth/user_role.dart';
import 'credentials_dialog.dart';
import 'user_admin_repository.dart';

/// The people in one company. Owners and managers see their own company; the
/// platform admin can open any company by passing [companyId].
class ManageUsersScreen extends ConsumerStatefulWidget {
  const ManageUsersScreen({super.key, this.companyId, this.companyName});

  final String? companyId;
  final String? companyName;

  @override
  ConsumerState<ManageUsersScreen> createState() => _ManageUsersScreenState();
}

class _ManageUsersScreenState extends ConsumerState<ManageUsersScreen> {
  late Future<List<TeamMember>> _future;

  AppUser get _me => ref.read(authControllerProvider).user!;
  String get _companyId => widget.companyId ?? _me.companyId;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<List<TeamMember>> _load() async {
    final all = await ref
        .read(userAdminRepositoryProvider)
        .listMembers(companyId: _companyId);
    // The platform admin account is hidden from everyone else.
    return all.where((m) => !m.isPlatformAdmin || _me.isPlatformAdmin).toList();
  }

  void _reload() {
    setState(() {
      _future = _load();
    });
  }

  List<UserRole> get _assignable => _me.isPlatformAdmin
      ? UserRole.values.reversed.toList()
      : _me.role.assignableRoles;

  bool _canManage(TeamMember m) {
    final me = _me;
    if (m.id == me.id) return false;
    if (me.isPlatformAdmin) return true;
    if (m.isPlatformAdmin) return false;
    return me.role.index > m.role.index;
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _add() async {
    final result = await showDialog<NewAccount>(
      context: context,
      builder: (_) => _AddPersonDialog(
        companyId: _companyId,
        roles: _assignable,
      ),
    );
    if (result == null || !mounted) return;
    _reload();
    await showCredentialsDialog(
      context,
      title: 'Account created',
      name: result.displayName,
      signInName: result.signInName,
      password: result.password,
      generated: result.generated,
    );
  }

  Future<bool> _confirm(String title, String body) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
    return ok == true;
  }

  Future<void> _action(TeamMember m, String action) async {
    final repo = ref.read(userAdminRepositoryProvider);
    try {
      if (action == 'edit') {
        final saved = await showDialog<bool>(
          context: context,
          builder: (_) => _EditPersonDialog(member: m),
        );
        if (saved != true || !mounted) return;
        _reload();
        _snack('${m.displayName} updated');
      } else if (action == 'delete') {
        final ok = await _confirm(
          'Delete ${m.displayName} for good?',
          "Their account, sign-in and profile photo are deleted. This can't be "
              'undone. Jobs and photos they worked on stay.\n\n'
              'To only stop them signing in, use Deactivate instead.',
        );
        if (!ok || !mounted) return;
        await repo.deleteUser(m.id);
        if (!mounted) return;
        _reload();
        _snack('${m.displayName} deleted');
      } else if (action == 'reset') {
        // null = cancelled, '' = make a temporary one.
        final typed = await showDialog<String>(
          context: context,
          builder: (_) => _ResetPasswordDialog(name: m.displayName),
        );
        if (typed == null || !mounted) return;
        final c = await repo.resetPassword(
          m.id,
          m.displayName,
          password: typed.isEmpty ? null : typed,
        );
        if (!mounted) return;
        await showCredentialsDialog(
          context,
          title: 'Password reset',
          name: c.displayName,
          signInName: c.signInName,
          password: c.password,
          generated: c.generated,
        );
      } else {
        final ok = await _confirm(
          m.active
              ? 'Deactivate ${m.displayName}?'
              : 'Reactivate ${m.displayName}?',
          m.active
              ? 'They will no longer be able to sign in. Their data is kept.'
              : 'They will be able to sign in again.',
        );
        if (!ok || !mounted) return;
        await repo.setActive(m.id, !m.active);
        _reload();
      }
    } on UserAdminException catch (e) {
      if (mounted) _snack(e.message);
    }
  }

  Widget _header(ThemeData theme) {
    final name = widget.companyName ?? _me.companyName;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      color: theme.colorScheme.primaryContainer,
      child: Row(
        children: [
          Icon(Icons.business, color: theme.colorScheme.onPrimaryContainer),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name.isEmpty ? 'Your company' : name,
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Manage employees')),
      body: Column(children: [
        _header(theme),
        Expanded(child: FutureBuilder<List<TeamMember>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('${snap.error}', textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: _reload,
                      child: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            );
          }
          final people = snap.data ?? [];
          if (people.isEmpty) {
            return const Center(child: Text('No employees yet.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 88),
            itemCount: people.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final m = people[i];
              final isMe = m.id == _me.id;
              return ListTile(
                leading: CircleAvatar(
                  child: Text(
                    m.displayName.isEmpty
                        ? '?'
                        : m.displayName.substring(0, 1).toUpperCase(),
                  ),
                ),
                title: Text(isMe ? '${m.displayName} (you)' : m.displayName),
                isThreeLine: true,
                subtitle: Text(
                  '${m.isPlatformAdmin ? 'Platform admin' : m.role.label}'
                  '${m.active ? '' : ' • Deactivated'}'
                  '${m.email.isEmpty ? '' : '\n${m.email}'}'
                  '${m.emailLogin ? '' : '\nSigns in as ${m.username}'}',
                  style: m.active
                      ? null
                      : TextStyle(color: theme.colorScheme.error),
                ),
                trailing: _canManage(m)
                    ? PopupMenuButton<String>(
                        onSelected: (a) => _action(m, a),
                        itemBuilder: (_) => [
                          const PopupMenuItem(
                            value: 'edit',
                            child: Text('Edit details'),
                          ),
                          const PopupMenuItem(
                            value: 'reset',
                            child: Text('Reset password'),
                          ),
                          PopupMenuItem(
                            value: 'toggle',
                            child: Text(m.active ? 'Deactivate' : 'Reactivate'),
                          ),
                          if (_me.isPlatformAdmin && !m.isPlatformAdmin)
                            PopupMenuItem(
                              value: 'delete',
                              child: Text(
                                'Delete for good',
                                style:
                                    TextStyle(color: theme.colorScheme.error),
                              ),
                            ),
                        ],
                      )
                    : null,
              );
            },
          );
        },
      )),
      ]),
      floatingActionButton: _assignable.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: _add,
              icon: const Icon(Icons.person_add),
              label: const Text('Add employee'),
            ),
    );
  }
}

class _ResetPasswordDialog extends StatefulWidget {
  const _ResetPasswordDialog({required this.name});

  final String name;

  @override
  State<_ResetPasswordDialog> createState() => _ResetPasswordDialogState();
}

class _ResetPasswordDialogState extends State<_ResetPasswordDialog> {
  final _password = TextEditingController();
  bool _hide = true;
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    final v = _password.text;
    if (v.isNotEmpty && v.length < 8) {
      setState(() => _error = 'At least 8 characters');
      return;
    }
    Navigator.pop(context, v);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Reset password for ${widget.name}?'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('The old password stops working.'),
          const SizedBox(height: 16),
          TextField(
            controller: _password,
            obscureText: _hide,
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(
              labelText: 'New password (optional)',
              helperText: 'Leave blank to make a temporary one',
              errorText: _error,
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: Icon(_hide
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined),
                onPressed: () => setState(() => _hide = !_hide),
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Reset')),
      ],
    );
  }
}

/// Changes someone's name, email or phone.
class _EditPersonDialog extends ConsumerStatefulWidget {
  const _EditPersonDialog({required this.member});

  final TeamMember member;

  @override
  ConsumerState<_EditPersonDialog> createState() => _EditPersonDialogState();
}

class _EditPersonDialogState extends ConsumerState<_EditPersonDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.member.displayName);
  late final _email = TextEditingController(text: widget.member.email);
  late final _phone = TextEditingController(text: widget.member.phone);
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final m = widget.member;
    final name = _name.text.trim();
    final email = _email.text.trim();
    final phone = _phone.text.trim();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(userAdminRepositoryProvider).updateUser(
            m.id,
            displayName: name == m.displayName ? null : name,
            // Older accounts switch to email sign-in when it is saved.
            email: email == m.email && m.emailLogin ? null : email,
            phone: phone == m.phone ? null : phone,
          );
      if (mounted) Navigator.pop(context, true);
    } on UserAdminException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.message;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit details'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              TextFormField(
                controller: _name,
                enabled: !_busy,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _email,
                enabled: !_busy,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                decoration: InputDecoration(
                  labelText: 'Email',
                  helperText: widget.member.emailLogin
                      ? 'They sign in with this'
                      : 'Saving switches their sign-in to this email',
                  helperMaxLines: 2,
                  border: const OutlineInputBorder(),
                ),
                validator: (v) => RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
                        .hasMatch((v ?? '').trim())
                    ? null
                    : 'Enter a valid email',
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phone,
                enabled: !_busy,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    _error!,
                    style:
                        TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _busy ? null : _submit,
          child: Text(_busy ? 'Saving...' : 'Save'),
        ),
      ],
    );
  }
}

class _AddPersonDialog extends ConsumerStatefulWidget {
  const _AddPersonDialog({required this.companyId, required this.roles});

  final String companyId;
  final List<UserRole> roles;

  @override
  ConsumerState<_AddPersonDialog> createState() => _AddPersonDialogState();
}

class _AddPersonDialogState extends ConsumerState<_AddPersonDialog> {
  final _formKey = GlobalKey<FormState>();
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;
  late UserRole _role = widget.roles.last; // the lowest role by default
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _first.dispose();
    _last.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final account = await ref.read(userAdminRepositoryProvider).createUser(
            firstName: _first.text,
            lastName: _last.text,
            email: _email.text.trim(),
            password: _password.text.isEmpty ? null : _password.text,
            role: _role,
            companyId: widget.companyId,
          );
      if (mounted) Navigator.pop(context, account);
    } on UserAdminException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.message;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add employee'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _first,
                enabled: !_busy,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'First name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Enter a first name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _last,
                enabled: !_busy,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Last name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Enter a last name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _email,
                enabled: !_busy,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  helperText: 'They sign in with this',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  final t = v?.trim() ?? '';
                  if (t.isEmpty) return 'Enter an email';
                  if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(t)) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _password,
                enabled: !_busy,
                obscureText: _hidePassword,
                autocorrect: false,
                decoration: InputDecoration(
                  labelText: 'Password (optional)',
                  helperText: 'Leave blank to make a temporary one',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(_hidePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined),
                    onPressed: () =>
                        setState(() => _hidePassword = !_hidePassword),
                  ),
                ),
                validator: (v) => (v != null && v.isNotEmpty && v.length < 8)
                    ? 'At least 8 characters'
                    : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<UserRole>(
                initialValue: _role,
                decoration: const InputDecoration(
                  labelText: 'Role',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final r in widget.roles)
                    DropdownMenuItem(value: r, child: Text(r.label)),
                ],
                onChanged: _busy ? null : (r) => setState(() => _role = r ?? _role),
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _busy ? null : _submit,
          child: _busy
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Create'),
        ),
      ],
    );
  }
}

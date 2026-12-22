import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_controller.dart';
import 'credentials_dialog.dart';
import 'manage_users_screen.dart';
import 'user_admin_repository.dart';

/// Platform admin only: every company, and ways to add or delete one.
class CompaniesScreen extends ConsumerStatefulWidget {
  const CompaniesScreen({super.key});

  @override
  ConsumerState<CompaniesScreen> createState() => _CompaniesScreenState();
}

class _CompaniesScreenState extends ConsumerState<CompaniesScreen> {
  late Future<List<Company>> _future;

  @override
  void initState() {
    super.initState();
    _future = ref.read(userAdminRepositoryProvider).listCompanies();
  }

  void _reload() {
    setState(() {
      _future = ref.read(userAdminRepositoryProvider).listCompanies();
    });
  }

  Future<void> _add() async {
    final result = await showDialog<({String company, NewAccount owner})>(
      context: context,
      builder: (_) => const _NewCompanyDialog(),
    );
    if (result == null || !mounted) return;
    _reload();
    await showCredentialsDialog(
      context,
      title: '${result.company} created',
      name: 'Owner: ${result.owner.displayName}',
      signInName: result.owner.signInName,
      password: result.owner.password,
      generated: result.owner.generated,
    );
  }

  Future<void> _delete(Company company) async {
    final deleted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _DeleteCompanyDialog(company: company),
    );
    if (!mounted) return;
    // Also after a failure, since some of it may be gone.
    _reload();
    if (deleted == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${company.name} deleted')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final myCompany = ref.watch(authControllerProvider).user?.companyId;
    return Scaffold(
      appBar: AppBar(title: const Text('Companies')),
      body: FutureBuilder<List<Company>>(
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
          final companies = snap.data ?? [];
          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 88),
            itemCount: companies.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final c = companies[i];
              return ListTile(
                leading: const Icon(Icons.business),
                title: Text(c.name),
                // Your own company can't be deleted.
                trailing: c.id == myCompany
                    ? null
                    : PopupMenuButton<void>(
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            onTap: () => _delete(c),
                            child: Text(
                              'Delete company',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          ),
                        ],
                      ),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ManageUsersScreen(
                      companyId: c.id,
                      companyName: c.name,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _add,
        icon: const Icon(Icons.add_business),
        label: const Text('New company'),
      ),
    );
  }
}

/// Deleting needs the company's name typed in, so it can't happen by accident.
class _DeleteCompanyDialog extends ConsumerStatefulWidget {
  const _DeleteCompanyDialog({required this.company});

  final Company company;

  @override
  ConsumerState<_DeleteCompanyDialog> createState() =>
      _DeleteCompanyDialogState();
}

class _DeleteCompanyDialogState extends ConsumerState<_DeleteCompanyDialog> {
  final _name = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(userAdminRepositoryProvider)
          .deleteCompany(widget.company.id, _name.text.trim());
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
    final scheme = Theme.of(context).colorScheme;
    final matches = _name.text.trim() == widget.company.name.trim();
    return AlertDialog(
      title: Text('Delete ${widget.company.name}?'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'This permanently deletes every account, job, photo, room scan '
              "and setting in this company. It can't be undone.",
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _name,
              enabled: !_busy,
              autocorrect: false,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: 'Type the company name to confirm',
                hintText: widget.company.name,
                border: const OutlineInputBorder(),
              ),
            ),
            if (_busy)
              const Padding(
                padding: EdgeInsets.only(top: 12),
                child: Text('Deleting. This can take a minute.'),
              ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  '$_error\nYou can try again.',
                  style: TextStyle(color: scheme.error),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: scheme.error,
            foregroundColor: scheme.onError,
          ),
          onPressed: _busy || !matches ? null : _submit,
          child: Text(_busy ? 'Deleting...' : 'Delete for good'),
        ),
      ],
    );
  }
}

class _NewCompanyDialog extends ConsumerStatefulWidget {
  const _NewCompanyDialog();

  @override
  ConsumerState<_NewCompanyDialog> createState() => _NewCompanyDialogState();
}

class _NewCompanyDialogState extends ConsumerState<_NewCompanyDialog> {
  final _formKey = GlobalKey<FormState>();
  final _company = TextEditingController();
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _company.dispose();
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
      final owner = await ref.read(userAdminRepositoryProvider).createCompany(
            companyName: _company.text.trim(),
            ownerFirstName: _first.text,
            ownerLastName: _last.text,
            ownerEmail: _email.text.trim(),
            ownerPassword: _password.text.isEmpty ? null : _password.text,
          );
      if (mounted) {
        Navigator.pop(context, (company: _company.text.trim(), owner: owner));
      }
    } on UserAdminException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.message;
        });
      }
    }
  }

  String? _required(String? v, String what) =>
      (v == null || v.trim().isEmpty) ? 'Enter $what' : null;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New company'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _company,
                enabled: !_busy,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Company name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => _required(v, 'a company name'),
              ),
              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('First owner account'),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _first,
                enabled: !_busy,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Owner first name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => _required(v, 'a first name'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _last,
                enabled: !_busy,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Owner last name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => _required(v, 'a last name'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _email,
                enabled: !_busy,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                decoration: const InputDecoration(
                  labelText: 'Owner email',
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

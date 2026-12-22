import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

import '../../core/app_theme.dart';
import '../../core/backend_config.dart';
import 'auth_repository.dart';
import 'supabase_auth_repository.dart';

/// A profile photo by its storage path. Kept on the phone after the first
/// download, so it also shows offline. Each new photo gets a new path.
final _avatarBytesProvider =
    FutureProvider.family<Uint8List?, String>((ref, path) async {
  if (!backendConfigured) return null;
  final dir = await getTemporaryDirectory();
  final file = File(p.join(dir.path, 'avatar_${p.basename(path)}'));
  if (await file.exists()) return file.readAsBytes();

  // If this fails (no signal), Riverpod tries again by itself.
  final bytes = await Supabase.instance.client.storage
      .from(SupabaseAuthRepository.avatarBucket)
      .download(path);
  try {
    await file.writeAsBytes(bytes);
  } catch (_) {
    // Only a saved copy, so carry on without it.
  }
  return bytes;
});

/// The person's photo in a circle, or their initial if there isn't one.
class UserAvatar extends ConsumerWidget {
  const UserAvatar({super.key, required this.user, this.radius = 20});

  final AppUser user;
  final double radius;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final path = user.avatarPath;
    final bytes =
        path == null ? null : ref.watch(_avatarBytesProvider(path)).value;
    final name = user.displayName.trim();
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.yellow,
      foregroundImage: bytes == null ? null : MemoryImage(bytes),
      // An unreadable picture just leaves the initial showing.
      onForegroundImageError: bytes == null ? null : (_, __) {},
      child: Text(
        name.isEmpty
            ? '?'
            : String.fromCharCode(name.runes.first).toUpperCase(),
        style: TextStyle(
          color: const Color(0xFF241D00),
          fontSize: radius * 0.8,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../items/affected_item_form_screen.dart';
import '../items/affected_items_tab.dart';
import '../jobs/job_repository.dart';
import '../jobs/job_status.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import 'add_photo_flow.dart';
import 'photo_download.dart';
import 'photo_image.dart';
import 'photo_repository.dart';
import 'photo_viewer_screen.dart';

enum _Show { all, affected, unlabeled, labeled }

enum _Sort {
  newest('Newest'),
  oldest('Oldest'),
  room('Room A-Z');

  const _Sort(this.label);
  final String label;
}

/// Two tabs for one job: Photos and Affected items.
/// Photos are split into Affected items, Unlabeled (no room) and Labeled
/// (grouped by room). Search as you type, sort, and filter by category.
class JobPhotosScreen extends ConsumerStatefulWidget {
  const JobPhotosScreen({super.key, required this.jobId, this.initialTab = 0});

  final String jobId;

  /// 0 = Photos, 1 = Affected items.
  final int initialTab;

  @override
  ConsumerState<JobPhotosScreen> createState() => _JobPhotosScreenState();
}

class _JobPhotosScreenState extends ConsumerState<JobPhotosScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTab,
    )..addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  String _query = '';
  _Show _show = _Show.all;
  _Sort _sort = _Sort.newest;
  String? _category;

  /// The photos ticked for download. Null when not choosing.
  Set<String>? _picked;

  /// Owners and managers only: these are the insides of customers' homes, and
  /// a saved copy can't be taken back when someone leaves.
  bool get _canDownload =>
      ref.read(authControllerProvider).user?.role.canManageJobs ?? false;

  void _toggle(Photo ph) => setState(() {
        final picked = _picked ??= {};
        if (!picked.remove(ph.id)) picked.add(ph.id);
      });

  Future<void> _download(List<Photo> photos, String jobName) async {
    final opened = await downloadPhotos(
      context,
      ref.read(photoRepositoryProvider),
      photos,
      jobName: jobName,
    );
    if (opened && mounted) setState(() => _picked = null);
  }

  bool _matches(Photo ph) {
    if (_category != null &&
        (isAffectedPhoto(ph) || ph.category != _category)) {
      return false;
    }
    final words = _query
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty);
    if (words.isEmpty) return true;
    final hay = [
      ph.caption,
      ph.roomName,
      photoLabel(ph),
      ph.takenBy,
    ].whereType<String>().join(' ').toLowerCase();
    return words.every(hay.contains);
  }

  /// Whether a section is on screen with the current choice.
  bool _shows(_Show section) => _show == _Show.all || _show == section;

  int _compare(Photo a, Photo b) {
    switch (_sort) {
      case _Sort.newest:
        return b.takenAt.compareTo(a.takenAt);
      case _Sort.oldest:
        return a.takenAt.compareTo(b.takenAt);
      case _Sort.room:
        final c = (a.roomName ?? '')
            .toLowerCase()
            .compareTo((b.roomName ?? '').toLowerCase());
        return c != 0 ? c : b.takenAt.compareTo(a.takenAt);
    }
  }

  void _open(List<Photo> ordered, Photo ph) {
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder: (_) => PhotoViewerScreen(
          photos: ordered,
          initialIndex: ordered.indexWhere((p) => p.id == ph.id),
        ),
      ),
    );
  }

  Widget _header(String text, {bool sub = false}) {
    final theme = Theme.of(context);
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, sub ? 8 : 16, 16, 6),
        child: Text(
          text,
          style: sub
              ? theme.textTheme.labelLarge
              : theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
        ),
      ),
    );
  }

  Widget _grid(List<Photo> list, List<Photo> ordered, {bool showRoom = false}) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 120,
          mainAxisSpacing: 6,
          crossAxisSpacing: 6,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, i) {
            final ph = list[i];
            final picked = _picked?.contains(ph.id) ?? false;
            return GestureDetector(
              onTap: () =>
                  _picked == null ? _open(ordered, ph) : _toggle(ph),
              onLongPress: _canDownload ? () => _toggle(ph) : null,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PhotoImage(
                      key: ValueKey(ph.id),
                      photo: ph,
                      cacheWidth: 300,
                    ),
                    if (showRoom && cleanRoom(ph.roomName) != null)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          color: Colors.black54,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          child: Text(
                            ph.roomName!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 11),
                          ),
                        ),
                      ),
                    if (_picked != null)
                      ColoredBox(
                        color: picked ? Colors.black45 : Colors.transparent,
                        child: Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Icon(
                              picked
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                              color: Colors.white,
                              shadows: const [
                                Shadow(color: Colors.black, blurRadius: 4),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
          childCount: list.length,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final job = ref.watch(jobProvider(widget.jobId)).value;
    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();
    final all =
        ref.watch(jobPhotosProvider(widget.jobId)).value ?? const <Photo>[];

    final filtered = all.where(_matches).toList()..sort(_compare);
    final affected = filtered.where(isAffectedPhoto).toList();
    final ordinary = filtered.where((p) => !isAffectedPhoto(p)).toList();
    final unlabeled =
        ordinary.where((p) => cleanRoom(p.roomName) == null).toList();
    final labeled =
        ordinary.where((p) => cleanRoom(p.roomName) != null).toList();

    // Labeled photos grouped by room (case-insensitive), rooms A-Z.
    final rooms = <String, List<Photo>>{};
    final roomNames = <String, String>{};
    for (final ph in labeled) {
      final key = ph.roomName!.trim().toLowerCase();
      roomNames.putIfAbsent(key, () => ph.roomName!.trim());
      rooms.putIfAbsent(key, () => []).add(ph);
    }
    final roomKeys = rooms.keys.toList()..sort();

    // The order the photos appear on screen, used by the full-screen viewer.
    final ordered = <Photo>[
      if (_shows(_Show.affected)) ...affected,
      if (_shows(_Show.unlabeled)) ...unlabeled,
      if (_shows(_Show.labeled))
        for (final k in roomKeys) ...rooms[k]!,
    ];

    final urgent = job != null && settings.isUrgent(job.lossType);

    final picking = _picked != null && _tabs.index == 0;
    // Only what is on screen, so a filter never hides something being sent.
    final chosen = [
      for (final ph in ordered)
        if (_picked?.contains(ph.id) ?? false) ph,
    ];
    final barText = TextButton.styleFrom(
      foregroundColor:
          urgent ? Colors.white : Theme.of(context).colorScheme.onSurface,
    );

    final screen = Scaffold(
      appBar: AppBar(
        leading: picking
            ? IconButton(
                tooltip: 'Stop choosing',
                icon: const Icon(Icons.close),
                onPressed: () => setState(() => _picked = null),
              )
            : null,
        title: Text(
          picking
              ? '${chosen.length} selected'
              : job?.clientName ?? 'Photos',
        ),
        actions: [
          if (picking) ...[
            TextButton(
              style: barText,
              onPressed: () => setState(() => _picked =
                  chosen.length == ordered.length
                      ? {}
                      : {for (final ph in ordered) ph.id}),
              child: Text(chosen.length == ordered.length ? 'None' : 'All'),
            ),
            TextButton(
              style: barText,
              onPressed: chosen.isEmpty
                  ? null
                  : () => _download(chosen, job?.clientName ?? ''),
              child: const Text('Download'),
            ),
          ] else if (_canDownload && _tabs.index == 0 && ordered.isNotEmpty)
            TextButton(
              style: barText,
              onPressed: () => setState(() => _picked = {}),
              child: const Text('Select'),
            ),
        ],
        backgroundColor: urgent ? emergencyColor : null,
        foregroundColor: urgent ? Colors.white : null,
        bottom: TabBar(
          controller: _tabs,
          labelColor: urgent ? Colors.white : null,
          unselectedLabelColor: urgent ? Colors.white70 : null,
          indicatorColor: urgent ? Colors.white : null,
          tabs: const [Tab(text: 'Photos'), Tab(text: 'Affected items')],
        ),
      ),
      // IndexedStack keeps each tab's search and scroll position.
      body: IndexedStack(
        index: _tabs.index,
        children: [
          _photosTab(all, filtered, affected, unlabeled, labeled, ordered, rooms,
              roomNames, roomKeys),
          AffectedItemsTab(jobId: widget.jobId),
        ],
      ),
      floatingActionButton: picking
          ? null
          : _tabs.index == 0
          ? FloatingActionButton.extended(
              onPressed: () => addPhotoToJob(context, ref, widget.jobId),
              icon: const Icon(Icons.add_a_photo_outlined),
              label: const Text('Add photo'),
            )
          : FloatingActionButton.extended(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => AffectedItemFormScreen(jobId: widget.jobId),
                ),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Add item'),
            ),
    );

    return PopScope(
      // Going back while choosing only stops choosing.
      canPop: !picking,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _picked = null);
      },
      child: screen,
    );
  }

  Widget _photosTab(
    List<Photo> all,
    List<Photo> filtered,
    List<Photo> affected,
    List<Photo> unlabeled,
    List<Photo> labeled,
    List<Photo> ordered,
    Map<String, List<Photo>> rooms,
    Map<String, String> roomNames,
    List<String> roomKeys,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search room, notes, category, who took it',
              prefixIcon: const Icon(Icons.search),
              border: const OutlineInputBorder(),
              isDense: true,
              suffixIcon: _query.isEmpty
                  ? null
                  : const Icon(Icons.filter_alt, size: 18),
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              for (final (s, label) in [
                (_Show.all, 'All (${filtered.length})'),
                (_Show.affected, 'Affected items (${affected.length})'),
                (_Show.unlabeled, 'Unlabeled (${unlabeled.length})'),
                (_Show.labeled, 'Labeled (${labeled.length})'),
              ])
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(label),
                    selected: _show == s,
                    onSelected: (_) => setState(() {
                      _show = s;
                      // The categories below are for ordinary photos.
                      if (s == _Show.affected) _category = null;
                    }),
                  ),
                ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              const Text('Sort'),
              const SizedBox(width: 8),
              for (final s in _Sort.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(s.label),
                    selected: _sort == s,
                    onSelected: (_) => setState(() => _sort = s),
                  ),
                ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: const Text('Any category'),
                  selected: _category == null,
                  onSelected: (_) => setState(() => _category = null),
                ),
              ),
              for (final e in photoCategories.entries)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(e.value),
                    selected: _category == e.key,
                    onSelected: (_) => setState(() {
                      _category = _category == e.key ? null : e.key;
                      if (_show == _Show.affected) _show = _Show.all;
                    }),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: all.isEmpty
              ? const Center(child: Text('No photos on this job yet.'))
              : ordered.isEmpty
                  ? const Center(child: Text('No photos match.'))
                  : CustomScrollView(
                      slivers: [
                        if (_shows(_Show.affected) && affected.isNotEmpty) ...[
                          _header('Affected items (${affected.length})'),
                          _grid(affected, ordered, showRoom: true),
                        ],
                        if (_shows(_Show.unlabeled) && unlabeled.isNotEmpty) ...[
                          _header('Unlabeled (${unlabeled.length})'),
                          _grid(unlabeled, ordered),
                        ],
                        if (_shows(_Show.labeled) && labeled.isNotEmpty) ...[
                          _header('Labeled (${labeled.length})'),
                          for (final k in roomKeys) ...[
                            _header('${roomNames[k]} (${rooms[k]!.length})',
                                sub: true),
                            _grid(rooms[k]!, ordered),
                          ],
                        ],
                        const SliverToBoxAdapter(child: SizedBox(height: 96)),
                      ],
                    ),
        ),
      ],
    );
  }
}

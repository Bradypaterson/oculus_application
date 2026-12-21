import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../photos/photo_image.dart';
import 'affected_item_form_screen.dart';
import 'affected_item_repository.dart';

/// "Affected items" tab on a job's Photos screen: damaged and non-salvageable
/// contents, with search and filters.
class AffectedItemsTab extends ConsumerStatefulWidget {
  const AffectedItemsTab({super.key, required this.jobId});

  final String jobId;

  @override
  ConsumerState<AffectedItemsTab> createState() => _AffectedItemsTabState();
}

class _AffectedItemsTabState extends ConsumerState<AffectedItemsTab> {
  String _query = '';
  String? _condition;
  String? _category;

  bool _matches(AffectedItem i) {
    if (_condition != null && i.condition != _condition) return false;
    if (_category != null && i.category != _category) return false;
    final hay = [
      i.name,
      i.roomName,
      i.notes,
      i.recordedBy,
      itemCategoryLabel(i.category),
      itemConditionLabel(i.condition),
    ].whereType<String>().join(' ').toLowerCase();
    return _query
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .every(hay.contains);
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(right: 8),
        child: ChoiceChip(
          label: Text(label),
          selected: selected,
          onSelected: (_) => setState(onTap),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final all = ref.watch(jobItemsProvider(widget.jobId)).value ??
        const <AffectedItem>[];
    final photos = ref.watch(itemPhotosProvider(widget.jobId)).value ??
        const <String, List<Photo>>{};
    final theme = Theme.of(context);
    final shown = all.where(_matches).toList();
    // Only offer categories this job uses.
    final used = {for (final i in all) i.category};

    int count(String condition) =>
        all.where((i) => i.condition == condition).length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(
              hintText: 'Search item, room, category, notes',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              _chip('All (${all.length})', _condition == null,
                  () => _condition = null),
              for (final e in itemConditions.entries)
                _chip('${e.value} (${count(e.key)})', _condition == e.key,
                    () => _condition = e.key),
            ],
          ),
        ),
        if (used.length > 1)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                _chip('Any category', _category == null, () => _category = null),
                for (final e in itemCategories.entries)
                  if (used.contains(e.key))
                    _chip(e.value, _category == e.key,
                        () => _category = e.key),
              ],
            ),
          ),
        Expanded(
          child: shown.isEmpty
              ? Center(
                  child: Text(all.isEmpty
                      ? 'No affected items yet.'
                      : 'No items match.'),
                )
              : ListView.separated(
                  padding: const EdgeInsets.only(bottom: 96),
                  itemCount: shown.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final i = shown[index];
                    final pics = photos[i.id] ?? const <Photo>[];
                    final lost = i.condition == 'non_salvageable';
                    return ListTile(
                      leading: SizedBox(
                        width: 56,
                        height: 56,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: pics.isEmpty
                              ? Container(
                                  color:
                                      theme.colorScheme.surfaceContainerHighest,
                                  child: const Icon(Icons.chair_outlined),
                                )
                              : PhotoImage(
                                  key: ValueKey(pics.first.id),
                                  photo: pics.first,
                                  cacheWidth: 150,
                                ),
                        ),
                      ),
                      title: Text(
                          i.quantity > 1 ? '${i.name} (x${i.quantity})' : i.name),
                      subtitle: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: itemConditionLabel(i.condition),
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: lost ? theme.colorScheme.error : null,
                              ),
                            ),
                            TextSpan(
                              text: [
                                '',
                                itemCategoryLabel(i.category),
                                if (i.roomName != null) i.roomName!,
                              ].join(' • '),
                            ),
                          ],
                        ),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => AffectedItemFormScreen(
                            jobId: widget.jobId,
                            item: i,
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

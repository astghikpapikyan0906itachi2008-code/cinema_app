import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/media_card.dart';
import '../../models/media_items.dart';

class SearchScreen extends StatefulWidget {
  final List<MediaItem> items;
  final ValueChanged<MediaItem> onItemTap;

  const SearchScreen({super.key, required this.items, required this.onItemTap});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const _filters = ['Բոլորը', 'Ֆիլմ', 'Սերիալ', 'Բարձր վարկ.'];

  String _query = '';
  int _filterIndex = 0;

  bool _matches(MediaItem item) {
    final q = _query.toLowerCase();
    final byQuery =
        item.title.toLowerCase().contains(q) ||
        item.genre.toLowerCase().contains(q);
    if (!byQuery) return false;

    switch (_filterIndex) {
      case 1:
        return item.type == MediaType.movie;
      case 2:
        return item.type == MediaType.series;
      case 3:
        return item.rating >= 8.8;
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = widget.items.where(_matches).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Որոնում')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                hintText: 'Որոնել ֆիլմ, սերիալ կամ ժանր...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => ChoiceChip(
                label: Text(_filters[i]),
                selected: _filterIndex == i,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: _filterIndex == i
                      ? Colors.white
                      : AppColors.textPrimary,
                ),
                onSelected: (_) => setState(() => _filterIndex = i),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(
                    icon: Icons.search_off_rounded,
                    message: 'Արդյունքներ չեն գտնվել',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    itemCount: results.length,
                    itemBuilder: (_, i) => MediaCard(
                      item: results[i],
                      onTap: () => widget.onItemTap(results[i]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
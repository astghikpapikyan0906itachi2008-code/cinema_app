import 'package:flutter/material.dart';

import '../../core/widgets/empty_state.dart';
import '../../core/widgets/media_card.dart';
import '../../core/widgets/segment_toggle.dart';
import '../../models/media_items.dart';

class MyListScreen extends StatefulWidget {
  final List<MediaItem> items;
  final ValueChanged<MediaItem> onItemTap;
  final VoidCallback onUpdate;

  const MyListScreen({
    super.key,
    required this.items,
    required this.onItemTap,
    required this.onUpdate,
  });

  @override
  State<MyListScreen> createState() => _MyListScreenState();
}

class _MyListScreenState extends State<MyListScreen> {
  bool _showWatched = false;

  @override
  Widget build(BuildContext context) {
    final listItems = widget.items
        .where((e) => _showWatched ? e.isWatched : e.inWatchlist)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Իմ ցուցակը')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: SegmentToggle(
              labels: const ['Դիտելու', 'Դիտած'],
              selectedIndex: _showWatched ? 1 : 0,
              onChanged: (i) => setState(() => _showWatched = i == 1),
            ),
          ),
          Expanded(
            child: listItems.isEmpty
                ? EmptyState(
                    icon: _showWatched
                        ? Icons.visibility_off_outlined
                        : Icons.bookmark_add_outlined,
                    message: _showWatched
                        ? 'Դեռ չեք նշել դիտած ֆիլմեր կամ սերիալներ։'
                        : 'Ձեր «Դիտելու» ցուցակը դատարկ է։',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    itemCount: listItems.length,
                    itemBuilder: (_, i) {
                      final item = listItems[i];
                      return MediaCard(
                        item: item,
                        onTap: () => widget.onItemTap(item),
                        trailing: Checkbox(
                          value: item.isWatched,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          onChanged: (v) {
                            setState(() {
                              item.isWatched = v ?? false;
                              if (item.isWatched) item.inWatchlist = false;
                            });
                            widget.onUpdate();
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
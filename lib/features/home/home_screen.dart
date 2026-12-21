import 'package:flutter/material.dart';

import '../../core/widgets/featured_card.dart';
import '../../core/widgets/media_card.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/segment_toggle.dart';
import '../../models/media_items.dart';

class HomeScreen extends StatefulWidget {
  final List<MediaItem> items;
  final ValueChanged<MediaItem> onItemTap;

  const HomeScreen({super.key, required this.items, required this.onItemTap});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  MediaType _selectedType = MediaType.movie;

  @override
  Widget build(BuildContext context) {
    final filtered =
        widget.items.where((e) => e.type == _selectedType).toList();
    final featured = filtered.take(5).toList();
    final topRated = [...filtered]
      ..sort((a, b) => b.rating.compareTo(a.rating));

    return Scaffold(
      appBar: AppBar(title: const Text('🎬 MovieList')),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: SegmentToggle(
                labels: const ['Ֆիլմեր', 'Սերիալներ'],
                selectedIndex: _selectedType == MediaType.movie ? 0 : 1,
                onChanged: (i) => setState(() {
                  _selectedType = i == 0 ? MediaType.movie : MediaType.series;
                }),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SectionHeader('Հանրամատչելի')),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 210,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: featured.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (_, i) => FeaturedCard(
                  item: featured[i],
                  onTap: () => widget.onItemTap(featured[i]),
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SectionHeader('Լավագույն գնահատվածները'),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            sliver: SliverList.builder(
              itemCount: topRated.length,
              itemBuilder: (_, i) => MediaCard(
                item: topRated[i],
                onTap: () => widget.onItemTap(topRated[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
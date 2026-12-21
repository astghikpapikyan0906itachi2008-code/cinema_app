import 'package:flutter/material.dart';

import '../../data/movies_data.dart';
import '../../models/media_items.dart';
import '../details/details_screen.dart';
import '../home/home_screen.dart';
import '../my_list/my_list_screen.dart';
import '../search/search_screen.dart';
import '../stats/stats_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  final List<MediaItem> _items = initialMoviesData;

  void _refresh() => setState(() {});

  Future<void> _openDetails(MediaItem item) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailsScreen(item: item, onUpdate: _refresh),
      ),
    );
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(items: _items, onItemTap: _openDetails),
          SearchScreen(items: _items, onItemTap: _openDetails),
          MyListScreen(
            items: _items,
            onItemTap: _openDetails,
            onUpdate: _refresh,
          ),
          StatsScreen(items: _items),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Գլխավոր',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search_rounded),
            label: 'Որոնում',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Իմ ցուցակը',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded),
            label: 'Վիճակագր.',
          ),
        ],
      ),
    );
  }
}
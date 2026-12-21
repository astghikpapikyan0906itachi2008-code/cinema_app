import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/stat_card.dart';
import '../../models/media_items.dart';

class StatsScreen extends StatelessWidget {
  final List<MediaItem> items;

  const StatsScreen({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final watched = items.where((e) => e.isWatched).toList();
    final watchedMovies =
        watched.where((e) => e.type == MediaType.movie).length;
    final watchedSeries =
        watched.where((e) => e.type == MediaType.series).length;
    final watchlistCount = items.where((e) => e.inWatchlist).length;

    final genreCounts = <String, int>{};
    for (final item in watched) {
      genreCounts[item.genre] = (genreCounts[item.genre] ?? 0) + 1;
    }
    final topGenres = (genreCounts.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value)))
        .take(5)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Վիճակագրություն')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        children: [
          Row(
            children: [
              Expanded(
                child: StatCard(
                  icon: Icons.movie_outlined,
                  title: 'Դիտած ֆիլմեր',
                  value: '$watchedMovies',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  icon: Icons.tv_rounded,
                  title: 'Դիտած սերիալներ',
                  value: '$watchedSeries',
                  color: AppColors.chart[1],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          StatCard(
            icon: Icons.bookmark_outline_rounded,
            title: 'Սպասող (Դիտելու ցուցակում)',
            value: '$watchlistCount',
            color: AppColors.chart[2],
          ),
          const SectionHeader('Դիտված ժանրերի բաշխվածություն'),
          if (topGenres.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Դեռ դիտած տվյալներ չկան։',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  for (var i = 0; i < topGenres.length; i++)
                    _GenreBar(
                      label: topGenres[i].key,
                      count: topGenres[i].value,
                      ratio: topGenres[i].value / watched.length,
                      color: AppColors.chart[i % AppColors.chart.length],
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _GenreBar extends StatelessWidget {
  final String label;
  final int count;
  final double ratio;
  final Color color;

  const _GenreBar({
    required this.label,
    required this.count,
    required this.ratio,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(
                '$count',
                style: const TextStyle(color: AppColors.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 10,
              color: color,
              backgroundColor: color.withValues(alpha: 0.12),
            ),
          ),
        ],
      ),
    );
  }
}
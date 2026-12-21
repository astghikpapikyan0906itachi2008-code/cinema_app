import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/info_tile.dart';
import '../../core/widgets/poster_image.dart';
import '../../models/media_items.dart';
import '../rate/rate_review_screen.dart';

class DetailsScreen extends StatefulWidget {
  final MediaItem item;
  final VoidCallback onUpdate;

  const DetailsScreen({super.key, required this.item, required this.onUpdate});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  MediaItem get item => widget.item;

  void _toggleWatchlist() {
    setState(() => item.inWatchlist = !item.inWatchlist);
    widget.onUpdate();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            item.inWatchlist
                ? 'Ավելացվել է «Դիտելու» ցուցակում'
                : 'Հեռացվել է «Դիտելու» ցուցակից',
          ),
          duration: const Duration(seconds: 1),
        ),
      );
  }

  Future<void> _openRateScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RateReviewScreen(item: item)),
    );
    if (!mounted) return;
    setState(() {});
    widget.onUpdate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 340,
            backgroundColor: AppColors.background,
            leading: _CircleAction(
              icon: Icons.arrow_back_rounded,
              onTap: () => Navigator.pop(context),
            ),
            actions: [
              _CircleAction(
                icon: Icons.share_outlined,
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Կիսվել «${item.title}»-ով')),
                ),
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  PosterImage(path: item.imagePath, radius: 0),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.5, 1],
                        colors: [
                          Colors.transparent,
                          AppColors.background,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _MetaChip(text: '${item.year}'),
                      _MetaChip(text: item.genre),
                      _MetaChip(text: item.duration),
                      _MetaChip(
                        icon: Icons.star_rounded,
                        text: '${item.rating} / 10',
                        highlight: true,
                      ),
                    ],
                  ),
                  if (item.userRating != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Ձեր գնահատականը՝ ${item.userRating}',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  Text(
                    item.description,
                    style: const TextStyle(
                      height: 1.5,
                      fontSize: 15,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  InfoTile(
                    icon: Icons.movie_creation_outlined,
                    label: 'Ռեժիսոր',
                    value: item.director,
                  ),
                  const SizedBox(height: 10),
                  InfoTile(
                    icon: Icons.groups_outlined,
                    label: 'Դերասաններ',
                    value: item.cast,
                  ),
                  if (item.userReview != null &&
                      item.userReview!.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    InfoTile(
                      icon: Icons.rate_review_outlined,
                      label: 'Ձեր կարծիքը',
                      value: item.userReview!,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _toggleWatchlist,
                  icon: Icon(item.inWatchlist ? Icons.check : Icons.add),
                  label: Text(item.inWatchlist ? 'Ցուցակում է' : 'Դիտելու'),
                  style: FilledButton.styleFrom(
                    backgroundColor: item.inWatchlist
                        ? AppColors.success
                        : AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _openRateScreen,
                  icon: const Icon(Icons.star_outline_rounded),
                  label: const Text('Գնահատել'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleAction({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Material(
        color: Colors.black.withValues(alpha: 0.4),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final String text;
  final IconData? icon;
  final bool highlight;

  const _MetaChip({required this.text, this.icon, this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: highlight
            ? AppColors.star.withValues(alpha: 0.15)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: highlight ? null : Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: AppColors.star),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
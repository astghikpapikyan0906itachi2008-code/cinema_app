import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class PosterImage extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final double radius;

  const PosterImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.radius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.asset(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: width,
          height: height,
          color: AppColors.primarySoft,
          child: const Icon(Icons.movie_outlined, color: AppColors.primary),
        ),
      ),
    );
  }
}
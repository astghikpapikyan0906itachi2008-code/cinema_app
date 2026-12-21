enum MediaType { movie, series }

class MediaItem {
  final String id;
  final String title;
  final MediaType type;
  final int year;
  final String genre;
  final String duration;
  final double rating;
  final String director;
  final String cast;
  final String description;
  final String imagePath;

  // Օգտատիրոջ ինտերակտիվ տվյալները
  bool inWatchlist;
  bool isWatched;
  double? userRating;
  String? userReview;

  MediaItem({
    required this.id,
    required this.title,
    required this.type,
    required this.year,
    required this.genre,
    required this.duration,
    required this.rating,
    required this.director,
    required this.cast,
    required this.description,
    required this.imagePath,
    this.inWatchlist = false,
    this.isWatched = false,
    this.userRating,
    this.userReview,
  });
}
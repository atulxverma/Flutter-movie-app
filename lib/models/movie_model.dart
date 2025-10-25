class Movie {
  final String title;
  final String posterUrl;
  final String genre;
  final double rating;
  final String description; // naya field
  bool isFavorite;           // naya field

  Movie({
    required this.title,
    required this.posterUrl,
    required this.genre,
    required this.rating,
    required this.description, // required
    this.isFavorite = false,  // default false
  });
}

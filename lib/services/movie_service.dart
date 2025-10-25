import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_model.dart';

class MovieService {
  final String apiKey = '40e0ee5fec8a8684205c5ef352472e07';
  final String baseUrl = 'https://api.themoviedb.org/3';

  Future<List<Movie>> fetchMovies({int page = 1}) async {
    final url = Uri.parse('$baseUrl/movie/popular?api_key=$apiKey&language=en-US&page=$page');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];

      return results.map((json) => Movie(
        title: json['title'] ?? '',
        posterUrl: 'https://image.tmdb.org/t/p/w500${json['poster_path']}',
        genre: '', // ab hum genre id se map karenge
        rating: (json['vote_average'] ?? 0).toDouble(),
        description: json['overview'] ?? '',
      )).toList();
    } else {
      throw Exception('Failed to fetch movies');
    }
  }

  Future<Map<int, String>> fetchGenres() async {
    final url = Uri.parse('$baseUrl/genre/movie/list?api_key=$apiKey&language=en-US');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List genres = data['genres'];
      return {for (var g in genres) g['id']: g['name']};
    } else {
      throw Exception('Failed to fetch genres');
    }
  }
}

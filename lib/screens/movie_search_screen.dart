import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../widgets/movie_card.dart';
import '../services/movie_service.dart';
import 'movie_detail_screen.dart';

class MovieSearchScreen extends StatefulWidget {
  const MovieSearchScreen({super.key});

  @override
  State<MovieSearchScreen> createState() => _MovieSearchScreenState();
}

class _MovieSearchScreenState extends State<MovieSearchScreen> {
  final MovieService movieService = MovieService();
  List<Movie> allMovies = [];
  List<Movie> filteredMovies = [];
  Map<int, String> genres = {};
  String searchQuery = '';
  String selectedGenre = 'All';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchMoviesAndGenres();
  }

  Future<void> fetchMoviesAndGenres() async {
    genres = await movieService.fetchGenres();
    allMovies = await movieService.fetchMovies();
    setState(() {
      filteredMovies = allMovies;
      isLoading = false;
    });
  }

  void filterMovies() {
    setState(() {
      filteredMovies = allMovies.where((movie) {
        final matchesSearch = movie.title.toLowerCase().contains(searchQuery.toLowerCase());
        final matchesGenre = selectedGenre == 'All' || movie.genre.contains(selectedGenre);
        return matchesSearch && matchesGenre;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movie App'), backgroundColor: Colors.deepPurple),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Row(
              children: [
                // Filters panel
                Container(
                  width: 200,
                  color: Colors.grey[200],
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Filter by Genre', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      RadioListTile<String>(
                        title: const Text('All'),
                        value: 'All',
                        groupValue: selectedGenre,
                        onChanged: (value) {
                          selectedGenre = value!;
                          filterMovies();
                        },
                      ),
                      for (var g in genres.values)
                        RadioListTile<String>(
                          title: Text(g),
                          value: g,
                          groupValue: selectedGenre,
                          onChanged: (value) {
                            selectedGenre = value!;
                            filterMovies();
                          },
                        ),
                    ],
                  ),
                ),

                // Movies grid + search
                Expanded(
                  child: Column(
                    children: [
                      // Search bar
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search movies...',
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onChanged: (value) {
                            searchQuery = value;
                            filterMovies();
                          },
                        ),
                      ),
                      // Grid
                      Expanded(
                        child: filteredMovies.isEmpty
                            ? const Center(child: Text('No movies found'))
                            : GridView.builder(
                                padding: const EdgeInsets.all(8),
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 0.65,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                ),
                                itemCount: filteredMovies.length,
                                itemBuilder: (context, index) {
                                  final movie = filteredMovies[index];
                                  return MovieCard(
                                    movie: movie,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: movie)),
                                      );
                                    },
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

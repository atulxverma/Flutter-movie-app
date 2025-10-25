import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Movie()));
}

class Movie extends StatelessWidget {
  final List<dbMovie> movies = dbMovie.getMovieDetails();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Movies")),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (BuildContext context, int index) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Image Banner
              Container(
                width: double.infinity,
                height: 220,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: NetworkImage(movies[index].posterUrl),
                    fit: BoxFit.cover,
                    onError: (exception, stackTrace) {}, // avoid crash
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Movie Details Card
              Card(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Thumbnail on the Left
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          movies[index].posterUrl,
                          width: 90,
                          height: 120,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 90,
                              height: 120,
                              color: Colors.grey[300],
                              child: const Icon(Icons.broken_image, size: 40),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Movie Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movies[index].Title,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            movieDetailText("Year", movies[index].Year),
                            movieDetailText("Rated", movies[index].Rated),
                            movieDetailText("Runtime", movies[index].Runtime),
                            movieDetailText("Released", movies[index].Released),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Hobbies, Expertise & Certifications
              detailSection("Hobbies", "Watching Movies, Collecting Posters, Writing Reviews"),
              detailSection("Expertise (Awards)", movies[index].awards, color: Colors.orange),
              detailSection("Certifications", movies[index].certifications, color: Colors.green),

              const Divider(thickness: 1, indent: 16, endIndent: 16),

              // Scrolling Movie Posters
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Text(
                  "Other Movies",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 160,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: movies.length,
                  itemBuilder: (context, i) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          movies[i].posterUrl,
                          width: 110,
                          height: 160,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 110,
                              height: 160,
                              color: Colors.grey[300],
                              child: const Icon(Icons.broken_image, size: 40),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          );
        },
      ),
    );
  }

  // Widget for movie details text
  Widget movieDetailText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        "$label: $value",
        style: TextStyle(fontSize: 16, color: Colors.grey[700]),
      ),
    );
  }

  // Widget for hobbies, expertise & certifications
  Widget detailSection(String title, String content, {Color color = Colors.blueGrey}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Text(
        "$title: $content",
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: color),
      ),
    );
  }
}

// Movie data model
class dbMovie {
  String Title;
  String Year;
  String Rated;
  String Released;
  String Runtime;
  String posterUrl;
  String awards;
  String certifications;

  dbMovie(this.Title, this.Year, this.Rated, this.Released, this.Runtime, this.posterUrl, this.awards, this.certifications);

  static List<dbMovie> getMovieDetails() {
    return [
      dbMovie("Avatar", "2009", "PG-13", "18 Dec 2009", "162 min",
          "https://upload.wikimedia.org/wikipedia/en/d/d6/Avatar_%282009_film%29_poster.jpg",
          "3 Oscars", "Certified Blockbuster"),
      dbMovie("I Am Legend", "2007", "PG-13", "14 Dec 2007", "101 min",
          "https://upload.wikimedia.org/wikipedia/en/d/df/I_Am_Legend_%28film%29_poster.jpg",
          "Best Sci-Fi Movie", "IMDb Top 100"),
      dbMovie("300", "2006", "R", "09 Mar 2007", "117 min",
          "https://upload.wikimedia.org/wikipedia/en/5/5c/300poster.jpg",
          "Best Visual Effects", "Action Film Certified"),
      dbMovie("The Avengers", "2012", "PG-13", "04 May 2012", "143 min",
          "https://upload.wikimedia.org/wikipedia/en/f/f9/TheAvengers2012Poster.jpg",
          "Blockbuster of the Year", "Marvel Certified"),
      dbMovie("The Wolf of Wall Street", "2013", "R", "25 Dec 2013", "180 min",
          "https://upload.wikimedia.org/wikipedia/en/d/d8/The_Wolf_of_Wall_Street_%282013%29.png",
          "Golden Globe Winner", "Financial Drama Certified"),
    ];
  }
}

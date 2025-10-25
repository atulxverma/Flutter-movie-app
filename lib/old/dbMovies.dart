// import 'package:flutter/material.dart';

class dbMovie {
  static List<dbMovie> getMovieDetails()=>[
    dbMovie("Avatar","2009","PG-13","18 Dec 2009","162 min"),
    dbMovie("I Am Legend","2007","PG-13","14 Dec 2007","101 min"),
    dbMovie("300","2006","R","09 Mar 2007","117 min"),
    dbMovie("The Avengers","2012","PG-13","04 May 2012","143 min"),
    dbMovie("The Wolf of Wall Street","2013","R","25 Dec 2013","180 min")
    // dbMovie("Avengers","20","A"),
    // dbMovie("Avengers","20","A"),
    // dbMovie("Avengers","20","A"),
    // dbMovie("Avengers","20","A"),
    // dbMovie("Avengers","20","A"),
    // dbMovie("Avengers","20","A"),
    // dbMovie("Avengers","20","A"),
    // dbMovie("Avengers","20","A"),
    // dbMovie("Avengers","20","A"),
    // dbMovie("Avengers","20","A"),
  ];
  late String Title;
  late String Year;
  late String Rated;
  late String Released;
  late String Runtime;
  // late String Genre;
  // late String Director;
  // late String Writer;
  // late String Actors;
  // late String Plot;
  // late String Language;
  // late String Country;
  // late String Awards;
  // late String Poster;
  // late String Metascore;
  // late String imdbRating;
  // late String imdbVotes;
  // late String imdbID;
  // late String Type;
  // late String Response;
  // late String Images;

  dbMovie(
    this.Title,
    this.Year,
    this.Rated,
    // this.Released,
    // this.Runtime,
    // this.Genre,
    // this.Director,
    // this.Writer,
    // this.Actors,
    // this.Plot,
    // this.Language,
    // this.Country,
    // this.Awards,
    // this.Poster,
    // this.Metascore,
    // this.imdbRating,
    // this.imdbVotes,
    // this.imdbID,
    // this.Type,
    // this.Response,
  );
}

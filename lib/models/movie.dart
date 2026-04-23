class Movie {
  final String title;
  final String year;
  final String poster;
  final String plot;
  final String genre;
  final String director;
  final String actors;
  final String rating;
  final String runtime;
  final String language;
  final String country;
  final String imdbId;

  Movie({
    required this.title,
    required this.year,
    required this.poster,
    this.plot = '',
    this.genre = '',
    this.director = '',
    this.actors = '',
    this.rating = '',
    this.runtime = '',
    this.language = '',
    this.country = '',
    this.imdbId = '',
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title:    (json['Title']    ?? 'No Title').toString(),
      year:     (json['Year']     ?? '-').toString(),
      poster:   (json['Poster'] != null && json['Poster'] != 'N/A')
                    ? json['Poster'].toString() : '',
      plot:     (json['Plot']     ?? '').toString(),
      genre:    (json['Genre']    ?? '').toString(),
      director: (json['Director'] ?? '').toString(),
      actors:   (json['Actors']   ?? '').toString(),
      rating:   (json['imdbRating'] ?? '').toString(),
      runtime:  (json['Runtime']  ?? '').toString(),
      language: (json['Language'] ?? '').toString(),
      country:  (json['Country']  ?? '').toString(),
      imdbId:   (json['imdbID']   ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'Title': title, 'Year': year, 'Poster': poster,
    'Plot': plot, 'Genre': genre, 'Director': director,
    'Actors': actors, 'imdbRating': rating, 'Runtime': runtime,
    'Language': language, 'Country': country, 'imdbID': imdbId,
  };
}
class Movie {
  final String title;
  final int year;
  final List<String> genres;
  final String posterUrl;
  final double rating;

  const Movie({
    required this.title,
    required this.year,
    required this.genres,
    required this.posterUrl,
    required this.rating,
  });
}

const List<Movie> allMovies = [
  Movie(
    title: "The Dark Knight",
    year: 2008,
    genres: ["Action", "Drama"],
    posterUrl: "https://images.unsplash.com/photo-1478760329108-5c3ed9d495a0?q=80&w=400",
    rating: 9.0,
  ),
  Movie(
    title: "Inception",
    year: 2010,
    genres: ["Action", "Sci-Fi"],
    posterUrl: "https://images.unsplash.com/photo-1536440136628-849c177e76a1?q=80&w=400",
    rating: 8.8,
  ),
  Movie(
    title: "Spirited Away",
    year: 2001,
    genres: ["Animation", "Fantasy"],
    posterUrl: "https://images.unsplash.com/photo-1578632767115-351597cf2477?q=80&w=400",
    rating: 8.6,
  ),
  Movie(
    title: "Pulp Fiction",
    year: 1994,
    genres: ["Crime", "Drama"],
    posterUrl: "https://images.unsplash.com/photo-1594909122845-11baa439b7bf?q=80&w=400",
    rating: 8.9,
  ),
  Movie(
    title: "Interstellar",
    year: 2014,
    genres: ["Sci-Fi", "Drama"],
    posterUrl: "https://images.unsplash.com/photo-1451187580459-43490279c0fa?q=80&w=400",
    rating: 8.7,
  ),
  Movie(
    title: "Superbad",
    year: 2007,
    genres: ["Comedy"],
    posterUrl: "https://images.unsplash.com/photo-1579546929518-9e396f3cc809?q=80&w=400",
    rating: 7.6,
  ),
];
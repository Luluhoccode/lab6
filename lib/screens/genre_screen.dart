import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import 'widgets/movie_card.dart';

class GenreScreen extends StatefulWidget {
  const GenreScreen({super.key});

  @override
  State<GenreScreen> createState() => _GenreScreenState();
}

class _GenreScreenState extends State<GenreScreen> {
  final List<String> availableGenres = [
    "Action", "Drama", "Sci-Fi", "Animation", "Fantasy", "Crime", "Comedy"
  ];

  String _searchQuery = '';
  final Set<String> _selectedGenres = {};
  String _selectedSort = 'A–Z';


  List<Movie> get _filteredAndSortedMovies {
    List<Movie> filtered = allMovies.where((movie) {
      final matchesSearch = movie.title.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesGenre = _selectedGenres.isEmpty ||
          movie.genres.any((genre) => _selectedGenres.contains(genre));
      return matchesSearch && matchesGenre;
    }).toList();

    switch (_selectedSort) {
      case 'A–Z':
        filtered.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 'Z–A':
        filtered.sort((a, b) => b.title.compareTo(a.title));
        break;
      case 'Year':
        filtered.sort((a, b) => b.year.compareTo(a.year));
        break;
      case 'Rating':
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }
    return filtered;
  }

  void _clearFilters() {
    setState(() {
      _searchQuery = '';
      _selectedGenres.clear();
      _selectedSort = 'A–Z';
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredMovies = _filteredAndSortedMovies;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Find a Movie",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: -0.5),
                  ),
                  if (_selectedGenres.isNotEmpty)
                    Badge(
                      label: Text('${_selectedGenres.length}'),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      largeSize: 20,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: const Icon(Icons.filter_list),
                    ),
                ],
              ),
              const SizedBox(height: 16),


              TextField(
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: "Search by title...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
              ),
              const SizedBox(height: 16),


              const Text("Genres", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: availableGenres.map((genre) {
                  final isSelected = _selectedGenres.contains(genre);
                  return FilterChip(
                    label: Text(genre),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedGenres.add(genre);
                        } else {
                          _selectedGenres.remove(genre);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),


              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Text("Sort by:  "),
                      DropdownButton<String>(
                        value: _selectedSort,
                        underline: Container(height: 2, color: Theme.of(context).colorScheme.primary),
                        items: const [
                          DropdownMenuItem(value: 'A–Z', child: Text('A–Z')),
                          DropdownMenuItem(value: 'Z–A', child: Text('Z–A')),
                          DropdownMenuItem(value: 'Year', child: Text('Year')),
                          DropdownMenuItem(value: 'Rating', child: Text('Rating')),
                        ],
                        onChanged: (value) {
                          if (value != null) setState(() => _selectedSort = value);
                        },
                      ),
                    ],
                  ),
                  if (_searchQuery.isNotEmpty || _selectedGenres.isNotEmpty)
                    TextButton.icon(
                      onPressed: _clearFilters,
                      icon: const Icon(Icons.clear_all, size: 18),
                      label: const Text("Clear Filters"),
                    ),
                ],
              ),
              const SizedBox(height: 16),


              Expanded(
                child: filteredMovies.isEmpty
                    ? const Center(child: Text("No movies match your filters."))
                    : LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 800) {
                      return ListView.builder(
                        itemCount: filteredMovies.length,
                        itemBuilder: (context, index) {
                          return MovieCard(movie: filteredMovies[index], isTablet: false);
                        },
                      );
                    } else {
                      return GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 12,
                          childAspectRatio: 2.5,
                        ),
                        itemCount: filteredMovies.length,
                        itemBuilder: (context, index) {
                          return MovieCard(movie: filteredMovies[index], isTablet: true);
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../../../data/movie_model.dart';
import '../../../data/movie_list.dart';
import '../detail/movie_detail_screen.dart';

class MovieSearchDelegate extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    List<Movie> matchQuery = [];
    for (var movie in allMovies) {
      if (movie.title.toLowerCase().contains(query.toLowerCase())) {
        matchQuery.add(movie);
      }
    }
    return ListView.builder(
      itemCount: matchQuery.length,
      itemBuilder: (context, index) {
        var result = matchQuery[index];
        return ListTile(
          title: Text(result.title),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: result)),
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return Container(color: const Color(0xFF0F0F0F)); // সার্চ করার সময় কালো ব্যাকগ্রাউন্ড
  }
}
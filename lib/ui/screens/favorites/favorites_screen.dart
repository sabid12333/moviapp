import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../providers/favorite_provider.dart';
import '../../widgets/movie_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F), // অ্যাপের থিম অনুযায়ী ডার্ক ব্যাকগ্রাউন্ড
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "MY WATCHLIST",
          style: GoogleFonts.bebasNeue(
            fontSize: 28,
            letterSpacing: 1.5,
            color: Colors.white,
          ),
        ),
      ),
      // Consumer ব্যবহার করা হয়েছে যাতে ফেভারিট লিস্ট পরিবর্তন হলে UI আপডেট হয়
      body: Consumer<FavoriteProvider>(
        builder: (context, favoriteProvider, child) {
          final favoriteMovies = favoriteProvider.favoriteMovies;

          // ১. যদি ওয়াচলিস্ট খালি থাকে
          if (favoriteMovies.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: Colors.white.withOpacity(0.1),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Your watchlist is empty!",
                    style: GoogleFonts.dmSans(
                      color: Colors.white54,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Add movies to see them here.",
                    style: TextStyle(color: Colors.white24, fontSize: 14),
                  ),
                ],
              ),
            );
          }

          // ২. যদি ওয়াচলিস্টে মুভি থাকে (Grid View)
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            physics: const BouncingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,           // প্রতি লাইনে ২টা মুভি
              childAspectRatio: 0.68,      // পোস্টারের সাইজ রেশিও
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: favoriteMovies.length,
            itemBuilder: (context, index) {
              final movie = favoriteMovies[index];
              return MovieCard(
                movie: movie,
                isTrending: false, // সাধারণ মুভি কার্ড হিসেবে দেখাবে
              );
            },
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../../../data/movie_model.dart';
import '../screens/detail/movie_detail_screen.dart'; // ডিটেইল স্ক্রিন ইমপোর্ট করা হয়েছে

class MovieCard extends StatelessWidget {
  final Movie movie;
  final bool isTrending;

  const MovieCard({super.key, required this.movie, required this.isTrending});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // ১. এখানে ওনট্যাপ (onTap) ফাংশনটি নেভিগেশনের কাজ করছে[cite: 2]
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailScreen(movie: movie),
          ),
        );
      },
      child: Container(
        width: isTrending ? 160 : null,
        margin: isTrending ? const EdgeInsets.only(left: 16) : EdgeInsets.zero,
        decoration: BoxDecoration(
          color: const Color(
              0xFF1A1A1A), // আপনার HTML থিমের সাথে মিল রেখে[cite: 3]
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ২. মুভি পোস্টার ইমেজ অংশ
            Expanded(
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.network(
                  movie.imageUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(Icons.broken_image, color: Colors.white54),
                  ),
                ),
              ),
            ),
            // ৩. মুভির টাইটেল এবং রেটিং অংশ[cite: 3]
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star,
                          color: Color(0xFFFF9500), size: 14),
                      const SizedBox(width: 4),
                      Text(
                        movie.rating.toString(),
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

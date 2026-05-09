import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// আপনার প্রজেক্টের ফোল্ডার স্ট্রাকচার অনুযায়ী ইমপোর্ট পাথ
import '../../../data/movie_list.dart'; 
import '../../widgets/movie_card.dart';
import '../../widgets/trending_card.dart';
import 'search_delegate.dart'; // একই ফোল্ডারে থাকায় সরাসরি ইমপোর্ট

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: RichText(
          text: TextSpan(
            style: GoogleFonts.bebasNeue(fontSize: 32, letterSpacing: 2),
            children: const [
              TextSpan(text: 'MOVIE', style: TextStyle(color: Colors.white)),
              TextSpan(text: 'HUB', style: TextStyle(color: Color(0xFFFF9500))),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // আপনার স্ক্রিনশটে থাকা MovieSearchDelegate এখানে কল করা হয়েছে
              showSearch(
                context: context,
                delegate: MovieSearchDelegate(),
              );
            },
            icon: const Icon(Icons.search, color: Colors.white, size: 28),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ক্যাটাগরি চিপস সেকশন
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    CategoryChip(label: "All", isActive: true),
                    CategoryChip(label: "Action"),
                    CategoryChip(label: "Sci-Fi"),
                    CategoryChip(label: "Adventure"),
                    CategoryChip(label: "Crime"),
                  ],
                ),
              ),
            ),

            // ট্রেন্ডিং মুভি সেকশন
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Text(
                "🔥 Trending Now",
                style: GoogleFonts.dmSans(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: 260,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: allMovies.length,
                itemBuilder: (context, index) {
                  return TrendingCard(movie: allMovies[index]);
                },
              ),
            ),

            // সব মুভির গ্রিড ভিউ
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "All Movies",
                    style: GoogleFonts.dmSans(
                      fontSize: 20, 
                      fontWeight: FontWeight.bold, 
                      color: Colors.white,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("See All", style: TextStyle(color: Color(0xFFFF9500))),
                  ),
                ],
              ),
            ),
            
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.68,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: allMovies.length,
              itemBuilder: (context, index) {
                return MovieCard(
                  movie: allMovies[index], 
                  isTrending: false,
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ক্যাটাগরি চিপ উইজেট
class CategoryChip extends StatelessWidget {
  final String label;
  final bool isActive;

  const CategoryChip({super.key, required this.label, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFFF9500) : const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.black : Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
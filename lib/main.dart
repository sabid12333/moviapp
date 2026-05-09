import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart'; // প্রোভাইডার ইমপোর্ট
import 'app.dart'; // MainNavigation ফাইল
import 'providers/favorite_provider.dart'; // প্রোভাইডার লজিক ফাইল

void main() {
  runApp(
    // মাল্টি-প্রোভাইডার সেটআপ যাতে ভবিষ্যতে আরও ফিচার যোগ করা যায়
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
      ],
      child: const MovieHubApp(),
    ),
  );
}

class MovieHubApp extends StatelessWidget {
  const MovieHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MovieHub',
      
      // অ্যাপের গ্লোবাল থিম (HTML ডিজাইন অনুযায়ী ডার্ক থিম)
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        primaryColor: const Color(0xFFFF9500),
        
        // সব টেক্সটে DM Sans ফন্ট সেট করা
        textTheme: GoogleFonts.dmSansTextTheme(
          Theme.of(context).textTheme,
        ).apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
        
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
        ),
      ),

      // প্রথম স্ক্রিন হিসেবে মেইন নেভিগেশন (Home, Watchlist, Profile)
      home: const MainNavigation(), 
    );
  }
}
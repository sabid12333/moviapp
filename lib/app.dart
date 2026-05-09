import 'package:flutter/material.dart';
// আপনার ফোল্ডার স্ট্রাকচার অনুযায়ী এই ইমপোর্টগুলো যোগ করা হয়েছে
import 'ui/screens/home/home_screen.dart'; 
import 'ui/screens/favorites/favorites_screen.dart'; 

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  // ১. পেজগুলোর লিস্ট
  final List<Widget> _pages = [
    const HomeScreen(),      // ইনডেক্স ০
    const FavoritesScreen(), // ইনডেক্স ১
    const Center(
      child: Text(
        "Profile", 
        style: TextStyle(color: Colors.white, fontSize: 20)
      )
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: const Color(0xFF1A1A1A),
        selectedItemColor: const Color(0xFFFF9500),
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home), 
            label: "Home"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite), 
            label: "Watchlist"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person), 
            label: "Profile"
          ),
        ],
      ),
    );
  }
}
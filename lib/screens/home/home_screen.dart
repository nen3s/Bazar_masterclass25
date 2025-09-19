import 'package:flutter/material.dart';
import 'package:bazar_booksmobileapp/screens/home/dashboard_screen.dart';
import 'package:bazar_booksmobileapp/screens/home/book_list_screen.dart';
import 'package:bazar_booksmobileapp/screens/wishlist/wishlist_screen.dart';
import 'package:bazar_booksmobileapp/screens/profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final FocusNode _searchFocusNode = FocusNode();

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      DashboardScreen(searchFocusNode: _searchFocusNode),
      const BookListScreen(),
      const WishlistScreen(),
      ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(["Home", "Books", "Wishlist", "Profile"][_currentIndex]),
        leading: IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {
            _searchFocusNode.requestFocus();
          },
        ),
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Books"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Wishlist",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../services/guest_wishlist_service.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  List<Map<String, dynamic>> wishlist = [];

  @override
  void initState() {
    super.initState();
    loadWishlist();
  }

  Future<void> loadWishlist() async {
    final books = await GuestWishlistService.getWishlist();
    setState(() => wishlist = books);
  }

  Future<void> removeBook(Map<String, dynamic> book) async {
    await GuestWishlistService.removeBook(book);
    loadWishlist();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: wishlist.isEmpty
          ? const Center(child: Text('Your wishlist is empty'))
          : ListView.builder(
              itemCount: wishlist.length,
              itemBuilder: (context, index) {
                final book = wishlist[index];
                return ListTile(
                  leading: book['image_url'] != null
                      ? Image.network(
                          book['image_url'],
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.book),
                  title: Text(book['title'] ?? 'No title'),
                  subtitle: Text(
                    "Author ID: ${book['author_id'] ?? 'Unknown'}",
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => removeBook(book),
                  ),
                );
              },
            ),
    );
  }
}

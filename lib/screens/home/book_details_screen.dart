import 'package:flutter/material.dart';
import '../../services/guest_wishlist_service.dart';

class BookDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> book;
  const BookDetailsScreen({super.key, required this.book});

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen> {
  bool inWishlist = false;

  @override
  void initState() {
    super.initState();
    checkWishlist();
  }

  Future<void> checkWishlist() async {
    final isIn = await GuestWishlistService.isInWishlist(widget.book);
    setState(() {
      inWishlist = isIn;
    });
  }

  Future<void> toggleWishlist() async {
    try {
      if (inWishlist) {
        await GuestWishlistService.removeBook(widget.book);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Removed from Wishlist")));
      } else {
        await GuestWishlistService.addBook(widget.book);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Added to Wishlist")));
      }

      checkWishlist();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Scaffold(
      appBar: AppBar(title: Text(book['title'] ?? 'Book Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            book['image_url'] != null
                ? Image.network(
                    book['image_url'],
                    height: 200,
                    fit: BoxFit.cover,
                  )
                : Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: const Center(child: Icon(Icons.book, size: 50)),
                  ),
            const SizedBox(height: 16),
            Text(
              book['title'] ?? 'No title',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Author ID: ${book['author_id'] ?? 'Unknown'}"),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: toggleWishlist,
                child: Text(
                  inWishlist ? "Remove from Wishlist" : "Add to Wishlist",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

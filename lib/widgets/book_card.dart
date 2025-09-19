import 'package:flutter/material.dart';
import '../screens/home/book_details_screen.dart';

class BookCard extends StatelessWidget {
  final Map<String, dynamic> book;

  const BookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookDetailsScreen(book: book),
          ),
        );
      },
      child: Container(
        width: 140,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            Expanded(
              child: book['image_url'] != null
                  ? Image.network(book['image_url'], fit: BoxFit.cover)
                  : Container(
                      color: Colors.grey[300],
                      child: const Center(child: Icon(Icons.book, size: 50)),
                    ),
            ),
            const SizedBox(height: 8),
            Text(
              book['title'] ?? 'No title',
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              book['author_id'],
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
            Text(
              "\$${book['price']?.toStringAsFixed(2) ?? 'N/A'}",
              style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
            ),
          ],
        ),
      ),
    );
  }
}

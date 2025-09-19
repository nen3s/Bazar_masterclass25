import 'package:flutter/material.dart';
import '../../services/supabase_services.dart';
import 'authors_screen.dart';
import 'book_details_screen.dart';
import 'vendors_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, required this.searchFocusNode});

  final FocusNode searchFocusNode;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final SupabaseService supabaseService = SupabaseService();

  List<Map<String, dynamic>> books = [];
  List<Map<String, dynamic>> authors = [];
  List<Map<String, dynamic>> vendors = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchAll();
  }

  Future<void> fetchAll() async {
    try {
      final fetchedBooks = await supabaseService.getBooks();
      final fetchedAuthors = await supabaseService.getAuthors();
      final fetchedVendors = await supabaseService.getVendors();

      setState(() {
        books = fetchedBooks;
        authors = fetchedAuthors;
        vendors = fetchedVendors;
        loading = false;
      });
    } catch (e) {
      print("Error fetching data: $e");
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    focusNode: widget.searchFocusNode,
                    decoration: InputDecoration(
                      hintText: "Search books...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  _buildSectionHeader(title: "Top of the Week", onTap: () {}),
                  const SizedBox(height: 12),
                  _buildHorizontalList(books, isBook: true),

                  const SizedBox(height: 28),
                  _buildSectionHeader(
                    title: "Vendors",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const VendorScreen()),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildHorizontalList(vendors),

                  const SizedBox(height: 28),
                  _buildSectionHeader(
                    title: "Authors",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AuthorsScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildHorizontalList(authors, isAuthor: true),
                ],
              ),
            ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required VoidCallback onTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        TextButton(onPressed: onTap, child: const Text("See All")),
      ],
    );
  }

  Widget _buildHorizontalList(
    List<Map<String, dynamic>> items, {
    bool isBook = false,
    bool isAuthor = false,
  }) {
    if (items.isEmpty)
      return _buildEmptyState(
        isBook
            ? "No books available"
            : isAuthor
            ? "No authors found"
            : "No vendors found",
      );

    return SizedBox(
      height: isBook ? 220 : 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          if (isBook) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookDetailsScreen(book: item),
                  ),
                );
              },
              child: Container(
                width: 140,
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: item['image_url'] != null
                            ? Image.network(
                                item['image_url'],
                                fit: BoxFit.cover,
                                width: double.infinity,
                              )
                            : Container(
                                color: Colors.grey[300],
                                child: const Center(
                                  child: Icon(Icons.book, size: 50),
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['title'] ?? 'No title',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            );
          } else if (isAuthor) {
            return Container(
              margin: const EdgeInsets.only(right: 12),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: item['image_url'] != null
                        ? NetworkImage(item['image_url'])
                        : null,
                    child: item['image_url'] == null
                        ? const Icon(Icons.person, size: 35)
                        : null,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['name'] ?? 'No name',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            );
          } else {
            return Container(
              width: 150,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.deepPurple.shade500),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  item['image_url'] != null
                      ? Image.network(item['image_url'], height: 50)
                      : const Icon(Icons.store, size: 50),
                  const SizedBox(height: 8),
                  Text(
                    item['name'] ?? 'No name',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Text(message, style: TextStyle(color: Colors.grey[600])),
    );
  }
}

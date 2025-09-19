import 'package:flutter/material.dart';
import '../../services/supabase_services.dart';

class AuthorsScreen extends StatefulWidget {
  const AuthorsScreen({super.key});

  @override
  State<AuthorsScreen> createState() => _AuthorsScreenState();
}

class _AuthorsScreenState extends State<AuthorsScreen> {
  final supabaseService = SupabaseService();
  List<Map<String, dynamic>> authors = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchAuthors();
  }

  void fetchAuthors() async {
    try {
      final data = await supabaseService.getAuthors();
      setState(() {
        authors = data;
        loading = false;
      });
    } catch (e) {
      print('Error fetching authors: $e');
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Authors')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: authors.length,
              itemBuilder: (context, index) {
                final author = authors[index];
                return ListTile(
                  leading: author['image_url'] != null
                      ? CircleAvatar(
                          backgroundImage: NetworkImage(author['image_url']),
                        )
                      : const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(author['name'] ?? 'No name'),
                  subtitle: Text(author['bio'] ?? ''),
                );
              },
            ),
    );
  }
}

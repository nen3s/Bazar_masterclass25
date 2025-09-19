import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient client = Supabase.instance.client;

  // ---------- AUTH ----------
  Future<AuthResponse> signUp(String email, String password) async {
    return await client.auth.signUp(email: email, password: password);
  }

  Future<AuthResponse> signIn(String email, String password) async {
    return await client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await client.auth.signOut();
  }

  User? get currentUser => client.auth.currentUser;

  // ---------- TABLES ----------
  Future<List<Map<String, dynamic>>> getBooks() async {
    final response = await client
        .from('books')
        .select('id, title, image_url, author_id, vendor_id, price');
    print("RESPONSE: $response");
    return (response as List).map((e) => e as Map<String, dynamic>).toList();
  }

  Future<List<Map<String, dynamic>>> getAuthors() async {
    final response = await client
        .from('authors')
        .select('id, name, bio, image_url');
    print("RESPONSE: $response");
    return (response as List).map((e) => e as Map<String, dynamic>).toList();
  }

  Future<List<Map<String, dynamic>>> getVendors() async {
    final response = await client
        .from('vendors')
        .select('id, name, email, image_url');
    print("RESPONSE: $response");
    return (response as List).map((e) => e as Map<String, dynamic>).toList();
  }

  Future<Map<String, dynamic>?> getProfiles(String userId) async {
    final response = await client
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();

    return response;
  }

  Future<void> resetPassword(String trim) async {}

  Future<void> addToWishlist(book, String id) async {}
}

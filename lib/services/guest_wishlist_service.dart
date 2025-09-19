import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class GuestWishlistService {
  static const _key = 'guest_wishlist';

  static Future<void> addBook(Map<String, dynamic> book) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> wishlist = prefs.getStringList(_key) ?? [];
    final bookJson = jsonEncode(book);
    if (!wishlist.contains(bookJson)) {
      wishlist.add(bookJson);
      await prefs.setStringList(_key, wishlist);
    }
  }

  static Future<void> removeBook(Map<String, dynamic> book) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> wishlist = prefs.getStringList(_key) ?? [];
    wishlist.remove(jsonEncode(book));
    await prefs.setStringList(_key, wishlist);
  }

  static Future<List<Map<String, dynamic>>> getWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> wishlist = prefs.getStringList(_key) ?? [];
    return wishlist.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();
  }

  static Future<bool> isInWishlist(Map<String, dynamic> book) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> wishlist = prefs.getStringList(_key) ?? [];
    return wishlist.contains(jsonEncode(book));
  }
}

import 'package:flutter/material.dart';
import '../../services/supabase_services.dart';

class VendorScreen extends StatefulWidget {
  const VendorScreen({super.key});

  @override
  State<VendorScreen> createState() => _VendorScreenState();
}

class _VendorScreenState extends State<VendorScreen> {
  final supabaseService = SupabaseService();
  List<Map<String, dynamic>> vendors = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchVendors();
  }

  void fetchVendors() async {
    try {
      final data = await supabaseService.getVendors();
      setState(() {
        vendors = data;
        loading = false;
      });
    } catch (e) {
      print('Error fetching vendors: $e');
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vendors')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: vendors.length,
              itemBuilder: (context, index) {
                final vendor = vendors[index];
                return ListTile(
                  leading: vendor['image_url'] != null
                      ? Image.network(
                          vendor['image_url'],
                          width: 50,
                          height: 50,
                        )
                      : const Icon(Icons.store, size: 50),
                  title: Text(vendor['name'] ?? 'No name'),
                  subtitle: Text(vendor['email'] ?? ''),
                );
              },
            ),
    );
  }
}

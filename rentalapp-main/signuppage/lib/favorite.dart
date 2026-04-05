import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  Set<String> _favoriteIds = {};

  @override
  void initState() {
    super.initState();
    
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('favorite_products') ?? [];
    setState(() => _favoriteIds = list.toSet());
  }

  Future<void> _removeFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final updated = Set<String>.from(_favoriteIds);

    updated.remove(id);

    await prefs.setStringList('favorite_products', updated.toList());

    setState(() => _favoriteIds = updated);
  }

  List<Product> get _favoriteProducts =>
      allProducts.where((p) => _favoriteIds.contains(p.id)).toList();

  @override
  Widget build(BuildContext context) {
    final items = _favoriteProducts;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Favorites",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),

      body: items.isEmpty
          ? const Center(
              child: Text(
                "No favorite items yet",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (_, i) => _tile(items[i]),
            ),
    );
  }

  Widget _tile(Product p) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.network(
              p.imageUrl,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),

          Expanded(
            child: Text(
              p.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),

          GestureDetector(
            onTap: () => _removeFavorite(p.id),
            child: const Icon(
              Icons.delete_outline,
              color: Colors.redAccent,
              size: 26,
            ),
          ),
        ],
      ),
    );
  }
}

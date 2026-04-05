import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:signuppage/user_profile.dart';
import 'package:signuppage/add_items.dart';
import 'package:signuppage/product_details.dart';

class Product {
  final String id;
  final String imageUrl;
  final String price;
  final String title;
  final String about;
  final String category;

  const Product({
    required this.id,
    required this.imageUrl,
    required this.price,
    required this.title,
    required this.about,
    required this.category,
  });
}

const List<Product> allProducts = [
  Product(
    id: 'sofa-pumpkin1',
    imageUrl:
        'https://i.pinimg.com/736x/ce/cf/12/cecf129fe17efa4c4018b092592d4b5d.jpg',
    price: '200/day',
    title: 'Pumpkin Designed Sofa',
    about:
        'A pumpkin-designed sofa isn’t just furniture — it brings a cozy charm and playful elegance that makes any space feel warm and inviting.',
    category: 'Furniture',
  ),

  Product(
    id: 'BMW',
    imageUrl:
        'https://i.pinimg.com/736x/f5/22/7d/f5227df36472ecf54ef5a1fd07491cca.jpg',
    price: '500/day',
    title: 'BMW S1000rr',
    about:
        'The BMW S1000RR isn’t just a superbike — it’s pure adrenaline engineered to turn every ride into a breathtaking thrill',
    category: 'Vehicles',
  ),

  Product(
    id: 'vespa-1',
    imageUrl:
        'https://i.pinimg.com/1200x/6c/48/ae/6c48aed5e7ed86ced4146712ec7d663f.jpg',
    price: '300/day',
    title: 'Vespa Scooty',
    about:
        'A Vespa isn’t just a ride — it’s a stylish escape that turns every street into a little adventure.',
    category: 'Vehicles',
  ),

  Product(
    id: 'saree-1',
    imageUrl:
        'https://i.pinimg.com/736x/eb/18/44/eb18446af935e4f007191bbc811f37d4.jpg',
    price: '100/day',
    title: 'Party Wear Saree',
    about:
        'A party-wear saree isn’t just an outfit — it’s elegance draped in tradition, made to make every moment shine.',
    category: 'Outfits',
  ),

  Product(
    id: 'sphttps://i.pinimg.com/736x/c9/2a/b2/c92ab293ae8f009fb1303faf6ba12bbf.jpgeaker-1',
    imageUrl:
        'https://i.pinimg.com/1200x/b4/06/cf/b406cff72f475251e899f612770e7713.jpg',
    price: '60/day',
    title: 'Mini Portable JBL Bluetooth Speaker',
    about:
        'A mini JBL speaker doesn’t just play music — it brings powerful sound wherever life takes you.',
    category: 'Electronics',
  ),

  Product(
    id: 'jutti-1',
    imageUrl:
        'https://i.pinimg.com/736x/ba/b9/4c/bab94c312d95b5b1eff6c24d0998c80e.jpg',
    price: '60/day',
    title: 'Traditional Indian Jutti',
    about:
        'A jutti isn’t just footwear — it carries the grace of tradition with every step you take.',
    category: 'Shoes',
  ),

  Product(
    id: 'sunglass-1',
    imageUrl:
        'https://i.pinimg.com/1200x/6a/b8/8a/6ab88a38d52fac26254a7e208bed1799.jpg',
    price: '50/day',
    title: 'Oval Frame Women Sunglass',
    about:
        'Oval frame sunglasses don’t just shade your eyes — they add a confident elegance that turns every glance into a statement.',
    category: 'Accessories',
  ),

  Product(
    id: 'earring-1',
    imageUrl:
        'https://images.meesho.com/images/products/430031182/uuf7u_512.jpg',
    price: '30/day',
    title: 'Cute Bow Earring',
    about:
        'A cute bow earring doesn’t just accessorize — it adds a touch of charm that makes every moment feel sweeter.',
    category: 'Accessories',
  ),

  Product(
    id: 'watch-1',
    imageUrl:
        'https://images.unsplash.com/photo-1620625515032-6ed0c1790c75?auto=format&fit=crop&q=60&w=600',
    price: '150/day',
    title: 'Armani Exchange Men | Hampton SKU AX2429',
    about: 'A watch is a reminder that every moment holds its own value',
    category: 'Accessories',
  ),

  Product(
    id: 'suit-1',
    imageUrl:
        'https://i.pinimg.com/1200x/60/7c/82/607c820709bfc9e7dc2804d0d29ffced.jpg',
    price: '500/day',
    title: 'Men’s Blazer & Pant Suit Combo',
    about:
        'A well-fitted suit doesn’t just dress you — it elevates your confidence and makes every moment feel refined.',
    category: 'Outfits',
  ),

  Product(
    id: 'shoe-1',
    imageUrl:
        'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?auto=format&fit=crop&q=60&w=600',
    price: '100/day',
    title: 'Nike athletic shoe',
    about: 'A shoe carries you through journeys your heart dares to take',
    category: 'Shoes',
  ),

  Product(
    id: 'camera-1',
    imageUrl:
        'https://images.unsplash.com/photo-1495707902641-75cac588d2e9?auto=format&fit=crop&q=60&w=600',
    price: '300/day',
    title: 'Canon EOS 80D DSLR',
    about: 'A camera captures moments that words can never describe',
    category: 'Electronics',
  ),

  Product(
    id: 'bed-1',
    imageUrl:
        'https://images.unsplash.com/photo-1617325247661-675ab4b64ae2?auto=format&fit=crop&q=60&w=600',
    price: '500/day',
    title: 'Wooden bed',
    about: 'A bed is the quiet place where dreams begin and worries fade',
    category: 'Furniture',
  ),

  Product(
    id: 'car-1',
    imageUrl:
        'https://images.unsplash.com/photo-1696539678575-a7297440b89a?auto=format&fit=crop&q=60&w=600',
    price: '1k/day',
    title: 'Hyundai Solaris',
    about: 'A car is not just a machine — it’s freedom on four wheels',
    category: 'Vehicles',
  ),

  Product(
    id: 'dress-1',
    imageUrl:
        'https://plus.unsplash.com/premium_photo-1671576642314-11a11284ea36?auto=format&fit=crop&q=60&w=600',
    price: '1k/day',
    title: 'Wedding dress',
    about: 'A wedding dress is a dream brought to life in fabric and lace',
    category: 'Outfits',
  ),

  Product(
    id: 'guitar-1',
    imageUrl:
        'https://images.unsplash.com/photo-1747494749195-031460c09322?auto=format&fit=crop&q=60&w=600',
    price: '200/day',
    title: 'Yamaha JR1 3/4-size acoustic guitar',
    about:
        'A guitar doesn’t just make music — it speaks the words your heart can’t say',
    category: 'Instrument',
  ),
];

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _categories = [
    'All',
    'Accessories',
    'Shoes',
    'Electronics',
    'Furniture',
    'Vehicles',
    'Outfits',
    'Instrument',
  ];

  String _selectedCategory = 'All';
  Set<String> _favoriteIds = {};
  int _currentNavIndex = 0;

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

  Future<void> _toggleFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final updated = Set<String>.from(_favoriteIds);

    updated.contains(id) ? updated.remove(id) : updated.add(id);

    await prefs.setStringList('favorite_products', updated.toList());
    setState(() => _favoriteIds = updated);
  }

  Future<void> _onNavTap(int index) async {
    if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AccountPage()),
      );
      return;
    }

    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => FavoritesPage(favoriteIds: _favoriteIds),
        ),
      ).then((_) => _loadFavorites());
      return;
    }

    setState(() => _currentNavIndex = index);
  }

  List<Product> get _filteredProducts {
    final q = _searchController.text.toLowerCase();

    return allProducts.where((p) {
      final cat = _selectedCategory == 'All' || p.category == _selectedCategory;
      final search =
          q.isEmpty ||
          p.title.toLowerCase().contains(q) ||
          p.about.toLowerCase().contains(q);
      return cat && search;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "AnyRent",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Column(
          children: [
            _buildTopUI(),
            Expanded(child: _buildGridView()),
          ],
        ),
      ),

      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildTopUI() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Smart Renting, Start Here!",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: Color(0xff3B82F6),
            ),
          ),
          const SizedBox(height: 15),

          Container(
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                border: InputBorder.none,
                prefixIcon: Icon(Icons.search),
                hintText: "Search products",
              ),
            ),
          ),

          const SizedBox(height: 14),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories.map((c) {
                final sel = _selectedCategory == c;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(c),
                    selected: sel,
                    selectedColor: const Color(0xff3B82F6),
                    labelStyle: TextStyle(
                      color: sel ? Colors.white : Colors.black87,
                    ),
                    onSelected: (_) => setState(() => _selectedCategory = c),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.60,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: _filteredProducts.length,
      itemBuilder: (_, i) {
        final p = _filteredProducts[i];
        final fav = _favoriteIds.contains(p.id);
        return _buildGridCard(p, fav);
      },
    );
  }

  Widget _buildGridCard(Product p, bool fav) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.network(
              p.imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Text(
                  "₹ ${p.price}",
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => _toggleFavorite(p.id),
                  child: Icon(
                    fav ? Icons.favorite : Icons.favorite_border,
                    color: fav ? Colors.red : Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              p.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.all(10),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailsPage(product: p),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff3B82F6),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Rent Now",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return SizedBox(
      height: 90,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 16,
            right: 16,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 18,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _navIcon(0, Icons.explore, Colors.blueAccent),
                  _navIcon(1, Icons.favorite, Colors.redAccent),
                  const SizedBox(width: 40),
                  _navIcon(2, Icons.notifications_none, Colors.orangeAccent),
                  _navIcon(3, Icons.person_outline, Colors.green),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddItemPage()),
                ),
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xff3B82F6), Color(0xff8B5CF6)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 18,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.add, size: 30, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _navIcon(int i, IconData icon, Color color) {
    final active = _currentNavIndex == i;
    return GestureDetector(
      onTap: () => _onNavTap(i),
      child: Icon(
        icon,
        size: active ? 30 : 24,
        color: active ? color : Colors.grey,
      ),
    );
  }
}

class FavoritesPage extends StatefulWidget {
  final Set<String> favoriteIds;
  const FavoritesPage({super.key, required this.favoriteIds});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  late Set<String> _favoriteIds;

  @override
  void initState() {
    super.initState();
    _favoriteIds = widget.favoriteIds;
  }

  @override
  Widget build(BuildContext context) {
    final favProducts = allProducts
        .where((p) => _favoriteIds.contains(p.id))
        .toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Favourites"),
        centerTitle: true,
      ),

      body: favProducts.isEmpty
          ? const Center(child: Text("No favourites yet"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favProducts.length,
              itemBuilder: (_, i) {
                final p = favProducts[i];
                return Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          p.imageUrl,
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          p.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

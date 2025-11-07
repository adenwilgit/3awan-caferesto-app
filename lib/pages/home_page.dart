import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/menu_provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/menu_card.dart';
import '../pages/cart_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String query = '';
  String selectedCategory = 'All';

  Future<void> _refreshData(BuildContext context) async {
    await Provider.of<MenuProvider>(context, listen: false).loadMenus();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<MenuProvider>(context, listen: false).loadMenus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MenuProvider>(context);
    final cart = Provider.of<CartProvider>(context);

    // 🔍 Filter & Urutkan data
    final menus = provider.menus.where((menu) {
      final matchQuery =
          menu.name.toLowerCase().contains(query.toLowerCase());
      final matchCategory = selectedCategory == 'All' ||
          menu.category.toLowerCase() == selectedCategory.toLowerCase();
      return matchQuery && matchCategory;
    }).toList()
      ..sort((a, b) =>
          a.name.toLowerCase().compareTo(b.name.toLowerCase())); // 🔠 Sort A-Z

    return Scaffold(
      backgroundColor: const Color(0xFFF9FFF9),
      body: SafeArea(
        child: Column(
          children: [
            // 🟢 Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: const BoxDecoration(
                color: Color(0xFF00C853),
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(20)),
              ),
              child: const Center(
                child: Text(
                  "☕ 3awan Cafe & Resto",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),

            // 🔍 Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: Colors.green),
                  hintText: 'Cari menu...',
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  hintStyle: const TextStyle(color: Colors.grey),
                ),
                onChanged: (value) => setState(() => query = value),
              ),
            ),

            // 🍽️ Kategori
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildCategoryButton('All'),
                  _buildCategoryButton('Makanan'),
                  _buildCategoryButton('Minuman'),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // 🧩 Grid Menu (bisa di-refresh)
            Expanded(
              child: provider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : RefreshIndicator(
                      onRefresh: () => _refreshData(context),
                      child: menus.isEmpty
                          ? const Center(
                              child: Text(
                                "Menu tidak ditemukan 🍽️",
                                style: TextStyle(
                                    fontSize: 16, color: Colors.black54),
                              ),
                            )
                          : GridView.builder(
  padding: const EdgeInsets.all(14),
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    childAspectRatio: 0.78,
    crossAxisSpacing: 10,
    mainAxisSpacing: 12,
  ),
  itemCount: menus.length,
  itemBuilder: (context, i) => MenuCard(
    key: ValueKey(menus[i].id), // ✅ tambahkan ini!
    menu: menus[i],
  ),
),
                    ),
            ),
          ],
        ),
      ),

      // 🛒 Floating Cart Button
      floatingActionButton: Stack(
        children: [
          FloatingActionButton(
            backgroundColor: const Color(0xFF00C853),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartPage()),
              );
            },
            child: const Icon(Icons.shopping_cart_outlined,
                color: Colors.white, size: 28),
          ),
          if (cart.items.isNotEmpty)
            Positioned(
              right: 2,
              top: 2,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: const BoxDecoration(
                    color: Colors.redAccent, shape: BoxShape.circle),
                child: Text(
                  '${cart.items.length}',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // 🔘 Widget tombol kategori
  Widget _buildCategoryButton(String category) {
    final isSelected = selectedCategory == category;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedCategory = category),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF00C853) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color:
                  isSelected ? Colors.transparent : Colors.green.shade300,
            ),
          ),
          child: Center(
            child: Text(
              category,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.green.shade800,
                fontWeight:
                    isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 15,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

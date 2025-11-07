import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/menu_provider.dart';
import '../widgets/menu_card.dart';
import '../widgets/cart_floating_button.dart';

class DrinkPage extends StatefulWidget {
  const DrinkPage({super.key});

  @override
  State<DrinkPage> createState() => _DrinkPageState();
}

class _DrinkPageState extends State<DrinkPage> {
  String query = '';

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
    final menus = provider.menus
        .where((m) =>
            m.category.toLowerCase() == 'minuman' &&
            m.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FDF8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00B14F), // Hijau GoFood
        title: const Text(
          "Menu Minuman",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
        actions: const [
          CartFloatingButton(), // Icon keranjang kanan atas
        ],
      ),
      body: Column(
        children: [
          // 🔍 Search bar glossy
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Cari minuman...',
                      border: InputBorder.none,
                      prefixIcon: Icon(Icons.search, color: Colors.green),
                    ),
                    onChanged: (value) => setState(() => query = value),
                  ),
                ),
              ),
            ),
          ),

          // 🍹 List minuman
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemCount: menus.length,
                    itemBuilder: (context, i) => MenuCard(menu: menus[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

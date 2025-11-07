import 'package:flutter/material.dart';
import '../models/menu_model.dart';
import '../services/api_service.dart';

class MenuProvider with ChangeNotifier {
  List<MenuModel> _menus = [];
  bool _isLoading = false;

  List<MenuModel> get menus => _menus;
  bool get isLoading => _isLoading;

  Future<void> loadMenus() async {
    _isLoading = true;
    notifyListeners();

    try {
      _menus = await ApiService.fetchMenus();
    } catch (e) {
      debugPrint("Error loading menus: $e");
    }

    _isLoading = false;
    notifyListeners();
  }
}

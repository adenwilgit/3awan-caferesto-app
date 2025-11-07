import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/menu_model.dart';

class ApiService {
  static const String baseUrl = "https://3awan-caferesto-api.up.railway.app/api/menus";

  static Future<List<MenuModel>> fetchMenus() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((menu) => MenuModel.fromJson(menu)).toList();
    } else {
      throw Exception("Gagal memuat data menu");
    }
  }
}

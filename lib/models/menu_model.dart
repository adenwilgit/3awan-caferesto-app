class MenuModel {
  final int id;
  final String name;
  final double price;
  final String category;
  final String imageUrl;

  MenuModel({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.imageUrl,
  });

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      id: json['id'],
      name: json['name'],
      price: (json['price'] is int)
          ? (json['price'] as int).toDouble()
          : double.tryParse(json['price'].toString()) ?? 0.0,
      category: json['category'] ?? '',
      imageUrl: json['image_url'] ?? '',
    );
  }
}

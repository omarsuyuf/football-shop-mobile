import 'dart:convert';

List<ProductEntry> productEntryFromJson(String str) => 
    List<ProductEntry>.from(json.decode(str).map((x) => ProductEntry.fromJson(x)));

String productEntryToJson(List<ProductEntry> data) => 
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProductEntry {
  String id;
  String name;
  String description;
  int price;
  String thumbnail;
  int productViews;
  DateTime? createdAt;
  String category;
  bool isFeatured;
  int? userId;
  String? userUsername;

  ProductEntry({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.thumbnail,
    required this.productViews,
    this.createdAt,
    required this.category,
    required this.isFeatured,
    this.userId,
    this.userUsername,
  });

  // Helper function to safely parse int
  static int? _safeParseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }

  // Helper function to safely parse DateTime
  static DateTime? _safeParseDateTime(dynamic value) {
    if (value == null) return null;
    try {
      return DateTime.parse(value.toString());
    } catch (e) {
      print('Error parsing date: $value');
      return null;
    }
  }

  factory ProductEntry.fromJson(Map<String, dynamic> json) {
    try {
      return ProductEntry(
        id: json["id"]?.toString() ?? "",
        name: json["name"]?.toString() ?? "Unknown Product",
        description: json["description"]?.toString() ?? "",
        price: _safeParseInt(json["price"]) ?? 0,
        thumbnail: json["thumbnail"]?.toString() ?? "",
        productViews: _safeParseInt(json["product_views"]) ?? 0,
        createdAt: _safeParseDateTime(json["created_at"]),
        category: json["category"]?.toString() ?? "",
        isFeatured: json["is_featured"] == true,
        userId: _safeParseInt(json["user_id"]),
        userUsername: json["user_username"]?.toString(),
      );
    } catch (e) {
      print('Error in ProductEntry.fromJson: $e');
      print('JSON data: $json');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "price": price,
    "thumbnail": thumbnail,
    "product_views": productViews,
    "created_at": createdAt?.toIso8601String(),
    "category": category,
    "is_featured": isFeatured,
    "user_id": userId,
    "user_username": userUsername,
  };
}

class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imagePath;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
    required this.specs,
  });

  /// JSON (Map) verisini Product nesnesine çevirir.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      imagePath: json['imagePath'] as String,
      specs: Map<String, String>.from(json['specs'] as Map),
    );
  }

  /// Product nesnesini tekrar JSON formatına çevirir.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imagePath': imagePath,
      'specs': specs,
    };
  }
}